import fs from 'node:fs';
import assert from 'node:assert/strict';
import {fileURLToPath} from 'node:url';
process.chdir(fileURLToPath(new URL('../../',import.meta.url)));
let raw='';
for await(const chunk of fs.createReadStream(process.argv[2],{encoding:'utf16le',start:+fs.readFileSync('build/Official-1096-replay.offset','ascii').trim()})) raw+=chunk;
const key=raw.indexOf('SP500ema-1.096.ex5 from 2026.12.19 00:00 to 2026.12.24 00:00 started with inputs:');
if(key<0)console.log(raw.split('\n').filter(x=>/1.096|error|failed|METRICS/i.test(x)).slice(-8));
assert(key>=0);
const text=raw.slice(key);
const params=Object.fromEntries([...text.matchAll(/\t  (Inp\w+)=([^\r\n]*)/g)].map(m=>[m[1],m[2]]));
const ini=fs.readFileSync('build/Official-1096-replay.ini','utf16le');
assert(ini.includes('ExecutionMode=200')&&ini.includes('Model=4'));
const setting=fs.readFileSync('official/1.096/Tester.set','utf16le').trim().split(/\r?\n/);
for(const s of setting){
 const [k,v]=s.split('=');
 assert(params[k]===v || (+params[k]===+v&&v!==''),k);
}
const current=[...text.matchAll(/SP500ema PRIMARY_POSITION id=(\d+) setups=(\d+) opened_at=(\d+) side=(BUY|SELL) net=([-\d.]+)/g)].map(([,id,mask,time,side,net])=>[id,new Date(+time*1000).toISOString().slice(0,19),['PB23','PB200','E01','E02','E03','E04','E05','E06','E07','SWEEP'].filter((_,j)=>+mask&(1<<j)).join('+'),side,+net]);
const before=fs.readFileSync('tests/RC14/Day/Positions.csv','utf8').trim().split(/\r?\n/).filter(x=>x.startsWith('Late,2026.12.19,')).map(x=>{const [id,time,group,side,net]=x.split(',').slice(2);return [id,time,group,side,+net]});
const sort=(a,b)=>a[0]-b[0];
assert.equal(before.length,29);
assert.deepEqual(current.sort(sort),before.sort(sort));
const metrics=text.match(/SP500ema METRICS [^\r\n]+/)[0];
assert(metrics.includes('profit_factor=0.2432')&&metrics.includes('net_profit=-58.12000000'));
const result='US500m M1 | Model 4 | 200 ms | 2026.12.19 to 2026.12.24 exclusive\n'+setting.length+' preset fields verified. All 29 positions matched 1.095 Late by ID, entry, setup, side and net.\n'+metrics+'\n';
fs.writeFileSync('official/1.096/Replay.txt',result);
console.log(result);
