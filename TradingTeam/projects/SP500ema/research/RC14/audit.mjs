import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../',import.meta.url)));
const day=process.argv.includes('--day');
const journals=process.argv.slice(2).filter(x=>!x.startsWith('--'));
assert(journals.length,'Pass the UTF-16LE Tester journal(s) for the runs');
const dir=day?'tests/RC14/Day/':'tests/RC14/';
fs.mkdirSync(dir,{recursive:true});
const out=(name,data)=>{
 if(!data.length)return;
 const keys=[...new Set(data.flatMap(x=>Object.keys(x)))];
 const str=[keys.join(','),...data.map(x=>keys.map(k=>x[k]??'').join(','))].join('\n');
 fs.writeFileSync(dir+name+'.csv',str+'\n');
};
const parse=s=>Object.fromEntries([...s.matchAll(/(\w+)=([^\s]+)/g)].map(m=>[m[1],m[2]]));
const runs=new Map(),sources=[];
const filter=day?/^Day14-(Base|Rules)-2026\.12\.(18-2026\.12\.19|19-2026\.12\.24)\.log$/:
 /^RC14-\w+-[\d.]+-[\d.]+\.log$/;
for(const file of fs.readdirSync('build').filter(n=>filter.test(n))){
 const [,matrix,from,to]=file.slice(0,-4).split('-');
 for(const line of fs.readFileSync('build/'+file,'utf8').trim().split(/\r?\n/)){
  const m=line.trim().match(/^(\w+) \w+\t0\t(\S+)\t.* SP500ema METRICS /);
  if(!m)continue;
  const [,name,clock]=m;
  const ini=fs.readFileSync('build/'+file.slice(0,-4)+'-'+name+'.ini','utf16le');
  const cfg=Object.fromEntries(ini.split(/\r?\n/).filter(s=>s.includes('=')).map(s=>s.split('||')[0].split('=')));
  assert(cfg.ExecutionMode==='200'&&cfg.Model==='4'&&cfg.Symbol==='US500m'&&cfg.Period==='M1'&&cfg.FromDate===from&&cfg.ToDate===to);
  const base=fs.readFileSync('tests/SP500ema-PF-All-Net.set','utf8').trim().split(/\r?\n/);
  for(const line of base){
   const [k,v]=line.split('=');
   const expected={InpTesterE01SellStopATR:'12',InpTesterE01SellSizingStopATR:'14',InpTesterSweepSellTrailingDistanceATR:'1.25'};
   if(k!=='InpTesterIndependentLogPaths')assert.equal(cfg[k],expected[k]??v,k);
  }
  assert.equal(cfg.InpTesterIndependentLogPaths,name==='Trace'?'true':'false');

  assert.equal(cfg.InpRC2Rules,'89824259');
  assert.equal(cfg.InpRC7Rules,'7');assert.equal(cfg.InpRC8Rules,'3');assert.equal(cfg.InpRC9Rules,'7');assert.equal(cfg.InpRC10Rules,'33'); assert.equal(cfg.InpRC11Rules,'3');assert.equal(cfg.InpRC12Rules,'15');assert.equal(cfg.InpRC13Rules,'15'); if(name!=='Trace')assert.equal(+cfg.InpRC14Rules,({Control:0,Lock:1,Shield:2,Late:8,Sweep:4,Pair:11,Mix:15,Mild:31,Tight:47})[name]);
  assert.equal(cfg.InpTesterMaxPositions,'10');
  assert.equal(cfg.Deposit,'10000');assert.equal(cfg.Leverage,'100');
  assert.equal(cfg.InpTradeInTester,'true');
  assert(!runs.has(clock),'Timestamp collision '+clock);
  runs.set(clock,{name,from,to,cfg});
 }
}
const stats=[],quarters=[],lanes=[],paths=[],all=[],records=new Map();
const original=[];
const session=[];
for(const line of fs.readFileSync('tests/RC13/Positions.csv','utf8').trim().split(/\r?\n/)){
 const [name,from,id,serverTime,group,side,net]=line.split(',');
 
 if(name==='Blend')original.push({from,id,serverTime,group,side,net});
}
const names=['PB23','PB200','E01','E02','E03','E04','E05','E06','E07','SWEEP'];
const sum=a=>a.reduce((s,x)=>s+Math.round(x.net*100),0)/100;
const rnd=(x,n=2)=>+x.toFixed(n);
function performance(a){
 const wins=a.filter(x=>x.net>0),loss=a.filter(x=>x.net<0);
 const gross=sum(wins),abs=-sum(loss),net=sum(a),best=Math.max(0,...wins.map(x=>+x.net));
 return {N:a.length,W:wins.length,L:loss.length,Net:net,PF:abs?rnd(gross/abs,4):'',WinPct:a.length?rnd(wins.length*100/a.length):'',gross,abs,meanWin:wins.length?rnd(gross/wins.length):'',meanLoss:loss.length?rnd(abs/loss.length):'',worst:Math.min(0,...loss.map(x=>+x.net)),best,netWithoutBest:rnd(net-best)};
}
// Keep memory bounded on multi-GB UTF-16LE journals. Stream decoding also
// preserves characters and line endings that straddle a chunk boundary.
async function* batches(journal){
 let rest='';
 const stream=fs.createReadStream(journal,{encoding:'utf16le',highWaterMark:1024*1024,
  start:journal===journals[0]?Number(process.env.RC14_START||0):0});
 for await(const bytes of stream){
  const lines=(rest+bytes).split(/\r?\n/);
  rest=lines.pop();
  yield lines;
 }
 if(rest)yield [rest];
}
const weekdays=new Map();
let current;
for(const journal of journals){
 for await(const lines of batches(journal))for(const line of lines){
  if(line.includes('testing of Experts')&&line.includes('started with inputs:')){
   const m=line.match(/SP500ema-(1\.09[45])\.ex5 from ([\d.]+) 00:00 to ([\d.]+) 00:00/);
   current=m?{version:m[1],from:m[2],to:m[3],rows:{},inputs:{}}:null;
   continue;
  }
  if(!current)continue;
  if(line.includes('failed ') && line.includes('[Market closed]')){
   const m=line.match(/(\d{4}\.\d\d\.\d\d) (\d\d):\d\d:\d\d\s+failed (market|modify|close)/);
   if(m){
    if(!weekdays.has(m[1]))weekdays.set(m[1],new Date(m[1].replaceAll('.','-')+'T00:00:00Z').getUTCDay());
    const day=weekdays.get(m[1]);
    const kind=m[3]==='market'&&line.includes('close #')?'close':m[3];
    const key=[day,m[2],kind].join('|');
    const events=current.closed??={};
    events[key]=(events[key]??0)+1;
   }
  }
  if(!line.includes('SP500ema')&&!line.includes('RC2 ')&&!line.includes('Inp')&&!line.includes('ticks')&&!line.includes('RC10 PAUSE'))continue;
  if(line.includes("RC10 PAUSE blocked=")){const evt=parse(line);const elapsed=evt.blocked-evt.lastLoss;assert(elapsed>=0&&elapsed<1800);(current.pauses??=[]).push(elapsed);}
  if(line.includes('history ticks synchronized from'))current.tickEnd=line.match(/ to ([\d.]+)/)?.[1];
  if(line.includes('real ticks begin from ')){
   current.realFrom=line.match(/real ticks begin from ([\d.]+)/)[1];
   continue;
  }
  if(line.includes('\t  Inp')){
   Object.assign(current.inputs,parse(line));continue;
  }
  const t=line.match(/(?:SP500ema|RC2) (PRIMARY_POSITION|INDEPENDENT_EXIT|INDEPENDENT_PATH|CONTEXT|OPEN|SAMPLE|INDEPENDENT|METRICS|\w+_EXIT) (.+)$/);
  if(!t)continue;
  const [,tag,raw]=t,d=parse(raw);
  if(tag==='INDEPENDENT'){current.trail=d;continue}
  if(tag!=='METRICS'){
   const id=d.id??d.ticket;
   if(!id)continue;
   const row=current.rows[id]??={id};
   if(tag==='SAMPLE'){
    for(const k of ['elapsed','mfe','mae','move'])row[k+d.minute]=d[k];
   }else if(d.ticket){
    if(d.closed==='yes'){
     row.closeAction=tag;
     if(tag==='RC12_BRAKE_EXIT'||tag==='RC13_SNAP_EXIT'){
      const stamp=line.match(/(\d{4}\.\d{2}\.\d{2}) (\d{2}:\d{2}:\d{2})\s+SP500ema (?:RC12_BRAKE_EXIT|RC13_SNAP_EXIT)/);
      assert(stamp);
      row.closed_at=Date.parse(stamp[1].replaceAll('.','-')+'T'+stamp[2]+'Z')/1000;
     }
    }
   }
   else Object.assign(row,d);
   continue;
  }
  const run=current;current=null;
  const clock=line.split('\t')[2],match=runs.get(clock);
  if(!match)continue;
  const {name,from,to,cfg}=match;
  for(const [key,n] of Object.entries(run.closed??{})){
   const [weekday,hour,action]=key.split('|');
   session.push({name,from,weekday,hour,action,n});
  }
  assert.equal(run.from,from);
  assert.equal(run.to,to);
  assert.equal(run.realFrom,'2026.01.01');
  sources.push({name,from,toExclusive:to,firstRealTickDate:run.realFrom,lastSyncedTickDate:run.tickEnd??'',metricsServerTime:line.split('\t')[4].slice(0,19),
    source:to<=run.realFrom?'generated_M1':'real_tick_mode',delay:cfg.ExecutionMode,base:cfg.InpRC2Rules,rc14:cfg.InpRC14Rules??0});
  assert(cfg.Expert.endsWith(run.version+'.ex5'));
  assert.equal(run.version,name==='Trace'?'1.094':'1.095');
  assert.equal(+d.opened,+d.closed);
  for(const [k,v] of Object.entries(cfg)){
   if(!k.startsWith('Inp'))continue;
   const actual=run.inputs[k];
   assert(actual===v || (actual!=='' && v!=='' && Number.isFinite(+v) && +actual===+v),
    [name,from,k,v,actual].join(' '));
  }
  for(const k of ['InpTesterSweepSellTrailingDistanceATR','InpTesterSweepSellWickStopBufferATR','InpTesterE01SellMinBreakATR','InpTesterE01SellStopATR','InpTesterE01SellSizingStopATR']){
   assert.equal(+run.inputs[k],+cfg[k],name+' '+k);
  }
  for(const k of ['InpRC2Rules','InpRC7Rules','InpRC8Rules','InpRC9Rules','InpRC10Rules','InpRC11Rules','InpRC12Rules','InpRC13Rules','InpRC14Rules','InpTesterIndependentExitHoursMask','InpTesterE01SellStallMinutes','InpTesterIndependentLogPaths','InpTesterMaxPositions']){
   if(k in cfg)assert.equal(run.inputs[k],cfg[k],name+' '+k);
  }
  const key={name,from};
  const rows=Object.values(run.rows).filter(x=>x.net!=null);
  for(const x of rows.filter(r=>r.closeAction==='RC12_BRAKE_EXIT')){
   assert((+cfg.InpRC12Rules&1)!==0);
   assert.equal(+x.setups,32);
   assert.equal(x.side,'BUY');
   assert(x.closed_at-x.opened_at>=180 && x.closed_at-x.opened_at<=240,JSON.stringify(x));
  }
  const snaps=rows.filter(x=>x.closeAction==='RC13_SNAP_EXIT');
  for(const x of snaps){
   assert((+cfg.InpRC13Rules&1)!==0 && +x.setups===32 && x.side==='BUY');
   assert(x.closed_at-x.opened_at>=60 && x.closed_at-x.opened_at<=120,JSON.stringify(x));
  }
  const p=performance(rows);
  assert.equal(p.N,+d.closed);assert.equal(p.Net,+d.net_profit);
  assert.equal(p.W,+d.winners);
  if(p.abs>0)assert(Math.abs(p.PF-Number(d.profit_factor))<0.00011);
  assert(+run.trail.peak<=10);
  const sig=name+'_'+from;
  assert(!records.has(sig),sig); records.set(sig,true);
  stats.push({...key,...p,snaps:snaps.length,DD:+d.equity_dd_pct,days:+d.valid_days,perDay:+d.trades_per_day,peak:+run.trail.peak,trails:+run.trail.trail_updates,version:run.version,delay:200,flags:+cfg.InpRC2Rules,givebackExits:rows.filter(x=>x.closeAction==='RC3_GIVEBACK_EXIT').length,earlyExits:rows.filter(x=>x.closeAction==='RC4_EARLY_EXIT').length});
  stats.at(-1).stallExits=rows.filter(x=>x.closeAction==='RC6_STALL_EXIT').length;
  stats.at(-1).brakeExits=rows.filter(x=>x.closeAction==='RC12_BRAKE_EXIT').length;
  stats.at(-1).pauses=run.pauses?.length??0;stats.at(-1).cooldownSeconds=run.pauses?.join('|')??'';stats.at(-1).guardExits=rows.filter(x=>x.closeAction==='RC8_GUARD_EXIT').length;stats.at(-1).rc14=+(cfg.InpRC14Rules??0);
  for(const row of rows){
   const date=new Date(row.opened_at*1000);
   row.serverTime=date.toISOString().slice(0,19);
   row.q=date.getUTCFullYear()+'Q'+(1+Math.floor(date.getUTCMonth()/3));
   row.group=names.filter((_,i)=>row.setups&(1<<i)).join('+');
   all.push({...key,id:row.id,time:row.serverTime,group:row.group,side:row.side,net:row.net,expertExit:row.closeAction??'',
    snapSeconds:row.closeAction==='RC13_SNAP_EXIT'?row.closed_at-row.opened_at:'',brakeSeconds:row.closeAction==='RC12_BRAKE_EXIT'?row.closed_at-row.opened_at:''});
   if(name==='Trace'){
    row.ema23GapATR=rnd((row.fill-row.ema23)/row.atr,5);
    row.ema200GapATR=rnd((row.fill-row.ema200)/row.atr,5);
    row.slopeATR=rnd(row.slope/row.atr,5);
    row.mfeATR=rnd(row.mfe_r*Math.abs(row.fill-row.sl)/row.atr,5);
    row.maeATR=rnd(row.mae_r*Math.abs(row.fill-row.sl)/row.atr,5);
    paths.push({...key,...row});
   }
  }
  for(const q of new Set(rows.map(x=>x.q))){
   quarters.push({...key,q,...performance(rows.filter(x=>x.q===q))});
  }
  for(const mode of ['exclusive','contains'])for(const s of [...names,...(mode==='exclusive'?['COMBINED']:[])]){
   const a=rows.filter(x=>s==='COMBINED'?x.group.includes('+'):mode==='contains'?x.group.split('+').includes(s):x.group===s);
   for(const side of ['ALL','BUY','SELL']){
    const b=side==='ALL'?a:a.filter(x=>x.side===side);
    lanes.push({...key,mode,group:s,side,...performance(b)});
   }
  }
 }
}
const sort=(a,b)=>a.from.localeCompare(b.from)||a.name.localeCompare(b.name);
if(!day){
 const key=x=>[x.from,x.serverTime.slice(0,16),x.group,x.side].join('|');
 const index=a=>{const m=new Map(a.map(x=>[key(x),x]));assert.equal(m.size,a.length);return m;};
 const before=index(original),now=index(paths);
 const differences=[];
 for(const k of new Set([...before.keys(),...now.keys()])){
  const a=before.get(k),b=now.get(k),x=a??b;
  if(!a||!b||+a.net!==+b.net||a.serverTime!==b.serverTime)
   differences.push({from:x.from,time:x.serverTime,group:x.group,side:x.side,change:!a?'added':!b?'missing':'changed',
    previous:a?.net,current:b?.net,delta:rnd(+(b?.net??0)- +(a?.net??0))});
 }
 out('ReplayDifferences',differences);
 console.log('Trace vs archived Blend:',paths.length,original.length,'differences:',differences.length);
}
out('ClosedSession',session);
for(const [name,data] of Object.entries({Runs:stats,Quarters:quarters,Lanes:lanes,Paths:paths,Positions:all,Sources:sources}))out(name,data.sort(sort));
console.log({expected:runs.size,matched:stats.length,positions:all.length,paths:paths.length,incomplete:paths.filter(x=>!x.fill||!x.ema23||!x.reason||!x.mfe_r).length});
assert.equal(stats.length,runs.size);
