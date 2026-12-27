import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const before=read('../RC11/DailyDrivers').filter(x=>x.name==='Entry'&&+x.rank<=3);
const drivers=read('DailyDrivers').filter(x=>+x.rank<=3);
const base=read('../RC10/Positions').filter(x=>x.name==='Pause');
const positions=read('Positions'),runs=read('Runs'),out=[],cost=[];
const cents=x=>Math.round(x.net*100);
const date=x=>x.time.slice(0,10);
function metrics(a,fee=0){
 let profit=0,loss=0;
 for(const x of a){
  const v=cents(x)-fee;
  if(v>=0)profit+=v;else loss-=v;
 }
 return {N:a.length,net:(profit-loss)/100,PF:loss?+(profit/loss).toFixed(5):'',atTarget:loss>0&&2*profit>=5*loss?'YES':'NO'};
}
function save(k,rows){
 const keys=Object.keys(rows[0]);
 fs.writeFileSync(k+'.csv',[keys.join(','),...rows.map(r=>keys.map(k=>r[k]).join(','))].join('\n')+'\n');
}
for(const from of ['2025.01.01','2026.01.01']){
 const groups=Object.groupBy(positions.filter(x=>x.from===from),x=>x.name);
 const pause=base.filter(x=>x.from===from);
 const frozen=before.filter(x=>x.from===from).map(x=>x.date);
 assert.equal(frozen.length,3);
 for(const [name,chosen] of Object.entries(groups)){
  const row=runs.find(r=>r.name===name&&r.from===from);
  assert.equal(metrics(chosen).net,+row.Net);
  const recent=name==='Trace'?[]:drivers.filter(x=>x.from===from&&x.name===name).map(x=>x.date);
  if(name!=='Trace')assert.equal(recent.length,3);
  for(const [mode,list] of Object.entries({All:[],Previous:frozen,Current:recent,Union:[...new Set([...recent,...frozen])]})){
   const omit=orders=>metrics(orders.filter(x=>!list.includes(date(x))));
   const ref=omit(groups.Trace),old=omit(pause),s=omit(chosen);
   out.push({name,from,mode,daysOmitted:list.length,dates:list.join('|'),...s,entryNet:ref.net,entryPF:ref.PF,
    deltaVsEntry:+(s.net-ref.net).toFixed(2),pauseNet:old.net,pausePF:old.PF,deltaVsPause:+(s.net-old.net).toFixed(2)});
  }
  for(const fee of [0,1,2,5,10])cost.push({name,from,extraUSD:fee/100,...metrics(chosen,fee)});
 }
}
save('ExcludedDays',out);
save('FeeSensitivity',cost);
console.log('Checked',out.length,'paired day exclusions and',cost.length,'fixed fee scenarios');
