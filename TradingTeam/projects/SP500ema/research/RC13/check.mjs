import assert from 'node:assert/strict';
import fs from 'node:fs';
import vm from 'node:vm';
import {read} from './compare.mjs';
const selection=JSON.parse(fs.readFileSync('Selection.json'));
const html=fs.readFileSync('Report.html','utf8');
const elements={};
for(const id of html.matchAll(/ id="(\w+)"/g))elements[id[1]]={};
const runs=read('Runs'),lanes=read('Lanes');
const ordered=read('Screen').filter(x=>x.name!=='Trace').sort((a,b)=>b.pf26-a.pf26);
const top=ordered.find(x=>x.goal==='YES')??ordered.find(x=>x.screen==='PASS')??ordered[0];
assert.equal(top.goal==='YES',selection.qualified);
assert.equal(selection.name,top.name);
assert.equal(selection.InpRC13Rules,+top.flags);
assert.equal(selection.InpRC7Rules,7);
assert.equal(selection.InpRC8Rules,3);
assert.equal(selection.InpRC9Rules,7);
assert.equal(selection.InpRC10Rules,33);
assert.equal(selection.InpRC11Rules,3);
assert.equal(selection.InpRC12Rules,15);
assert.equal(selection.highestNet.name,read('Screen').filter(x=>x.name!=='Trace').sort((a,b)=>b.net26-a.net26)[0].name);
const positions=read('Positions');
const exits=positions.filter(x=>x.expertExit==='RC8_GUARD_EXIT');
assert.equal(exits.length,0);
const sampled=read('Resampling');
const fees=read('FeeSensitivity'),cuts=read('ExcludedDays');
assert.equal(fees.length,90);assert.equal(cuts.length,72);
for(const row of fees){
 const run=runs.find(x=>x.name===row.name&&x.from===row.from);
 assert.equal(Math.round(row.net*100),Math.round(run.Net*100)-run.N*Math.round(100*row.extraUSD));
}
const drivers=read('DailyDrivers');
assert.equal(drivers.length,108);
for(const r of read('Concentration')){
 const topDays=drivers.filter(x=>x.name===r.name&&x.from===r.from&&+x.rank<=3);
 assert.equal(topDays.length,3);
 if(r.name!=='Trace')assert.equal(+cuts.find(x=>x.from===r.from&&x.name===r.name&&x.mode==='Current').deltaVsSoft,+r.withoutBest3);
 assert.equal(topDays.reduce((s,x)=>s+Math.round(100*x.delta),0),Math.round(100*(r.deltaNet-r.withoutBest3)));
}
assert.equal(sampled.length,36);
const extra=read('SweepImpact');
assert.equal(extra.length,4);
for(const row of extra){
 const cents=n=>Math.round(100*runs.find(r=>r.from===row.from&&r.name===n).Net);
 assert.equal(Math.round(100*row.deltaNet),cents('Blend')-cents('Core'));
}
const slices=read('Slices');
const fixed=read('FixedStress');
assert.equal(read('SoftWindows').length,18);
for(const row of read('SoftWindows')){
 const part=positions.filter(x=>x.name==='Trace'&&x.from===row.from&&x.time.slice(0,10)>=row.start&&x.time.slice(0,10)<=row.end);
 assert.equal(Math.round(100*row.baseNet),part.reduce((s,x)=>s+Math.round(100*x.net),0));
}
assert.equal(fixed.length,54);
assert.equal(read('EntryChanges').length,90);
for(const x of read('Screen')){
 const t=fixed.filter(r=>r.name===x.name);
 assert.equal(t.reduce((v,r)=>v+Math.round(100*r.net),0),Math.round(100*x.stressNet));
}
assert.equal(read('StressSummary').length,18);
assert.equal(read('StressDetails').filter(x=>x.name===selection.name&&x.from==='2026.01.01').reduce((s,x)=>s+Math.round(x.net*100),0),
 Math.round(read('WindowSummary').find(x=>x.name===selection.name&&x.from==='2026.01.01').lowestNet*100));
for(const r of runs){
 assert.equal(+r.snaps,positions.filter(x=>x.name===r.name&&x.from===r.from&&x.expertExit==='RC13_SNAP_EXIT').length);
 assert.equal(+r.brakeExits,positions.filter(x=>x.name===r.name&&x.from===r.from&&x.expertExit==='RC12_BRAKE_EXIT').length);
 assert(+r.peak<=10&&+r.delay===200&&+r.flags===89824259);
 assert.equal(exits.filter(x=>x.name===r.name&&x.from===r.from).length,+r.guardExits);
 assert.equal(+r.rc13,({Trace:0,Snap:1,Band:2,Pull:8,Sweep:4,Core:11,Blend:15,Ease:31,Firm:47})[r.name]);
 if(['2026.01.01','2025.01.01'].includes(r.from)){
  const subset=slices.filter(x=>x.from===r.from&&x.name===r.name);
  for(const pair of [['H1','H2'],['JanOct','NovDec'],['E04Buy','E03','SweepSell','PullSell','Other']]){
   const a=subset.filter(s=>pair.includes(s.part));
   assert.deepEqual(a.map(s=>s.part).sort(),[...pair].sort());
   assert.equal(a.reduce((n,s)=>n+Number(s.N),0),+r.N);
   assert.equal(a.reduce((n,s)=>n+Math.round(s.net*100),0),Math.round(r.Net*100));
  }
  for(const row of sampled.filter(x=>x.from===r.from&&x.name===r.name)){
   assert.equal(+row.repetitions,10000);
   assert(+row.pfP5<=+row.pfP50&&+row.pfP50<=+row.pfP95);
   if(r.name==='Trace')assert(+row.deltaPFP5===0&&+row.deltaPFP95===0&&+row.deltaNetP5===0&&+row.deltaNetP95===0);
  }
 }
 const src=read('Sources').find(x=>x.name===r.name&&x.from===r.from);
 assert.equal(src.source,r.from.startsWith('2026')?'real_tick_mode':'generated_M1');
}
const doc={getElementById:id=>elements[id]};
let checks=0;
const blocks=read('Blocks');
const benchmark=read('Benchmark');
assert.equal(benchmark.length,60);
for(const x of read('Screen')){
 const b=benchmark.find(b=>b.from==='2026.01.01'&&b.name===x.name);
 const month=read('MonthlyDelta').find(m=>m.from===b.from&&m.name===x.name&&m.period==='2026-09');
 assert.equal(+b.netNoSep,+x.netNoSep);
 assert.equal(+b.pfNoSep,+x.pfNoSep);
 assert.equal(+x.deltaNoSep,+month.deltaExcludingMonth);
}
for(const {name} of read('Screen').filter(x=>x.name!=='Trace'))
for(const {FromServerDate:from} of read('Periods'))for(const side of ['ALL','BUY','SELL'])for(const mode of ['exclusive','contains']){
 elements.profile.value=name;
 elements.period.value=from;elements.mode.value=mode;elements.side.value=side;
 if(checks===0)vm.runInNewContext(html.match(/<script>([\s\S]*?)<\/script>/)[1],{document:doc});
 else elements.mode.onchange();
 const fmt=v=>v===''?'—':(+v).toLocaleString('vi-VN',{minimumFractionDigits:4,maximumFractionDigits:4});
 const table=k=>[...elements[k].innerHTML.matchAll(/<tr class="[^"]*">(.+?)<\/tr>/g)].map(m=>[...m[1].matchAll(/<td>(.*?)<\/td>/g)].map(x=>x[1]));
 const base=table('runs'),bySetup=table('lanes');
 assert.equal(base.length,9);assert.equal(bySetup.length,mode==='exclusive'?11:10);
 for(const [key,n,,, ,pf] of base){
  const r=runs.find(x=>x.from===from&&x.name===(key==='RC12'?'Trace':key));
  assert.equal(n,r.N);assert.equal(pf,fmt(r.PF));
 }
 for(const [group,,n,,,,,pf] of bySetup){
  const r=lanes.find(x=>x.name===name&&x.from===from&&x.side===side&&x.mode===mode&&x.group===group);
  assert.equal(n,r.N);assert.equal(pf,fmt(r.PF));
 }
 for(const k of ['runs','summary','lanes','changes','bench','weak'])assert.doesNotMatch(elements[k].innerHTML,/undefined|NaN|Infinity/);
 const annual=['2025.01.01','2026.01.01'].includes(from);
 assert.equal(elements.stress.hidden,!annual);
 assert.equal(elements.extra.hidden,!annual);
 assert.equal(table('fees').length,annual?5:0);
 assert.equal(table('days').length,annual?4:0);
 if(annual)assert.equal(table('fees')[1][2],(+fees.find(x=>x.name===name&&x.from===from&&+x.extraUSD===0.01).PF).toLocaleString('vi-VN',{minimumFractionDigits:5,maximumFractionDigits:5}));
 assert.equal(table('weak').length,annual?6:0);
 const compared=table('bench');
 assert.equal(compared.length,3);
 for(const [label,n,,pf,,,,pfEx] of compared){
  const key=label==='RC12 Soft'?'Trace':label==='RC12 Full'?'Full':label;
  const x=benchmark.find(b=>b.from===from&&b.name===key);
  assert.equal(n,x.N);assert.equal(pf,fmt(x.PF));
  if(from==='2026.01.01')assert.equal(pfEx,fmt(x.pfNoSep));
 }
 const parts=table('changes');
 assert.equal(parts.length,new Set(blocks.filter(x=>[name,'Trace'].includes(x.name)&&x.from===from).map(x=>x.period)).size);
 for(const [period,,,,,pf] of parts)assert.equal(pf,fmt(blocks.find(x=>x.from===from&&x.name===name&&x.period===period)?.PF??''));
 assert(elements.title.textContent.endsWith(name));
 checks++;
}
assert.equal(checks,288);
console.log('Verified',checks,'report views and',runs.length,'runs with strategy-specific stops');
