import fs from 'node:fs';
import vm from 'node:vm';
import assert from 'node:assert/strict';
import {fileURLToPath} from 'node:url';
process.chdir(fileURLToPath(new URL('../../tests/RC5/',import.meta.url)));
const [script]=fs.readFileSync('Report.html','utf8').match(/<script>[\s\S]+?<\/script>/);
const elements={period:{value:'2026.12.08'},group:{value:'ALL'},side:{value:'ALL'},mode:{value:'exclusive'},results:{},heat:{}};
elements.overview={};
elements.windowPeriod={value:'2026.01.01'};elements.windows={};
const sandbox={document:{getElementById:k=>elements[k],querySelectorAll:()=>[]}};
vm.runInNewContext(script.slice(8,-9),sandbox);
const sets=['ALL','PB23','PB200','E01','E02','E03','E04','E05','E06','E07','SWEEP','COMBINED'];
const rows=fs.readFileSync('Screen.csv','utf8').trim().split('\n').length-1;
assert.equal(rows*5,fs.readFileSync('Runs.csv','utf8').trim().split('\n').length-1);
assert.equal(elements.overview.innerHTML.split('</tr>').length-1,rows);
assert(!/NaN|undefined|Infinity/.test(elements.overview.innerHTML));
let n=0;
for(const period of ['2024.01.01','2024.07.01','2025.01.01','2026.01.01','2026.12.08']){
 for(const group of sets) for(const mode of ['exclusive','contains']) for(const side of ['BUY','SELL','ALL']){
   for(const [id,value] of Object.entries({period,group,mode,side}))elements[id].value=value;
   sandbox.render();
   const s=elements.results.innerHTML;
   assert.equal(s.split('</tr>').length-1,rows);
   assert(!/NaN|undefined|Infinity/.test(s));
   n++;
 }
}
assert.equal(elements.heat.innerHTML.split('</td>').length-1,rows*10);
for(const value of ['2025.01.01','2026.01.01']){
 elements.windowPeriod.value=value;
 sandbox.render();
 assert.equal(elements.windows.innerHTML.split('</tr>').length-1,rows);
 assert(!/NaN|undefined|Infinity/.test(elements.windows.innerHTML));
}
console.log('Verified',n,'filter combinations and',rows*10,'quarterly cells');
