import { createReadStream, mkdirSync, writeFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { createInterface } from 'node:readline';

const [outDirectory, ...journals] = process.argv.slice(2);
if (!outDirectory || journals.length === 0) {
  console.error('Usage: node Analyze-SP500emaResearch.mjs <output-directory> <MT5 Tester journal.log> [...]');
  process.exit(1);
}
mkdirSync(resolve(outDirectory), { recursive: true });

const precision = (value) => Number(value.toFixed(6));
const mean = (numbers) => numbers.length ? precision(numbers.reduce((sum, value) => sum + value, 0) / numbers.length) : null;
function stats(positions) {
  const wins = positions.filter(({ net }) => net > 1e-8);
  const losses = positions.filter(({ net }) => net < -1e-8);
  const gain = wins.reduce((sum, { net }) => sum + net, 0);
  const loss = -losses.reduce((sum, { net }) => sum + net, 0);
  const complete = positions.filter(({ mfe_r }) => typeof mfe_r === 'number' && mfe_r >= 0);
  const lossesWithPath = complete.filter(({ net }) => net < -1e-8);
  return {
    n: positions.length, wins: wins.length, losses: losses.length, flat: positions.length - wins.length - losses.length,
    net: precision(gain - loss), gain: precision(gain), loss: precision(loss),
    averageWin: mean(wins.map(({ net }) => net)), averageLoss: mean(losses.map(({ net }) => net)),
    pf: loss > 0 ? precision(gain / loss) : null,
    charges: precision(positions.reduce((sum, p) => sum + p.commission + p.swap + p.fee, 0)),
    paths: complete.length,
    meanMfeR: mean(complete.map(({ mfe_r }) => mfe_r)), meanMaeR: mean(complete.map(({ mae_r }) => mae_r)),
    meanEntrySpread: mean(positions.flatMap(({ spread_in }) => spread_in >= 0 ? [spread_in] : [])),
    meanExitSpread: mean(positions.flatMap(({ spread_exit }) => spread_exit >= 0 ? [spread_exit] : [])),
    meanDelayMs: mean(positions.flatMap(({ request_msc, entry_msc }) => request_msc > 0 ? [entry_msc - request_msc] : [])),
    meanAdverseSlippage: mean(positions.flatMap(({ request_msc, fill, request, sideSign }) => request_msc > 0 ? [sideSign * (fill - request)] : [])),
    lossPaths: lossesWithPath.length,
    lossesNeverHalfR: lossesWithPath.filter(({ mfe_r }) => mfe_r < 0.5).length,
    lossesReachedOneR: lossesWithPath.filter(({ mfe_r }) => mfe_r >= 1.0).length,
  };
}

function grouped(rows, select, aggregate) {
  const groups = new Map();
  for (const row of rows) {
    const key = select(row);
    if (!groups.has(key)) groups.set(key, []);
    groups.get(key).push(row);
  }
  return [...groups.entries()].sort(([a], [b]) => a.localeCompare(b)).map(([group, subset]) => ({ group, ...aggregate(subset) }));
}

function movement(signals) {
  const result = { signals: signals.length };
  for (const horizon of [5, 15]) {
    const values = signals.flatMap((signal) => Number.isFinite(signal[`move_${horizon}`]) ? [signal[`move_${horizon}`]] : []);
    result[`samples${horizon}`] = values.length;
    result[`meanAtr${horizon}`] = mean(values);
    result[`positivePct${horizon}`] = values.length ? precision(100 * values.filter((value) => value > 0).length / values.length) : null;
  }
  return result;
}

function scalarFields(text) {
  return Object.fromEntries([...text.matchAll(/([a-zA-Z_][\w]*)=(\S+)/g)].map(([, key, value]) => [key, value]));
}

const numberFields = new Set(['side', 'mask', 'bar', 'quote_msc', 'open', 'high', 'low', 'close', 'ema23', 'ema200', 'atr', 'bid', 'ask',
  'request_msc', 'entry_msc', 'exit_msc', 'request', 'fill', 'exit', 'sl_initial', 'sl_exit', 'spread_in', 'spread_exit',
  'mfe_r', 'mae_r', 'partial', 'net', 'opened_at', 'gross', 'commission', 'swap', 'fee']);
function numericFields(fields) {
  return Object.fromEntries(Object.entries(fields).map(([key, value]) => [key, numberFields.has(key) ? Number(value) : value]));
}

function writeRows(file, rows) {
  writeFileSync(resolve(outDirectory, file), rows.map((row) => JSON.stringify(row)).join('\n') + '\n');
}

const summaries = [];
for (const file of journals) {
  let run;
  const lines = createInterface({ input: createReadStream(file, { encoding: 'utf16le' }), crlfDelay: Infinity });
  for await (const line of lines) {
    const text = line.slice(line.lastIndexOf('\t') + 1);
    const start = text.match(/testing of Experts\\SP500ema\\SP500ema-(1\.\d+)\.ex5 from ([\d.]+) [\d:]+ to ([\d.]+) [\d:]+ started with inputs:/);
    if (start) {
      run = { version: start[1], from: start[2], until: start[3], inputs: {}, signals: new Map(), traces: new Map(),
        ledger: new Map(), costs: new Map(), arms: new Set(), retestArms: 0, confirmations: [], warningCount: 0 };
      continue;
    }
    if (!run) continue;
    const input = text.match(/^\s+(Inp\w+)=(.+)$/);
    if (input) { run.inputs[input[1]] = input[2]; continue; }
    if (run.inputs.InpTesterLogResearch !== 'true') continue;
    const realTicks = text.match(/real ticks begin from ([\d.]+) ([\d:]+)/);
    if (realTicks) run.realTicksBegin = `${realTicks[1]} ${realTicks[2]}`;
    const event = text.match(/SP500ema (PF_SIGNAL|PF_PROBE|PF_DECISION|PF_ARM|PF_RETEST_ARM|PF_FOLLOW|PF_TRADE|PF_COST|PF_WARNING|POSITION|METRICS) (.+)$/);
    if (!event) continue;
    const fields = numericFields(scalarFields(event[2]));
    switch (event[1]) {
      case 'PF_SIGNAL':
        run.signals.set(fields.id, fields);
        break;
      case 'PF_PROBE':
        if (run.signals.has(fields.id)) run.signals.get(fields.id)[`move_${fields.h}`] = Number(fields.move_atr);
        break;
      case 'PF_DECISION':
        if (run.signals.has(fields.id)) Object.assign(run.signals.get(fields.id), { decision: fields.reason, executableMask: fields.mask });
        break;
      case 'PF_ARM':
        run.arms.add(fields.id);
        if (run.signals.has(fields.id)) run.signals.get(fields.id).armed = true;
        break;
      case 'PF_RETEST_ARM':
        run.retestArms += 1;
        break;
      case 'PF_FOLLOW':
        run.confirmations.push(fields);
        if (run.signals.has(fields.id)) Object.assign(run.signals.get(fields.id), { anchor: Number(fields.anchor), waitBars: Number(fields.wait_bars) });
        break;
      case 'PF_TRADE':
        run.traces.set(fields.position, fields);
        break;
      case 'PF_COST':
        run.costs.set(fields.position, fields);
        break;
      case 'PF_WARNING':
        run.warningCount += 1;
        break;
      case 'POSITION':
        run.ledger.set(fields.id, fields);
        break;
      case 'METRICS': {
        const signals = [...run.signals.values()];
        const positions = [...run.ledger.entries()].map(([id, ledger]) => {
          const trace = run.traces.get(id);
          const cost = run.costs.get(id);
          if (!cost || Math.abs(cost.gross + cost.commission + cost.swap + cost.fee - ledger.net) > 1e-6) {
            throw new Error(`Cost reconciliation failed for position ${id} in ${run.from}`);
          }
          return { ...ledger, ...cost, ...trace, id, side: ledger.side, sideSign: trace?.side,
            signal: trace ? run.signals.get(trace.id) : undefined };
        });
        const total = stats(positions);
        if (total.n !== Number(fields.closed) || total.wins !== Number(fields.winners) ||
            (total.pf === null ? fields.profit_factor !== 'NA' : Math.abs(total.pf - Number(fields.profit_factor)) > 0.00006)) {
          throw new Error(`P&L reconciliation failed for ${run.version} ${run.from}–${run.until}`);
        }
        const label = `${run.version}-${run.from}-${run.until}-mask${run.inputs.InpSetupMask}-${summaries.length + 1}`;
        const summary = {
          label, from: run.from, until: run.until,
          realTicksBegin: run.realTicksBegin ?? null, inputs: run.inputs, metrics: fields,
          total, withSignal: positions.filter((position) => position.signal).length,
          missingExitQuote: positions.filter((position) => !(position.spread_exit >= 0)).length,
          followThrough: {
            armed: run.arms.size, retestArmed: run.retestArms, confirmed: run.confirmations.length,
            confirmedPct: run.arms.size > 0 ? precision(100 * run.confirmations.length / run.arms.size) : null,
            meanWaitBars: mean(run.confirmations.map(({ wait_bars }) => Number(wait_bars))),
          },
          warnings: run.warningCount, opportunity: movement(signals),
          decisions: grouped(signals, (row) => row.decision ?? 'UNCLASSIFIED', movement),
          byMonth: grouped(positions, ({ opened_at }) => new Date(opened_at * 1000).toISOString().slice(0, 7), stats),
          bySide: grouped(positions, (row) => row.side, stats),
          bySetupMask: grouped(positions, (row) => String(row.signal?.executableMask ?? 'unlinked'), stats),
          byServerHourBlock: grouped(positions, ({ opened_at }) => String(Math.floor((Math.floor(opened_at / 3600) % 24) / 4) * 4).padStart(2, '0'), stats),
          byExit: grouped(positions, (row) => row.reason ?? 'untracked', stats),
          bySpreadATR: grouped(positions, ({ signal }) => {
            if (!signal || signal.ask < signal.bid || signal.atr <= 0) return 'unknown';
            const spread = (signal.ask - signal.bid) / signal.atr;
            return spread < 0.1 ? '<0.10' : spread < 0.15 ? '0.10–0.15' : spread < 0.2 ? '0.15–0.20' : '≥0.20';
          }, stats),
        };
        writeRows(`${label}-signals.jsonl`, signals);
        writeRows(`${label}-positions.jsonl`, positions);
        summaries.push(summary);
        run = undefined;
        break;
      }
    }
  }
}

if (summaries.length === 0) {
  console.error('No completed SP500ema research runs with diagnostics were found.');
  process.exitCode = 1;
} else {
  writeFileSync(resolve(outDirectory, 'summary.json'), JSON.stringify(summaries, null, 2) + '\n');
  for (const summary of summaries) {
    console.log(`${summary.label} closed=${summary.total.n} paths=${summary.total.paths} linked=${summary.withSignal} pf=${summary.total.pf}`);
  }
}
