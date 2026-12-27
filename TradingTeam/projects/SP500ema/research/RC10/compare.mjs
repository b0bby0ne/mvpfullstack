import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../tests/RC10/',import.meta.url)));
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
const ref=read('../RC9/Runs').filter(r=>r.name==='Stack');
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
 assert.equal(m.N,+r.N);assert.equal(m.net,+r.Net);assert.equal(m.pf,+r.PF);
 if(name==='Trace'){
  const old=ref.find(x=>x.from===from);
  for(const k of ['N','Net','PF','DD','W','gross','abs'])assert.equal(+r[k],+old[k],k);
 }
 const pure=lanes.filter(x=>x.name===name&&x.from===from&&x.mode==='exclusive'&&x.side==='ALL');
 assert.equal(pure.reduce((s,x)=>s+Number(x.N),0),+r.N);
 assert.equal(pure.reduce((s,x)=>s+Math.round(100*x.Net),0),Math.round(+r.Net*100));
 deltas.push({name,from,N:r.N-control.N,net:+(r.Net-control.Net).toFixed(2),pf:+(r.PF-control.PF).toFixed(4),dd:+(r.DD-control.DD).toFixed(4)});
 const fields=['SWEEP','PB23','E07','E04'];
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
 assert.equal(new Set(series.map(x=>x.rc10)).size,1);
 const tail=losses.find(x=>x.from===continuous&&x.name===name&&x.group==='ALL');
 const base=losses.find(x=>x.from===continuous&&x.name==='Trace'&&x.group==='ALL');
 const track=lanes.filter(x=>x.name===name&&x.from===continuous&&x.mode==='contains'&&x.side==='ALL');
 const weak=track.filter(x=>x.PF!==''&&+x.PF<1.5).map(x=>x.group).join('|');
 const blank=track.filter(x=>x.PF==='').map(x=>x.group).join('|');
 const prefix=parts.find(x=>x.name===name&&x.period==='ToDec15');
 const fail=[];
 const feb=n=>metrics(bins[n+'_'+continuous].filter(x=>x.time>='2026-02-09'&&x.time<'2026-03-06'));
 const stress=feb(name),previous=feb('Trace');
 const worst=read('WindowSummary').find(x=>x.from===continuous&&x.name===name);
 if(stress.net<=previous.net||+worst.lowestNet<previous.net)fail.push('stress');
 const noSep=n=>metrics(bins[n+'_'+continuous].filter(x=>!x.time.startsWith('2026-09')));
 const ex=noSep(name),exRef=noSep('Trace');
 if(ex.net<=exRef.net||ex.pf<=exRef.pf)fail.push('noSep');
 if(+Y26.N<0.97*base.N)fail.push('volume'); if(+Y26.Net<=base.net)fail.push('net');
 if(+Y26.DD>=1.0)fail.push('DD');
 if(+Y25.PF<1.2995||+Y25.Net<=0)fail.push('2025');
 if(+H224.Net<=0)fail.push('H224');
 if(+Dec08.PF<1.5)fail.push('Dec08');
 if(tail.largeLoss>=base.largeLoss)fail.push('largeLoss');
 if(weak)fail.push('setups');
 screen.push({name,flags:Y26.rc10,h124:H124.Net,h224:H224.Net,pf25:Y25.PF,net25:Y25.Net,N:Y26.N,net26:Y26.Net,pf26:Y26.PF,dd26:Y26.DD,
  bigN:tail.largeN,bigLoss:tail.largeLoss,pfToDec15:prefix.pf,netToDec15:prefix.net,pf08:Dec08.PF,net08:Dec08.Net,pf16:Dec16.PF,net16:Dec16.Net,weak,blank,
  netNoSep:ex.net,pfNoSep:ex.pf,deltaNoSep:+(ex.net-exRef.net).toFixed(2),
  stressNet:stress.net,stressPF:stress.pf,worstNet:worst.lowestNet,worstStart:worst.start,worstEnd:worst.end,
  screen:fail.join('|')||'PASS',goal:!fail.length&&+Y26.PF>=2.30?'YES':'NO'});
}
const archived=read('../RC9/Runs').filter(r=>r.name==='Pair');
const archivedPositions=Object.groupBy(read('../RC9/Positions').filter(r=>r.name==='Pair'),x=>x.from);
const benchmark=[];
for(const p of periods){
 const from=p.FromServerDate;
 const broad=archived.find(r=>r.from===from);
 assert.equal(broad.delay,'200');
 assert.equal(broad.rc9,'3');
 assert.equal(broad.version,'1.089');
 const group=runs.filter(x=>x.from===from);
 for(const r of [...group,broad]){
  const orders=r.name==='Pair'?archivedPositions[from]:bins[r.name+'_'+from];
  const m=metrics(orders);
  assert.equal(+r.Net,m.net);assert.equal(+r.PF,m.pf);assert.equal(+r.N,m.N);
  const noSep=from===continuous?metrics(orders.filter(x=>!x.time.startsWith('2026-09'))):null;
  benchmark.push({name:r.name,from,source:r.name==='Pair'?'RC9 archive':'RC10 runs',
   N:r.N,Net:r.Net,PF:r.PF,WinPct:r.WinPct,DD:r.DD,perDay:r.perDay,
   bigN:m.largeN,bigLoss:m.largeLoss,netNoSep:noSep?.net??'',pfNoSep:noSep?.pf??'',
   deltaNetVsPair:+(r.Net-broad.Net).toFixed(2),deltaPFVsPair:+(r.PF-broad.PF).toFixed(4)});
 }
}
write('Benchmark',benchmark);
write('Screen',screen);write('Deltas',deltas);write('TailLoss',losses);write('Segments',parts);
console.log('Profiles with all six periods:',screen.length,'Meeting goal:',screen.filter(x=>x.goal==='YES').map(x=>x.name));
