import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const positions=read('Positions'),runs=read('Runs');
const repetitions=10000, seed=9417;
const stable=[], attribution=[],cuts=[],monthly=[],increment=[],drivers=[];
function write(name,rows){
 const keys=Object.keys(rows[0]);
 fs.writeFileSync(name+'.csv',[keys.join(','),...rows.map(r=>keys.map(k=>r[k]).join(','))].join('\n')+'\n');
}
const n=(x,k=4)=>+x.toFixed(k);
const net=([g,l])=>g-l;
function sums(rows){
 let gain=0,loss=0;
 for(const x of rows){
  const cents=Math.round(+x.net*100);
  if(cents>=0)gain+=cents;else loss-=cents;
 }
 return [gain,loss];
}
function stats(rows){
 const [g,l]=sums(rows);
 return {N:rows.length,net:(g-l)/100,pf:l?n(g/l):''};
}
function roll(a,len){
 const size=a.length;
 const g=[0],l=[0];
 for(let i=0;i<size+len;i++){
  g.push(g.at(-1)+a[i%size][0]);l.push(l.at(-1)+a[i%size][1]);
 }
 return a.map((_,i)=>[g[i+len]-g[i],l[i+len]-l[i]]);
}
// Circular paired block bootstrap. Use the same calendar blocks in both ledgers.
function sample(x,y,block){
 const size=x.length,tail=size%block;
 const X=roll(x,block),Y=roll(y,block),A=roll(x,tail),B=roll(y,tail);
 let state=seed;
 const next=()=>Math.floor(((state=(Math.imul(1664525,state)+1013904223)>>>0)/4294967296)*size);
 const changes=[],pfs=[],dpfs=[];
 for(let r=0;r<repetitions;r++){
  const i=next();
  let [g,l]=A[i],[rg,rl]=B[i];
  for(let j=0;j<size-tail;j+=block){
   const k=next();
   g+=X[k][0];l+=X[k][1];rg+=Y[k][0];rl+=Y[k][1];
  }
  assert(l>0&&rl>0);
  changes.push((g-l-rg+rl)/100);pfs.push(g/l);dpfs.push(g/l-rg/rl);
 }
 const percentiles=(a,key)=>{
  a.sort((x,y)=>x-y);
  return Object.fromEntries([5,50,95].map(p=>[key+'P'+p,n(a[p*repetitions/100])]));
 };
 return {block,repetitions,seed,days:size,...percentiles(changes,'deltaNet'),...percentiles(pfs,'pf'),
  ...percentiles(dpfs,'deltaPF'),atLeast26Pct:n(100*pfs.filter(x=>x>=2.6).length/repetitions,2),higherNetPct:n(100*changes.filter(x=>x>0).length/repetitions,2),
  higherPFPct:n(100*dpfs.filter(x=>x>0).length/repetitions,2),atLeast25Pct:n(100*pfs.filter(x=>x>=2.5).length/repetitions,2)};
}
for(const from of ['2026.01.01','2025.01.01']){
 const subset=positions.filter(x=>x.from===from);
 const groups=Object.groupBy(subset,x=>x.name);
 const days=[...new Set(subset.map(x=>x.time.slice(0,10)))].sort();
 const daily=rows=>{
  const byDay=Object.groupBy(rows,x=>x.time.slice(0,10));
  return days.map(d=>sums(byDay[d]??[]));
 };
 const ref=daily(groups.Trace);
 if(groups.Blend&&groups.Core){
  const a=daily(groups.Blend),b=daily(groups.Core);
  const months=Object.groupBy(days.map((date,i)=>({date,delta:net(a[i])-net(b[i])})),x=>x.date.slice(0,7));
  const deltas=Object.values(months).map(rows=>rows.reduce((s,x)=>s+x.delta,0));
  const difference=deltas.reduce((s,x)=>s+x,0);
  for(const block of [5,20])increment.push({from,deltaNet:difference/100,
   monthsBetter:deltas.filter(x=>x>0).length,monthsWorse:deltas.filter(x=>x<0).length,
   withoutBestMonth:(difference-Math.max(...deltas))/100,...sample(a,b,block)});
 }
 for(const [name,rows] of Object.entries(groups)){
  const key={name,from},base=runs.find(x=>x.name===name&&x.from===from);
  const a=daily(rows),g=stats(rows);
  assert.equal(g.net,+base.Net);assert.equal(g.pf,+base.PF);
  for(const block of [5,20])stable.push({...key,...sample(a,ref,block)});
  const ranked=a.map((d,i)=>({date:days[i],delta:net(d)-net(ref[i])})).sort((a,b)=>b.delta-a.delta);
  const total=ranked.reduce((s,x)=>s+x.delta,0);
  for(const [i,d] of ranked.entries()){
   if(i>=3&&i<ranked.length-3)continue;
   const onDate=x=>x.time.startsWith(d.date);
   const today=rows.filter(onDate),before=groups.Trace.filter(onDate);
   const grouped=new Map();
   for(const [list,sign] of [[today,1],[before,-1]])for(const x of list){
    const label=x.group+' '+x.side;
    grouped.set(label,(grouped.get(label)??0)+sign*Math.round(100*x.net));
   }
   const [label,change]=[...grouped].sort((a,b)=>Math.abs(b[1])-Math.abs(a[1]))[0]??['',0];
   assert.equal([...grouped.values()].reduce((s,x)=>s+x,0),d.delta);
   drivers.push({...key,rank:i+1,date:d.date,delta:d.delta/100,baseNet:stats(before).net,net:stats(today).net,
    largestGroup:label,groupDelta:change/100});
  }
  const omit=k=>ranked.slice(k).reduce((s,x)=>s+x.delta,0)/100;
  const months=Object.entries(Object.groupBy(ranked,x=>x.date.slice(0,7))).map(([period,part])=>{
   const delta=part.reduce((s,x)=>s+x.delta,0);
   return {...key,period,delta:delta/100,deltaExcludingMonth:(total-delta)/100};
  }).sort((a,b)=>a.period.localeCompare(b.period));
  assert.equal(months.reduce((s,x)=>s+Math.round(x.delta*100),0),total);
  monthly.push(...months);
  attribution.push({...key,deltaNet:total/100,withoutBestDay:omit(1),withoutBest3:omit(3),withoutBest5:omit(5),
    bestContribution:ranked[0].delta/100,worstContribution:ranked.at(-1).delta/100,
    improved:ranked.filter(x=>x.delta>0).length,worse:ranked.filter(x=>x.delta<0).length,
    unchanged:ranked.filter(x=>x.delta===0).length});
  const lanes={E04Buy:x=>x.group==='E04'&&x.side==='BUY',E03:x=>x.group==='E03',SweepSell:x=>x.group==='SWEEP'&&x.side==='SELL',PullSell:x=>x.group==='PB23'&&x.side==='SELL'};
  for(const [part,f] of Object.entries({
   H1:x=>+x.time.slice(5,7)<=6,H2:x=>+x.time.slice(5,7)>6,
   JanOct:x=>+x.time.slice(5,7)<=10,NovDec:x=>+x.time.slice(5,7)>10,
   NoDec:x=>+x.time.slice(5,7)<12,NoSep:x=>+x.time.slice(5,7)!==9,...lanes,
   Other:x=>!Object.values(lanes).some(f=>f(x))})){
   const me=stats(rows.filter(f)),old=stats(groups.Trace.filter(f));
   cuts.push({...key,part,...me,deltaNet:n(me.net-old.net,2),deltaPF:n(me.pf-old.pf)});
  }
 }
}
write('Resampling',stable);write('Concentration',attribution);write('Slices',cuts);
write('MonthlyDelta',monthly);
write('DailyDrivers',drivers);
if(increment.length)write('SweepImpact',increment);
console.log('Checked paired samples for',stable.length,'profile-period-block combinations');
