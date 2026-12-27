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
assert.equal(selection.InpRC7Rules,+top.flags);
for(const r of runs){
 assert(+r.peak<=10&&+r.delay===200&&+r.flags===89824259);
 const src=read('Sources').find(x=>x.name===r.name&&x.from===r.from);
 assert.equal(src.source,r.from.startsWith('2026')?'real_tick_mode':'generated_M1');
}
const doc={getElementById:id=>elements[id]};
let checks=0;
for(const {FromServerDate:from} of read('Periods'))for(const side of ['ALL','BUY','SELL'])for(const mode of ['exclusive','contains']){
 elements.period.value=from;elements.mode.value=mode;elements.side.value=side;
 if(checks===0)vm.runInNewContext(html.match(/<script>([\s\S]*?)<\/script>/)[1],{document:doc});
 else elements.mode.onchange();
 const fmt=v=>v===''?'—':(+v).toLocaleString('vi-VN',{minimumFractionDigits:4,maximumFractionDigits:4});
 const table=k=>[...elements[k].innerHTML.matchAll(/<tr class="[^"]*">(.+?)<\/tr>/g)].map(m=>[...m[1].matchAll(/<td>(.*?)<\/td>/g)].map(x=>x[1]));
 const base=table('runs'),bySetup=table('lanes');
 assert.equal(base.length,8);assert.equal(bySetup.length,mode==='exclusive'?11:10);
 for(const [key,n,,, ,pf] of base){
  const r=runs.find(x=>x.from===from&&x.name===(key==='RC6'?'Trace':key));
  assert.equal(n,r.N);assert.equal(pf,fmt(r.PF));
 }
 for(const [group,,n,,,,,pf] of bySetup){
  const r=lanes.find(x=>x.name===selection.name&&x.from===from&&x.side===side&&x.mode===mode&&x.group===group);
  assert.equal(n,r.N);assert.equal(pf,fmt(r.PF));
 }
 for(const k of ['runs','summary','lanes'])assert.doesNotMatch(elements[k].innerHTML,/undefined|NaN|Infinity/);
 checks++;
}
console.log('Verified',checks,'report views and',runs.length,'runs');
