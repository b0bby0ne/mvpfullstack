import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const days=read('WindowSummary'),windows=read('Windows');
const positions=Object.groupBy(read('Positions'),x=>x.name+'_'+x.from);
const metrics=a=>{
 let g=0,l=0;
 for(const row of a){const v=Math.round(100*row.net);if(v>0)g+=v;else l-=v;}
 return {N:a.length,net:(g-l)/100,pf:l?+(g/l).toFixed(4):''};
};
const key=x=>x.group+' '+x.side;
const rows=[],summary=[];
for(const w of days){
 const {name,from,start,end}=w;
 const slice=n=>positions[n+'_'+from].filter(x=>x.time.slice(0,10)>=start&&x.time.slice(0,10)<=end);
 const chosen=slice(name),baseline=slice('Trace');
 const actual=metrics(chosen),ref=metrics(baseline);
 assert.equal(actual.net,+w.lowestNet);
 const original=windows.find(x=>x.name==='Trace'&&x.from===from&&x.start===start&&x.end===end);
 assert.equal(ref.net,+original.net);
 const groups=[...new Set([...chosen,...baseline].map(key))].sort();
 const detail=groups.map(label=>{
  const a=metrics(chosen.filter(x=>key(x)===label)),b=metrics(baseline.filter(x=>key(x)===label));
  return {name,from,start,end,label,...a,baseN:b.N,baseNet:b.net,deltaNet:+(a.net-b.net).toFixed(2)};
 }).sort((a,b)=>a.net-b.net);
 assert.equal(detail.reduce((s,x)=>s+Math.round(100*x.deltaNet),0),Math.round(100*(actual.net-ref.net)));
 const low=detail.toSorted((a,b)=>a.deltaNet-b.deltaNet)[0];
 summary.push({name,from,start,end,...actual,baseNet:ref.net,deltaNet:+(actual.net-ref.net).toFixed(2),
  worstGroup:detail[0].label,worstGroupNet:detail[0].net,worstDeltaGroup:low.label,worstDelta:low.deltaNet});
 rows.push(...detail);
}
const fixed=[],pairs=[],reference=[];
const weakPeriods=read('../RC12/WindowSummary').filter(x=>x.name==='Soft');
const savedSoft=read('../RC12/Positions').filter(x=>x.name==='Soft');
for(const w of days){
 const {name,from}=w;
 const ref=positions['Trace_'+from],test=positions[name+'_'+from];
 const annual=from==='2026.01.01';
 const previous=weakPeriods.find(x=>x.from===from);
 const during=x=>x.time.slice(0,10)>=previous.start && x.time.slice(0,10)<=previous.end;
 const before=metrics(ref.filter(during)),after=metrics(test.filter(during));
 assert.equal(metrics(savedSoft.filter(x=>x.from===from&&during(x))).net,+previous.lowestNet);
 reference.push({name,from,start:previous.start,end:previous.end,...after,baseNet:before.net,
   basePF:before.pf,deltaNet:+(after.net-before.net).toFixed(2)});
 for(const grp of ['E04 BUY','E03 BUY','E03 SELL','PB23 SELL','SWEEP SELL','Other']){
  const active=x=>grp==='Other'?!['E04 BUY','E03 BUY','E03 SELL','PB23 SELL','SWEEP SELL'].includes(key(x)):key(x)===grp;
  const scope=x=>x.time>='2026-02-09'&&x.time<'2026-03-06';
  const select=(list,inScope)=>list.filter(x=>active(x)&&(!inScope||scope(x)));
  if(annual){
   const a=metrics(select(test,true)),b=metrics(select(ref,true));
   fixed.push({name,grp,...a,baseN:b.N,baseNet:b.net,deltaNet:+(a.net-b.net).toFixed(2)});
  }
  if(grp==='Other')continue;
  const a=select(test,false),b=select(ref,false);
  const entry=x=>x.time.slice(0,16);
  const left=new Map(b.map(x=>[entry(x),x])),right=new Map(a.map(x=>[entry(x),x]));
  assert.equal(left.size,b.length);assert.equal(right.size,a.length);
  const kept=a.filter(x=>left.has(entry(x)));
  const lost=b.filter(x=>!right.has(entry(x)));
  const added=a.filter(x=>!left.has(entry(x)));
  const initial=metrics(b),current=metrics(a);
  const retainedChange=kept.reduce((s,x)=>s+Math.round(x.net*100)-Math.round(100*left.get(entry(x)).net),0);
  const deltaNet=+(current.net-initial.net).toFixed(2);
  assert.equal(retainedChange+Math.round(100*metrics(added).net)-Math.round(100*metrics(lost).net),Math.round(100*deltaNet));
  pairs.push({name,from,grp,N:current.N,net:current.net,pf:current.pf,baseNet:initial.net,deltaNet,
   lost:lost.length,lostNet:metrics(lost).net,added:added.length,addedNet:metrics(added).net,
   kept:kept.length,retainedChange:retainedChange/100});
 }
}
for(const [file,data] of [['StressSummary',summary],['StressDetails',rows],['FixedStress',fixed],['EntryChanges',pairs],['SoftWindows',reference]]){
 const keys=Object.keys(data[0]);
 fs.writeFileSync(file+'.csv',[keys.join(','),...data.map(row=>keys.map(k=>row[k]).join(','))].join('\n')+'\n');
}
console.log('Checked',summary.length,'worst windows against identical dates in RC12 Soft');
