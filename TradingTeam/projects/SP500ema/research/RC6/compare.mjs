import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../tests/',import.meta.url)));
function read(name){
 const [header,...rows]=fs.readFileSync(name+'.csv','utf8').trim().replaceAll('"','').split(/\r?\n/);
 const keys=header.split(',');
 return rows.map(row=>Object.fromEntries(row.split(',').map((x,i)=>[keys[i],x])));
}
function output(name,data){
 if(!data.length)return;
 const columns=Object.keys(data[0]);
 fs.writeFileSync('RC6/'+name+'.csv',[columns.join(','),...data.map(row=>columns.map(col=>row[col]).join(','))].join('\n')+'\n');
}
const runs=read('RC6/Runs'),quarts=read('RC6/Quarters'),lanes=read('RC6/Lanes'),paths=read('RC6/Paths');
const baseline=read('Demo_RC1_Replay');
const exact=read('RC6/ExactSignals');
const rc5=read('RC5/Runs').filter(x=>x.name==='JointWide');
const baseIds=['2024.07.01','2025.01.01','2026.01.01'];
const stats=[],detail=[],decisions=[],caseLabels=new Set(runs.map(x=>x.name));
const sum=(rows,k)=>+rows.reduce((n,row)=>n+Number(row[k]),0).toFixed(2);
const r=(x,n=2)=>+x.toFixed(n);
for(const x of runs){
 const current=lanes.filter(l=>l.name===x.name && l.from===x.from && l.mode==='exclusive' && l.side==='ALL');
 assert.equal(sum(current,'N'),+x.N);assert.equal(sum(current,'Net'),+x.Net);
 if(x.name==='Trace'){
  const ref=rc5.find(row=>row.from===x.from);
  for(const k of ['Net','N','PF','DD'])assert.equal(+x[k],+ref[k],k);
  const a=paths.filter(row=>row.from===x.from);
  assert.equal(a.length,+x.N);
  assert.equal(sum(a,'net'),+x.Net);
  for(const setup of ['PB23','PB23+PB200','PB23+E04','SWEEP','E01+E04']){
   for(const result of ['wins','losses']){
    const side=setup.includes('+')?'BUY':'SELL';
    const b=a.filter(row=>row.group===setup && row.side===side && (result==='wins'?+row.net>0:+row.net<0));
    const touched=b.filter(row=>+row.mfeATR>=0.5);
    const sub={from:x.from,setup,side,result,N:b.length,Net:sum(b,'net'),reachedHalfATR:touched.length,netReached:sum(touched,'net'),SL:b.filter(row=>row.reason==='DEAL_REASON_SL').length};
    for(const m of [1,2,3,5]){
     const alive=b.filter(row=>row['elapsed'+m]);
     sub['sampled'+m]=alive.length;
     sub['adverse'+m]=alive.filter(row=>+row['move'+m]<0).length;
    }
    detail.push(sub);
   }
  }
 }
}
for(const name of caseLabels){
 if(!baseline.every(b=>runs.some(x=>x.name==='Trace' && x.from===b.FromServerDate)))continue;
 const get=from=>runs.find(x=>x.name===name&&x.from===from);
 if(!baseline.every(b=>get(b.FromServerDate)))continue;
 const old=get(baseIds[0]),year=get(baseIds[1]),main=get(baseIds[2]),dec=get('2026.12.08');
 const ddFailures=baseIds.filter(from=>+get(from).DD>+baseline.find(row=>row.FromServerDate===from).EquityDrawdownPct);
 const qq=quarts.filter(x=>x.name===name&&baseIds.includes(x.from));
 const better=qq.filter(x=>+x.Net>+quarts.find(y=>y.name==='Trace'&&x.from===y.from&&x.q===y.q).Net);
 const failures=[];
 if(+main.PF<1.50||+main.Net<=0)failures.push('main');
 if(+year.PF<1.1222||+year.Net<=0)failures.push('2025');
 if(+old.Net<=0)failures.push('H224');
 for(const d of ddFailures)failures.push('dd'+d.slice(0,4));
 const positive=qq.filter(x=>+x.Net>0);
 const row={name,h124:get('2024.01.01').Net,h224:old.Net,pf24:old.PF,dd24:old.DD,net25:year.Net,pf25:year.PF,dd25:year.DD,net26:main.Net,pf26:main.PF,dd26:main.DD,n26:main.N,netDec:dec.Net,pfDec:dec.PF,nDec:dec.N,winningQuarters:positive.length,betterQuarters:better.length,compared:qq.length,screen:failures.join('|')||'PASS'};
 row.flags=main.flags;
 const weak=lanes.filter(x=>x.from===dec.from && x.mode==='exclusive' && x.name===name && x.side==='ALL' && ['E01','E02','COMBINED'].includes(x.group));
 assert.equal(weak.length,3);
 row.weak=weak.filter(x=>+x.N===0||+x.Net<=0).map(x=>x.group).join('|');
 const tracked=lanes.filter(x=>x.from===main.from&&x.name===name&&x.mode==='contains'&&x.side==='ALL');
 assert.equal(tracked.length,10);
 row.pfPB23=tracked.find(x=>x.group==='PB23').PF;
 row.sweepNet=tracked.find(x=>x.group==='SWEEP').Net;
 row.under15=tracked.filter(x=>x.PF!==''&&+x.PF<1.5).map(x=>x.group).join('|');
 row.noPF=tracked.filter(x=>x.PF==='').map(x=>x.group).join('|');
 const pair=from=>exact.find(x=>x.from===from&&x.name===name&&x.group==='PB23+PB200'&&x.side==='BUY');
 row.pairN=pair(main.from).N;
 row.pairNet=pair(main.from).net;
 row.pairPF=pair(main.from).PF;
 row.pairPF25=pair(year.from).PF;
 row.rc5=(+main.PF>1.8 && +dec.PF>=1.5 && +dec.Net>0 && !row.weak && row.screen==='PASS' && +row.pfPB23>=1.5 && +row.sweepNet>577.24)?'YES':'NO';
 row.goal=(row.rc5==='YES' && +main.PF>=1.9 && +main.Net>1660.55 && +year.PF>1.1461 && +row.pairPF>=1.5 && +row.pairNet>0 && !row.under15)?'YES':'NO';
 decisions.push(row);
 for(const from of [...baseIds,'2026.12.08']){
  const a=get(from),b=runs.find(x=>x.name==='Trace'&&x.from===from);
  stats.push({name,from,deltaNet:r(+a.Net-b.Net),deltaPF:r(+a.PF-b.PF,4),deltaDD:r(+a.DD-b.DD,4),deltaN:+a.N-b.N,deltaNetWithoutBest:r(+a.netWithoutBest-b.netWithoutBest)});
 }
}
output('Screen',decisions);
output('Deltas',stats);
output('Excursions',detail);
console.log('Complete profiles',decisions.length,'with 5 periods. Screening passes:',decisions.filter(x=>x.screen==='PASS').map(x=>x.name));
