import assert from 'node:assert/strict';
import fs from 'node:fs';
import vm from 'node:vm';
import {read} from './compare.mjs';
const selection=JSON.parse(fs.readFileSync('Selection.json'));
const html=fs.readFileSync('Report.html','utf8');
const elements={};
for(const id of html.matchAll(/ id="(\w+)"/g))elements[id[1]]={};
const runs=read('Runs'),lanes=read('Lanes');
const top=read('Screen').filter(x=>x.goal==='YES').sort((a,b)=>b.pf26-a.pf26)[0];
assert.equal(selection.name,top.name);
assert.equal(selection.InpRC9Rules,+top.flags);
assert.equal(selection.InpRC7Rules,7);
assert.equal(selection.InpRC8Rules,3);
assert.equal(selection.highestNet.name,read('Screen').filter(x=>x.name!=='Trace').sort((a,b)=>b.net26-a.net26)[0].name);
const positions=read('Positions');
const exits=positions.filter(x=>x.expertExit==='RC8_GUARD_EXIT');
assert.equal(exits.length,0);
const sampled=read('Resampling');
assert.equal(sampled.length,32);
const extra=read('StretchImpact');
assert.equal(extra.length,4);
for(const row of extra){
 const cents=n=>Math.round(100*runs.find(r=>r.from===row.from&&r.name===n).Net);
 assert.equal(Math.round(100*row.deltaNet),cents('Stack')-cents('Pair'));
}
const slices=read('Slices');
assert.equal(read('StressSummary').length,16);
assert.equal(read('StressDetails').filter(x=>x.name===selection.name&&x.from==='2026.01.01').reduce((s,x)=>s+Math.round(x.net*100),0),
 Math.round(read('WindowSummary').find(x=>x.name===selection.name&&x.from==='2026.01.01').lowestNet*100));
for(const r of runs){
 assert(+r.peak<=10&&+r.delay===200&&+r.flags===89824259);
 assert.equal(exits.filter(x=>x.name===r.name&&x.from===r.from).length,+r.guardExits);
 assert.equal(+r.rc9,({Trace:0,Drift:1,Room:2,Stretch:4,Pair:3,Stack:7,Soft:11,Wide:19})[r.name]);
 if(['2026.01.01','2025.01.01'].includes(r.from)){
  const subset=slices.filter(x=>x.from===r.from&&x.name===r.name);
  for(const pair of [['H1','H2'],['PB23Sell','E07Buy','JointSell','Other']]){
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
assert.equal(benchmark.length,54);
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
 assert.equal(base.length,8);assert.equal(bySetup.length,mode==='exclusive'?11:10);
 for(const [key,n,,, ,pf] of base){
  const r=runs.find(x=>x.from===from&&x.name===(key==='RC8'?'Trace':key));
  assert.equal(n,r.N);assert.equal(pf,fmt(r.PF));
 }
 for(const [group,,n,,,,,pf] of bySetup){
  const r=lanes.find(x=>x.name===name&&x.from===from&&x.side===side&&x.mode===mode&&x.group===group);
  assert.equal(n,r.N);assert.equal(pf,fmt(r.PF));
 }
 for(const k of ['runs','summary','lanes','changes','bench','weak'])assert.doesNotMatch(elements[k].innerHTML,/undefined|NaN|Infinity/);
 const annual=['2025.01.01','2026.01.01'].includes(from);
 assert.equal(elements.stress.hidden,!annual);
 assert.equal(table('weak').length,annual?6:0);
 const compared=table('bench');
 assert.equal(compared.length,3);
 for(const [label,n,,pf,,,,pfEx] of compared){
  const key=label==='RC8 Duo'?'Trace':label==='RC8 Broad'?'Broad':label;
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
assert.equal(checks,252);
console.log('Verified',checks,'report views and',runs.length,'runs with unchanged exit settings');
