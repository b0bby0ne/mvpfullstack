import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../tests/RC13/',import.meta.url)));
function read(file){
 const [header,...lines]=fs.readFileSync(file+'.csv','utf8').trim().split(/\r?\n/);
 const keys=header.split(',');
 return lines.map(line=>Object.fromEntries(line.split(',').map((v,i)=>[keys[i],v])));
}
function write(file,rows){
 const k=Object.keys(rows[0]);
 fs.writeFileSync(file+'.csv',[k.join(','),...rows.map(r=>k.map(x=>r[x]).join(','))].join('\n')+'\n');
}
const all=read('Positions'), sums=read('Runs');
const amount=r=>Math.round(100*r.net);
const net=a=>a.reduce((s,x)=>s+amount(x),0);
const value=n=>(n/100).toFixed(2);
const perRun=Object.groupBy(all,x=>x.name+'_'+x.from);
const grouped=[],contrasts=[],checks=[];
for(const run of sums){
 const {name,from}=run;
 const test=perRun[name+'_'+from],base=perRun['Trace_'+from];
 assert(test&&base);
 const label=x=>x.group.includes('+')?'COMBINED':x.group;
 const groups=new Set([...test,...base].map(label));
 const dates=Object.groupBy(test,x=>x.time.slice(0,10));
 const refDays=Object.groupBy(base,x=>x.time.slice(0,10));
 const days=[...new Set([...Object.keys(dates),...Object.keys(refDays)])];
 const daily=days.map(d=>net(dates[d]??[]));
 const deltas=days.map((d,i)=>daily[i]-net(refDays[d]??[]));
 const best=Math.max(0,...daily),bestDelta=Math.max(0,...deltas);
 const exSweep=test.filter(x=>!x.group.includes('SWEEP'));
 checks.push({name,from,net:run.Net,bestDay:value(best),withoutBestDay:value(net(test)-best),
  worstDay:value(Math.min(...daily)),netNoSweepSignals:value(net(exSweep)),
  deltaVsRC12:value(net(test)-net(base)),deltaWithoutBestDayOfImprovement:value(net(test)-net(base)-bestDelta),
  improvedDays:deltas.filter(x=>x>0).length,worseDays:deltas.filter(x=>x<0).length,
  equalDays:deltas.filter(x=>x===0).length,daysWithEntriesEither:days.length});
 let total=0;
 for(const g of groups){
  const slice=test.filter(x=>label(x)===g),ref=base.filter(x=>label(x)===g);
  const change=net(slice)-net(ref);
  total+=change;
  grouped.push({name,from,group:g,n:slice.length,net:value(net(slice)),nRef:ref.length,netRef:value(net(ref)),delta:value(change)});
 }
 assert.equal(total,net(test)-net(base));
 // Entry keys are matched to the M1 bar, side and complete mask. Matching
 // tickets across two tester runs would incorrectly associate unrelated fills.
 const key=x=>[x.time.slice(0,16),x.group,x.side].join('|');
 const left=new Map(base.map(x=>[key(x),x])),right=new Map(test.map(x=>[key(x),x]));
 assert.equal(left.size,base.length);
 assert.equal(right.size,test.length);
 const removed=base.filter(x=>!right.has(key(x)));
 const newEntries=test.filter(x=>!left.has(key(x)));
 const kept=test.filter(x=>left.has(key(x)));
 const retainedDelta=kept.reduce((s,x)=>s+amount(x)-amount(left.get(key(x))),0);
 assert.equal(net(test)-net(base),net(newEntries)-net(removed)+retainedDelta);
 contrasts.push({name,from,removed:removed.length,removedNet:value(net(removed)),newEntries:newEntries.length,
  newNet:value(net(newEntries)),retained:kept.length,retainedDelta:value(retainedDelta),netChange:value(net(test)-net(base))});
}
write('Contribution',grouped);
write('Matching',contrasts);
write('Sensitivity',checks);
console.log('Reconciled net and grouped contributions for',sums.length,'runs');
