import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../tests/RC14/',import.meta.url)));
function rows(file){
 const [header,...data]=fs.readFileSync(file+'.csv','utf8').trim().split(/\r?\n/);
 const keys=header.split(',');
 return data.map(row=>Object.fromEntries(row.split(',').map((x,i)=>[keys[i],x])));
}
function write(file,data){
 const keys=Object.keys(data[0]);
 fs.writeFileSync(file+'.csv',[keys.join(','),...data.map(x=>keys.map(k=>x[k]).join(','))].join('\n')+'\n');
}
const positions=Object.groupBy(rows('Positions'),x=>x.name+'_'+x.from);
const segments=[],summaries=[];
const pf=(g,l)=>l?+(g/l).toFixed(4):'';
for(const {name,from,N,gross,abs,Net} of rows('Runs')){
 const data=positions[name+'_'+from];
 const len=from.startsWith('2026.12.')?10:7;
 const blocks=Object.groupBy(data,x=>x.time.slice(0,len));
 const gain=Math.round(100*gross),loss=Math.round(100*abs);
 let count=0,p=0,m=0;
 const stats=[];
 for(const [period,orders] of Object.entries(blocks).sort(([a],[b])=>a.localeCompare(b))){
  const cents=orders.map(x=>Math.round(100*x.net));
  const g=cents.reduce((s,x)=>s+Math.max(0,x),0),l=cents.reduce((s,x)=>s+Math.max(0,-x),0);
  p+=g;m+=l;count+=orders.length;
  const result={name,from,period,N:orders.length,net:(g-l)/100,PF:pf(g,l),
    netRemaining:(gain-loss-g+l)/100,pfRemaining:pf(gain-g,loss-l)};
  segments.push(result);stats.push(result);
 }
 assert.equal(p,gain);assert.equal(m,loss);assert.equal(count,+N);
 assert.equal((p-m)/100,+Net);
 const finite=stats.filter(x=>x.pfRemaining!=='');
 const worst=finite.toSorted((a,b)=>a.pfRemaining-b.pfRemaining)[0];
 summaries.push({name,from,unit:len===10?'day':'month',active:stats.length,
  positive:stats.filter(x=>x.net>0).length,atLeast15:stats.filter(x=>x.PF!==''&&x.PF>=1.5).length,
  undefinedPF:stats.filter(x=>x.PF==='').length,minNetRemaining:Math.min(...stats.map(x=>x.netRemaining)),
  minPFRemaining:worst?.pfRemaining??'',omittedAtMinPF:worst?.period??''});
}
write('Blocks',segments);write('Stability',summaries);
console.log('Verified',segments.length,'entry-date blocks across',summaries.length,'runs');
