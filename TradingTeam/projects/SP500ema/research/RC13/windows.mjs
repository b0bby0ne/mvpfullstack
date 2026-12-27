import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../tests/RC13/',import.meta.url)));
function read(name){
 const [h,...lines]=fs.readFileSync(name+'.csv','utf8').trim().split(/\r?\n/);
 const keys=h.split(',');
 return lines.map(row=>Object.fromEntries(row.split(',').map((v,i)=>[keys[i],v])));
}
function save(name,a){
 const keys=Object.keys(a[0]);
 fs.writeFileSync(name+'.csv',[keys.join(','),...a.map(x=>keys.map(k=>x[k]).join(','))].join('\n')+'\n');
}
const positions=read('Positions'),runs=read('Runs'),windows=[],risk=[],split=[];
const cent=x=>Math.round(+x.net*100);
const daily=x=>x.time.slice(0,10);
function perf(a){
 let profit=0,loss=0;
 for(const x of a){const v=cent(x);if(v>0)profit+=v;else loss-=v;}
 return {N:a.length,net:(profit-loss)/100,PF:loss?+(profit/loss).toFixed(4):'',gross:profit/100,loss:loss/100};
}
for(const [from,all] of Object.entries(Object.groupBy(positions,x=>x.from))){
 const days=[...new Set(all.map(daily))].sort();
 const groups=Object.groupBy(all,x=>x.name);
 const labels=[...new Set(all.map(x=>x.group+'@'+x.side))].sort();
 const bars=Object.fromEntries(Object.entries(groups).map(([name,a])=>[name,Object.groupBy(a,daily)]));
 for(const [name,a] of Object.entries(groups)){
  const run=runs.find(r=>r.name===name&&r.from===from);
  const exact=Object.groupBy(a,x=>x.group+'@'+x.side);
  const detail=labels.map(k=>{
   const [group,side]=k.split('@');
   return {name,from,group,side,...perf(exact[k]??[])};
  });
  assert.equal(detail.reduce((s,x)=>s+cent(x),0),Math.round(100*run.Net));
  split.push(...detail);
  if(!['2025.01.01','2026.01.01'].includes(from))continue;
  const samples=[];
  for(let i=0;i+20<=days.length;i++){
   const period=days.slice(i,i+20);
   const metric=key=>perf(period.flatMap(d=>bars[key][d]??[]));
   const p=metric(name),ref=metric('Trace');
   samples.push({name,from,start:period[0],end:period.at(-1),...p,delta:(cent(p)-cent(ref))/100});
  }
  windows.push(...samples);
  const worst=samples.toSorted((x,y)=>x.net-y.net)[0];
  risk.push({name,from,total:samples.length,positive:samples.filter(x=>x.net>0).length,
    above15:samples.filter(x=>x.PF!==''&&x.PF>=1.5).length,better:samples.filter(x=>x.delta>0).length,
    worse:samples.filter(x=>x.delta<0).length,lowestNet:worst.net,start:worst.start,end:worst.end});
 }
}
save('ExactSignals',split);save('Windows',windows);save('WindowSummary',risk);
console.log('Checked',windows.length,'overlapping windows and',split.length,'exact signal groups');
