import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../tests/RC13/',import.meta.url)));
export function read(name){
 const [h,...r]=fs.readFileSync(name+'.csv','utf8').trim().split(/\r?\n/);
 const keys=h.split(',');
 return r.map(row=>Object.fromEntries(row.split(',').map((v,i)=>[keys[i],v])));
}
function write(name,a){
 const keys=Object.keys(a[0]);
 fs.writeFileSync(name+'.csv',[keys.join(','),...a.map(x=>keys.map(k=>x[k]).join(','))].join('\n')+'\n');
}
const periods=read('Periods'),runs=read('Runs'),lanes=read('Lanes'),positions=read('Positions');
const ref=read('../RC12/Runs').filter(r=>r.name==='Soft');
const money=x=>Math.round(+x.net*100);
function metrics(a){
 const gain=a.reduce((s,x)=>s+Math.max(0,money(x)),0);
 const loss=a.reduce((s,x)=>s+Math.max(0,-money(x)),0);
 const big=a.filter(x=>money(x)<=-1000);
 return {N:a.length,net:(gain-loss)/100,pf:loss?+(gain/loss).toFixed(4):'',profit:gain/100,loss:loss/100,
  largeN:big.length,largeLoss:big.reduce((s,x)=>s-money(x),0)/100,worst:Math.min(0,...a.map(money))/100};
}
const bins=Object.groupBy(positions,x=>x.name+'_'+x.from);
const losses=[],parts=[],deltas=[],screen=[];
const continuous='2026.01.01';
for(const r of runs){
 const {name,from}=r;
 const rows=bins[name+'_'+from], m=metrics(rows);
 const control=runs.find(x=>x.name==='Trace'&&x.from===from);
 assert.equal(m.N,+r.N);assert.equal(m.net,+r.Net);assert.equal(String(m.pf),r.PF);
 if(name==='Trace'){
  const old=ref.find(x=>x.from===from);
  assert.equal(+r.N,+old.N);
  const diffs=fs.existsSync('ReplayDifferences.csv')?read('ReplayDifferences').filter(x=>x.from===from):[];
  assert.equal(Math.round(r.Net*100)-Math.round(old.Net*100),diffs.reduce((s,d)=>s+Math.round(d.delta*100),0));
 }
 const pure=lanes.filter(x=>x.name===name&&x.from===from&&x.mode==='exclusive'&&x.side==='ALL');
 assert.equal(pure.reduce((s,x)=>s+Number(x.N),0),+r.N);
 assert.equal(pure.reduce((s,x)=>s+Math.round(100*x.Net),0),Math.round(+r.Net*100));
 deltas.push({name,from,N:r.N-control.N,net:+(r.Net-control.Net).toFixed(2),pf:r.PF===''||control.PF===''?'':+(r.PF-control.PF).toFixed(4),dd:+(r.DD-control.DD).toFixed(4)});
 const fields=['E03','PB23','SWEEP','E04'];
 for(const g of ['ALL',...fields,'REST']){
  const group=g==='ALL'?rows:rows.filter(x=>g==='REST'?!fields.includes(x.group):x.group===g);
  for(const side of g==='ALL'||g==='REST'?['ALL']:['ALL','BUY','SELL']){
   losses.push({name,from,group:g,side,...metrics(side==='ALL'?group:group.filter(x=>x.side===side))});
  }
 }
 if(from===continuous){
  for(const [period,lo,hi] of [['JanNov','2026-01-01','2026-12-01'],['Dec01_07','2026-12-01','2026-12-08'],['Dec08_15','2026-12-08','2026-12-16'],['Dec16_17','2026-12-16','2026-12-18'],['ToDec07','2026-01-01','2026-12-08'],['ToDec15','2026-01-01','2026-12-16']]){
   const a=rows.filter(v=>v.time>=lo&&v.time<hi);
   parts.push({name,period,...metrics(a)});
  }
  const separate=parts.filter(x=>x.name===name&&!x.period.startsWith('To'));
  assert.equal(separate.reduce((s,x)=>s+money(x),0),Math.round(+r.Net*100));
 }
}
for(const [name,series] of Object.entries(Object.groupBy(runs,r=>r.name))){
 if(series.length!==periods.length)continue;
 const rows=Object.fromEntries(periods.map(p=>[p.Label,series.find(x=>x.from===p.FromServerDate)]));
 const {H124,H224,Y25,Y26,Dec08,Dec16}=rows;
 assert(Object.values(rows).every(Boolean));
 assert.equal(new Set(series.map(x=>x.rc13)).size,1);
 const tail=losses.find(x=>x.from===continuous&&x.name===name&&x.group==='ALL');
 const base=losses.find(x=>x.from===continuous&&x.name==='Trace'&&x.group==='ALL');
 const track=lanes.filter(x=>x.name===name&&x.from===continuous&&x.mode==='contains'&&x.side==='ALL');
 const weak=track.filter(x=>x.PF!==''&&+x.PF<1.5).map(x=>x.group).join('|');
 const blank=track.filter(x=>x.PF==='').map(x=>x.group).join('|');
 const prefix=parts.find(x=>x.name===name&&x.period==='ToDec15');
 const fail=[];
 const feb=n=>metrics(bins[n+'_'+continuous].filter(x=>x.time>='2026-02-09'&&x.time<'2026-03-06'));
 const stress=feb(name);
 const worst=read('WindowSummary').find(x=>x.from===continuous&&x.name===name);
 
 const noSep=n=>metrics(bins[n+'_'+continuous].filter(x=>!x.time.startsWith('2026-09')));
 const ex=noSep(name),exRef=noSep('Trace');
 if(ex.net<=exRef.net||ex.pf<=exRef.pf)fail.push('noSep');
 if(+Y26.N<0.95*base.N)fail.push('volume'); if(+Y26.Net<=base.net)fail.push('net');
 if(+Y26.DD>=0.75)fail.push('DD');
 const previous25=runs.find(x=>x.name==='Trace'&&x.from===Y25.from);
 if(+Y25.PF<+previous25.PF||+Y25.Net<=+previous25.Net)fail.push('2025');
 if(+H224.Net<=0)fail.push('H224');
 if(+Dec08.PF<1.5)fail.push('Dec08');
 if(tail.largeLoss>=base.largeLoss)fail.push('largeLoss');
 if(weak)fail.push('setups');
 screen.push({name,flags:Y26.rc13,h124:H124.Net,h224:H224.Net,pf25:Y25.PF,net25:Y25.Net,N:Y26.N,net26:Y26.Net,pf26:Y26.PF,dd26:Y26.DD,
  bigN:tail.largeN,bigLoss:tail.largeLoss,pfToDec15:prefix.pf,netToDec15:prefix.net,pf08:Dec08.PF,net08:Dec08.Net,pf16:Dec16.PF,net16:Dec16.Net,weak,blank,
  netNoSep:ex.net,pfNoSep:ex.pf,deltaNoSep:+(ex.net-exRef.net).toFixed(2),
  stressNet:stress.net,stressPF:stress.pf,worstNet:worst.lowestNet,worstStart:worst.start,worstEnd:worst.end,
  screen:fail.join('|')||'PASS',goal:!fail.length&&5*Math.round(100*Y26.gross)>=13*Math.round(100*Y26.abs)&&+Y26.Net>2135.67?'YES':'NO'});
}
const archived=read('../RC12/Runs').filter(r=>r.name==='Full');
const archivedPositions=Object.groupBy(read('../RC12/Positions').filter(r=>r.name==='Full'),x=>x.from);
const benchmark=[];
for(const p of periods){
 const from=p.FromServerDate;
 const broad=archived.find(r=>r.from===from);
 assert.equal(broad.delay,'200');
 assert.equal(broad.rc12,'7');
 assert.equal(broad.version,'1.093');
 const group=runs.filter(x=>x.from===from);
 for(const r of [...group,broad]){
  const orders=r.name==='Full'?archivedPositions[from]:bins[r.name+'_'+from];
  const m=metrics(orders);
  assert.equal(+r.Net,m.net);assert.equal(r.PF,String(m.pf));assert.equal(+r.N,m.N);
  const noSep=from===continuous?metrics(orders.filter(x=>!x.time.startsWith('2026-09'))):null;
  benchmark.push({name:r.name,from,source:r.name==='Full'?'RC12 archive':'RC13 runs',
   N:r.N,Net:r.Net,PF:r.PF,WinPct:r.WinPct,DD:r.DD,perDay:r.perDay,
   bigN:m.largeN,bigLoss:m.largeLoss,netNoSep:noSep?.net??'',pfNoSep:noSep?.pf??'',
   deltaNetVsFull:+(r.Net-broad.Net).toFixed(2),deltaPFVsFull:r.PF===''||broad.PF===''?'':+(r.PF-broad.PF).toFixed(4)});
 }
}
write('Benchmark',benchmark);
write('Screen',screen);write('Deltas',deltas);write('TailLoss',losses);write('Segments',parts);
console.log('Profiles with all six periods:',screen.length,'Meeting goal:',screen.filter(x=>x.goal==='YES').map(x=>x.name));
