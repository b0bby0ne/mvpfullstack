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
for(const [file,data] of [['StressSummary',summary],['StressDetails',rows]]){
 const keys=Object.keys(data[0]);
 fs.writeFileSync(file+'.csv',[keys.join(','),...data.map(row=>keys.map(k=>row[k]).join(','))].join('\n')+'\n');
}
console.log('Checked',summary.length,'worst windows against identical dates in RC8 Duo');
