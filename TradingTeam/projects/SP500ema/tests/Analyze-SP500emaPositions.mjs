import { createReadStream } from 'node:fs';
import { createInterface } from 'node:readline';

const files = process.argv.slice(2);
if (files.length === 0) {
  console.error('Usage: node Analyze-SP500emaPositions.mjs <MT5 Tester journal.log> [...]');
  process.exit(1);
}

function summarize(positions) {
  let winners = 0;
  let gains = 0;
  let losses = 0;
  for (const { net } of positions) {
    if (net > 1e-8) {
      winners += 1;
      gains += net;
    } else if (net < -1e-8) {
      losses -= net;
    }
  }
  return {
    closed: positions.length,
    winners,
    net: +(gains - losses).toFixed(2),
    winRate: positions.length === 0 ? null : +(100 * winners / positions.length).toFixed(4),
    profitFactor: losses === 0 ? null : +(gains / losses).toFixed(4),
  };
}

function breakdown(positions, groupBy) {
  const groups = new Map();
  for (const position of positions) {
    const label = groupBy(position);
    if (!groups.has(label)) groups.set(label, []);
    groups.get(label).push(position);
  }
  return Array.from(groups.keys()).sort().map((group) => ({ group, ...summarize(groups.get(group)) }));
}

let analyzed = 0;
for (const path of files) {
  const input = createReadStream(path, { encoding: 'utf16le' });
  let run;
  for await (const line of createInterface({ input, crlfDelay: Infinity })) {
    const payload = line.split('\t').at(-1);
    const start = payload.match(/testing of Experts\\SP500ema\\SP500ema[-\d.]*\.ex5 from ([\d.]+) [\d:]+ to ([\d.]+) [\d:]+ started with inputs:/);
    if (start) {
      run = { from: start[1], until: start[2], inputs: {}, positions: new Map() };
      continue;
    }
    if (!run) continue;
    const setting = payload.match(/^\s+(Inp\w+)=(.+)$/);
    if (setting) {
      run.inputs[setting[1]] = setting[2];
      continue;
    }
    if (run.inputs.InpTesterLogPositions !== 'true') continue;

    const tickCoverage = payload.match(/real ticks begin from ([\d.]+) ([\d:]+)/);
    if (tickCoverage) {
      run.realTicksBegin = `${tickCoverage[1]} ${tickCoverage[2]}`;
      continue;
    }

    const entry = payload.match(/SP500ema POSITION id=(\d+) opened_at=(\d+) side=(BUY|SELL) net=(-?[\d.]+)$/);
    if (entry) {
      const [, id, openedAt, side, net] = entry;
      if (run.positions.has(id) || Number(openedAt) <= 0 || !Number.isFinite(Number(net))) {
        throw new Error(`Invalid or duplicate position ${id} in ${run.from}–${run.until}`);
      }
      run.positions.set(id, { openedAt: Number(openedAt), side, net: Number(net) });
      continue;
    }
    const metrics = payload.match(/SP500ema METRICS symbol=(\S+) valid_days=(\d+) opened=(\d+) closed=(\d+) winners=(\d+) trades_per_day=(\S+) win_rate_pct=(\S+) profit_factor=(\S+)/);
    if (!metrics) continue;
    const [, symbol, validDays, opened, closed, winners, tradesPerDay, winRate, profitFactor] = metrics;
    const printedNet = payload.match(/\bnet_profit=(-?[\d.]+)/)?.[1];
    const positions = Array.from(run.positions.values());
    const total = summarize(positions);
    if (total.closed !== Number(closed) || total.winners !== Number(winners) ||
        total.winRate !== (winRate === 'NA' ? null : Number(winRate)) ||
        total.profitFactor !== (profitFactor === 'NA' ? null : Number(profitFactor)) ||
        (printedNet !== undefined && Math.abs(Number(printedNet) - total.net) > 0.005)) {
      throw new Error(`Position ledger does not reconcile with MT5 metrics for ${symbol} ${run.from}–${run.until}`);
    }

    console.log(JSON.stringify({
      symbol, from: run.from, until: run.until, realTicksBegin: run.realTicksBegin ?? null,
      setupMask: run.inputs.InpSetupMask, allowE07: run.inputs.InpTesterAllowE07,
      maxSpreadATR: run.inputs.InpMaxSpreadATR, validDays: Number(validDays), opened: Number(opened),
      tradesPerDay: tradesPerDay === 'NA' ? null : Number(tradesPerDay), total,
      direction: breakdown(positions, ({ side }) => side),
      fourHourServerBlocks: breakdown(positions, ({ openedAt }) => {
        const hour = Math.floor(openedAt / 3600) % 24;
        return String(hour - (hour % 4)).padStart(2, '0');
      }),
    }));
    analyzed += 1;
    run = undefined;
  }
}

if (analyzed === 0) {
  console.error('No completed SP500ema runs with position logging were found.');
  process.exitCode = 1;
}
