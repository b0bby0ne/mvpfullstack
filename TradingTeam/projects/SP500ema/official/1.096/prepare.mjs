import fs from 'node:fs';
import crypto from 'node:crypto';
import assert from 'node:assert/strict';
import {fileURLToPath} from 'node:url';
process.chdir(fileURLToPath(new URL('../../',import.meta.url)));
const read=p=>fs.readFileSync(p,'utf8').replace(/^\uFEFF/,'').replaceAll('\r','');
const write=(p,s,enc='utf8')=>fs.writeFileSync('official/1.096/'+p,s,enc);
const preset=fs.readFileSync('tests/RC14/Tester/US500m-M1-1.095-Late.set');
assert.equal(crypto.createHash('sha256').update(preset).digest('hex').toUpperCase(),'AE6B5AEF07A67AED49498C5449E7CA7B8CDEE0D25DFFBB38EC0324EC7EC10E57');
const raw=preset.toString('utf16le');
const checks=raw.trim().split(/\r?\n/).filter(x=>!/^Inp(EnableDemo|DemoLogin|PauseEntries|TradeInTester)=/.test(x)).map(row=>{
 const [k,v]=row.split('=');
 const expected=/^(-?\d+(\.\d+)?|true|false)$/.test(v)?v:JSON.stringify(v);
 return '   if('+k+' != '+expected+') { Print("Official Late preset mismatch '+k+'"); return false; }';
});
assert.equal(checks.length,249);
write('Tester.set',raw,'utf16le');
write('Demo.set',raw.replace('InpTradeInTester=true','InpTradeInTester=false').trimEnd()+'\r\nInpDemoServer=Exness-MT5Trial7\r\n','utf16le');
const main=read('research/RC14/SP500ema.mq5').replaceAll('1.095','1.096').replace('RC14 research | Strategy Tester only','Official Demo | RC14 Late | Demo hedge or Tester')
.replace('int OnInit()', ['bool OfficialLatePreset()','{',...checks,'   return true;','}','','int OnInit()'].join('\n'))
.replace('if(!MQLInfoInteger(MQL_TESTER) || InpEnableDemo || InpRC2Rules>268435455',[
 'if(MQLInfoInteger(MQL_TESTER) ? InpEnableDemo : (InpTradeInTester || AccountInfoInteger(ACCOUNT_TRADE_MODE)!=ACCOUNT_TRADE_MODE_DEMO))',
 '      return INIT_FAILED;',
 '   if((InpEnableDemo || InpTradeInTester) && !OfficialLatePreset()) return INIT_PARAMETERS_INCORRECT;',
 '   if(InpRC2Rules>268435455'].join('\n'))
.replace('processedBar=iTime(_Symbol,PERIOD_M1,0);','PrintFormat("SP500ema OFFICIAL RC14 Late verified rules=%u max=%d magic=%I64u risk=%.2f daily=%.2f server=%s DEMO_HEDGE",InpRC14Rules,InpTesterMaxPositions,InpMagic,InpRiskPercent,InpDailyLossPercent,InpDemoServer);\n      processedBar=iTime(_Symbol,PERIOD_M1,0);');
assert(main.includes('!OfficialLatePreset()')&&main.includes('SP500ema OFFICIAL'));
write('SP500ema.mq5',main);
const exe=read('research/RC14/SP500emaExecution.mqh').replace('SP500ema-1081-deals.csv','SP500ema-1096-deals.csv')
.replace('#include "SP500emaDemo.mqh"','#include "SP500emaDemo.mqh"\n#include "SP500emaRC10Pause.mqh"')
.replace('         ObserveClosedDeal(deals[i]);','      {\n         ObserveClosedDeal(deals[i]);\n         RC10Observe(deals[i],symbol,settings.magic);\n      }');
write('SP500emaExecution.mqh',exe);
write('SP500emaDemo.mqh',read('src/SP500emaDemo.mqh').replaceAll('1.081','1.096').replaceAll('1081','1096'));
write('SP500emaSignalTests.mq5',read('tests/SP500emaSignalTests.mq5').replace('   Expect(DemoNote("SP500ema 1.081 SWF p 512")','   Expect(!DemoNote("SP500ema 1.081 p 4"),"Reject legacy demo tag");\n   Expect(DemoNote("SP500ema 1.096 SWF p 512")'));
const compile=read('build/Build-Research.ps1').replace("Copy-Item -LiteralPath (Join-Path $project 'tests/SP500emaSignalTests.mq5') -Destination $test",[
 'Copy-Item "$PSScriptRoot/SP500emaDemo.mqh" "$expert/SP500emaDemo.mqh"',
 'Copy-Item "$PSScriptRoot/SP500emaDemo.mqh" "$scripts/src/SP500emaDemo.mqh"',
 'Copy-Item "$PSScriptRoot/SP500emaSignalTests.mq5" $test'].join('\n'));
assert(compile.includes('$expert/SP500emaDemo.mqh'));
write('Compile.ps1',compile);
