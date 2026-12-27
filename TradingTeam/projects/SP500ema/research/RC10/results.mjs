import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const cases=read('Screen').sort((a,b)=>b.pf26-a.pf26);
const qualified=cases.find(x=>x.goal==='YES');
const best=qualified??cases.find(x=>x.name!=='Trace');
const highestNet=cases.filter(x=>x.name!=='Trace').toSorted((a,b)=>b.net26-a.net26)[0];
const runs=read('Runs'),periods=read('Periods');
assert.equal(cases.length,9);assert.equal(runs.length,54);
assert(best);
const {name,flags}=best,from='2026.01.01';
const current=(file,key=name)=>read(file).find(x=>x.name===key&&x.from===from);
const base=current('Runs','Trace'),sel=current('Runs'),match=current('Matching');
const money=v=>(+v).toFixed(2),pf=v=>v===''?'—':(+v).toFixed(4);
const t=(h,a)=>[h,h.map(()=> '---'),...a].map(r=>'| '+r.join(' | ')+' |').join('\n');
const lanes=read('Lanes').filter(x=>x.from===from&&x.side==='ALL');
const profile=mode=>t(['Setup','Lệnh','Net RC9','Net RC10','PF RC9','PF RC10'],lanes.filter(x=>x.name===name&&x.mode===mode).map(x=>{
 const b=lanes.find(y=>y.name==='Trace'&&y.mode===mode&&y.group===x.group);
 return [x.group,x.N,money(b.Net),money(x.Net),pf(b.PF),pf(x.PF)];
}));
const segments=read('Segments'),w=current('WindowSummary'),wb=current('WindowSummary','Trace');
const diff=k=>segments.filter(x=>x.period===k&&[name,'Trace'].includes(x.name)).reduce((s,x)=>s+(x.name===name?1:-1)*x.net,0);
const stability=current('Stability');
const stress=current('StressSummary');
const stressed=read('StressDetails').filter(x=>x.name===name&&x.from===from);
const preset='Tester/US500m-M1-'+sel.version+'-'+name+'.set';
const selection={name,version:sel.version,InpRC10Rules:+flags,InpRC9Rules:7,InpRC8Rules:3,InpRC7Rules:7,InpRC2Rules:+sel.flags,preset,delayMs:+sel.delay,maxPositions:10,
 highestNet:{name:highestNet.name,preset:'Tester/US500m-M1-'+current('Runs',highestNet.name).version+'-'+highestNet.name+'.set',net:+highestNet.net26,pf:+highestNet.pf26,goal:highestNet.goal},
 selectedBy:qualified?'Highest 2026 continuous PF among profiles meeting Screen.csv goal':'Diagnostic only. Highest 2026 continuous PF. Keep RC9 Stack as reference.',
 qualified:!!qualified,failures:best.screen,eligible:cases.filter(x=>x.goal==='YES').map(x=>x.name),
 observedThrough:'2026-12-17',unseenValidation:false,environment:'Strategy Tester only',continuous:sel};
fs.writeFileSync('Selection.json',JSON.stringify(selection,null,2)+'\n');
const ref=cases.find(x=>x.name==='Trace');
fs.writeFileSync('Results.md',`# SP500ema 1.090 / 1.091 · RC10 ${name}

[So sánh tương tác](Report.html) · [Preset ${name}](${preset}) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được ${sel.peak}. Chỉ chạy Strategy Tester.

**${name}** ${qualified?'đứng đầu về PF trong nhóm đạt tiêu chí.':'có PF liên tục cao nhất trong vòng RC10. Chưa có cấu hình vượt đủ điều kiện. Giữ RC9 Stack làm chuẩn và dùng kết quả dưới đây để phân tích.'} ${highestNet.name===name?'Cấu hình này cũng có net cao nhất trong tám cấu hình mới.':'['+highestNet.name+']('+selection.highestNet.preset+') có net cao nhất với '+money(highestNet.net26)+' USD.'} Xem [kế hoạch kiểm chứng](Forward.md) để đối chiếu với RC9 trên dữ liệu mới.

## Kết quả liên tục

${t(['Chỉ tiêu','RC9 Stack','RC10 '+name],[
 ['Net USD',money(base.Net),money(sel.Net)],['PF',pf(base.PF),pf(sel.PF)],['Số lệnh',base.N,sel.N],['Lệnh/ngày trên '+sel.days+' ngày hợp lệ',money(base.perDay),money(sel.perDay)],
 ['Tỷ lệ thắng %',money(base.WinPct),money(sel.WinPct)],['Drawdown equity %',base.DD,sel.DD],['Tổng lãi USD',money(base.gross),money(sel.gross)],['Tổng lỗ USD',money(base.abs),money(sel.abs)],
 ['Số lệnh lỗ từ 10 USD',ref.bigN,best.bigN],['Tổng lỗ nhóm này USD',ref.bigLoss,best.bigLoss],['Lệnh tệ nhất USD',base.worst,sel.worst]])}

Net tăng ${match.netChange} USD. Khi đối chiếu điểm vào, ${match.removed} lệnh của RC9 có net ${match.removedNet} USD không còn xuất hiện. Có ${match.newEntries} lệnh mới với net ${match.newNet} USD. Tổng chênh lệch trên ${match.retained} lệnh ghép được là ${match.retainedDelta} USD. [Chi tiết ghép lệnh](Matching.csv).

## Đối chiếu RC9 Stack và Pair

${t(['Cấu hình','Lệnh','Net USD','PF','DD %','Net bỏ tháng 9','PF bỏ tháng 9','Δ net so với Pair'], read('Benchmark').filter(x=>x.from===from).sort((a,b)=>b.PF-a.PF).map(x=>[x.name==='Trace'?'RC9 Stack':x.name==='Pair'?'RC9 Pair':x.name,x.N,money(x.Net),pf(x.PF),x.DD,money(x.netNoSep),pf(x.pfNoSep),money(x.deltaNetVsPair)]))}

Đã chạy lại Stack và so khớp từng lệnh với RC9. Pair dùng sổ lệnh và chỉ số đã lưu từ vòng RC9. Các cột bỏ tháng 9 loại lệnh theo ngày mở, giữ nguyên các lệnh khác. [Chi tiết sáu kỳ](Benchmark.csv).

## Hai nhóm được thử nghiệm

${t(['Cấu hình','Nhóm','Lệnh','Net USD','PF','Số lỗ ≥ 10 USD','Tổng lỗ nhóm này USD'],read('TailLoss').filter(x=>[name,'Trace'].includes(x.name)&&x.from===from&&['E07 BUY','E04 SELL'].includes(x.group+' '+x.side)).map(x=>[x.name==='Trace'?'RC9 Stack':x.name,x.group+' '+x.side,x.N,money(x.net),pf(x.pf),x.largeN,money(x.largeLoss)]))}

${t(['Kỳ hoặc nhóm','Lệnh','Net USD','PF','Δ net với RC9','Δ PF'],read('Slices').filter(x=>x.name===name&&x.from===from).map(x=>[x.part,x.N,money(x.net),pf(x.pf),money(x.deltaNet),pf(x.deltaPF)]))}

H1 và H2 chia theo nửa năm. NoDec loại tháng 12, NoSep loại tháng 9. E04Sell và E07Buy chỉ gồm tín hiệu thuần. Other gồm mọi lệnh ngoài hai nhóm này.

## Sàng lọc

${t(['Cấu hình','Lệnh 2026','Net 2026','PF 2026','DD %','PF 2025','PF 08–15/12','PF 16–17/12','Đạt bộ tiêu chí'],cases.map(x=>[x.name==='Trace'?'RC9':x.name,x.N,money(x.net26),pf(x.pf26),x.dd26,pf(x.pf25),pf(x.pf08),pf(x.pf16),x.goal==='YES'?'Đạt':'—']))}

Mục tiêu của vòng là PF liên tục từ 2,30, tăng net và giảm lỗ trong kỳ yếu của RC9. [Screen.csv](Screen.csv) ghi các điều kiện chưa đạt. Hai cột PF tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

${t(['Kỳ chạy','Lệnh','Net RC9','Net RC10','PF RC9','PF RC10','DD RC10 %'],periods.map(p=>{
 const find=n=>runs.find(x=>x.name===n&&x.from===p.FromServerDate);
 const b=find('Trace'),r=find(name);
 return [p.Label,r.N,money(b.Net),money(r.Net),pf(b.PF),pf(r.PF),r.DD];
}))}

## Thử bổ sung thời gian chờ E07

Pause dùng bộ lọc Gate và dừng nhận E07 BUY mới 30 phút sau khi đóng hết một E07 BUY lỗ ròng. Giả thuyết này được bổ sung sau khi quan sát một trường hợp trong năm 2025 và một trường hợp trong năm 2026. Mẫu quá nhỏ để xác nhận độ ổn định.

${t(['Kỳ','Tín hiệu bị chặn','Số giây từ lệnh lỗ','Net Gate','Net Pause','Δ net','PF Gate','PF Pause'],periods.map(p=>{
 const a=runs.find(x=>x.name==='Gate'&&x.from===p.FromServerDate),b=runs.find(x=>x.name==='Pause'&&x.from===p.FromServerDate);
 return [p.Label,b.pauses,b.cooldownSeconds.replaceAll('|',', ')||'—',money(a.Net),money(b.Net),money(b.Net-a.Net),pf(a.PF),pf(b.PF)];
}))}

## Độ ổn định

### Tác động khi tăng dừng lỗ E07 từ 1,50 lên 1,75 ATR trên Gate

${t(['Năm','Δ net Blend − Gate','Tháng tốt hơn','Tháng kém hơn','Δ net bỏ tháng tốt nhất','Δ net P5','Δ net P95'],read('StopImpact').filter(x=>x.block==='20').map(x=>[x.from.slice(0,4),money(x.deltaNet),x.monthsBetter,x.monthsWorse,money(x.withoutBestMonth),money(x.deltaNetP5),money(x.deltaNetP95)]))}

So sánh hai cấu hình chạy riêng. P5 và P95 tính từ 10.000 mẫu ghép cặp theo khối 20 ngày có lệnh. Khoảng chứa 0 cho thấy dấu của chênh lệch có thể thay đổi theo mẫu. [Xem cả khối 5 ngày](StopImpact.csv).

### Tách giai đoạn

${t(['Theo ngày mở lệnh liên tục','Lệnh RC10','Net RC9','Net RC10','PF RC9','PF RC10'],segments.filter(x=>x.name===name).map(x=>{
 const b=segments.find(y=>y.name==='Trace'&&y.period===x.period);
 return [x.period,x.N,money(b.net),money(x.net),pf(b.pf),pf(x.pf)];
}))}

- Chênh lệch net so với RC9 trong hai ngày 16–17/12 là ${money(diff('Dec16_17'))} USD. Đến hết 15/12, chênh lệch là ${money(diff('ToDec15'))} USD, riêng tháng 1–11 là ${money(diff('JanNov'))} USD.
- RC10 có ${stability.positive}/${stability.active} tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất ${stability.minPFRemaining} khi bỏ ${stability.omittedAtMinPF}. [Xem từng tháng](Blocks.csv).
- Trong ${w.total} cửa sổ 20 ngày có lệnh, RC10 có ${w.positive} cửa sổ lãi so với ${wb.positive} của RC9. Net cao hơn trong ${w.better} cửa sổ và thấp hơn trong ${w.worse}. Kỳ tệ nhất đạt ${w.lowestNet} USD so với ${wb.lowestNet} USD. Các cửa sổ chồng lấn nhau.
- Soft nới ngưỡng lọc của Gate và đạt PF liên tục ${pf(cases.find(x=>x.name==='Soft').pf26)}. Wide kết hợp Gate với SL 2 ATR và đạt PF ${pf(cases.find(x=>x.name==='Wide').pf26)}. Cả hai được đánh giá cùng kỳ phát triển. Chưa có forward độc lập.

## Kiểm tra cố định từ 09/02 đến 05/03/2026

${t(['Cấu hình','Net kỳ cố định','PF kỳ cố định','E07 BUY','E04 SELL','Phần còn lại','Net 20 ngày thấp nhất','Bắt đầu','Kết thúc'],cases.map(x=>{
 const rows=read('FixedStress').filter(y=>y.name===x.name);
 return [x.name==='Trace'?'RC9 Stack':x.name,money(x.stressNet),pf(x.stressPF),...['E07 BUY','E04 SELL','Other'].map(g=>money(rows.find(r=>r.grp===g).net)),money(x.worstNet),x.worstStart,x.worstEnd];
}))}

Giai đoạn cố định là cửa sổ yếu nhất đã thấy ở RC9. Cửa sổ yếu nhất của cấu hình khác có thể rơi vào thời gian khác. [Phân bổ lỗ](FixedStress.csv) · [Đối chiếu điểm vào theo setup](EntryChanges.csv)

## Cửa sổ 20 ngày có lệnh tệ nhất

Trong giai đoạn ${stress.start} đến ${stress.end}, ${name} có ${stress.N} lệnh, PF ${pf(stress.pf)}, net ${money(stress.net)} USD. Stack trên đúng các ngày đó đạt ${money(stress.baseNet)} USD. Nhóm lỗ nhiều nhất là ${stress.worstGroup}. Nhóm giảm net nhiều nhất so với Stack là ${stress.worstDeltaGroup}, chênh lệch ${money(stress.worstDelta)} USD.

${t(['Tín hiệu','Lệnh RC9','Lệnh RC10','Net RC9','Net RC10','Δ net'],stressed.slice(0,6).map(x=>[x.label,x.baseN,x.N,money(x.baseNet),money(x.net),money(x.deltaNet)]))}

Bảng hiển thị sáu nhóm có net thấp nhất. Các nhóm tín hiệu trùng được tách riêng theo chiều. Xem [toàn bộ cửa sổ yếu](StressSummary.csv) và [phân tích từng nhóm](StressDetails.csv).

## Độ nhạy với các ngày giao dịch

${t(['Cấu hình','Tháng đóng góp tốt nhất','Δ net tháng này','Δ net bỏ tháng này','Số tháng tốt hơn','Số tháng kém hơn'],cases.filter(x=>x.name!=='Trace').map(x=>{
 const months=read('MonthlyDelta').filter(m=>m.from===from&&m.name===x.name).sort((a,b)=>b.delta-a.delta);
 const peak=months[0];
 return [x.name,peak.period,money(peak.delta),money(peak.deltaExcludingMonth),months.filter(m=>+m.delta>0).length,months.filter(m=>+m.delta<0).length];
}))}

Đo mức tăng net so với RC9 theo tháng mở lệnh. Cột bỏ tháng cho biết chênh lệch còn lại nếu loại cùng tháng ở cả hai cấu hình. [Chi tiết](MonthlyDelta.csv).

${t(['Cấu hình','Δ net','Bỏ ngày tốt nhất','Bỏ 3 ngày tốt nhất','Bỏ 5 ngày tốt nhất','Ngày tốt hơn','Ngày kém hơn'],read('Concentration').filter(x=>x.name!=='Trace'&&x.from===from).map(x=>[x.name,money(x.deltaNet),money(x.withoutBestDay),money(x.withoutBest3),money(x.withoutBest5),x.improved,x.worse]))}

Các cột bỏ ngày đo phần chênh lệch net còn lại sau khi loại những ngày đóng góp nhiều nhất cho mức cải thiện. Ngày được xếp theo chênh lệch giữa hai cấu hình.

${t(['Cấu hình','Số ngày/khối','PF P5','PF P50','PF P95','Δ net P5','Δ net P95','Mẫu có net tốt hơn RC9 (%)','Mẫu đạt PF 2,30 (%)'],read('Resampling').filter(x=>x.from===from).map(x=>[x.name==='Trace'?'RC9':x.name,x.block,pf(x.pfP5),pf(x.pfP50),pf(x.pfP95),money(x.deltaNetP5),money(x.deltaNetP95),x.name==='Trace'?'—':x.higherNetPct,x.atLeast23Pct]))}

Mỗi hàng dùng 10.000 mẫu ghép cặp theo khối ngày mở lệnh. Các phân vị mô tả độ nhạy trên dữ liệu từng dùng để chọn quy tắc. Không suy ra xác suất thắng trong tương lai. [Cách tính](README.md) · [Dữ liệu](Resampling.csv)

## Tách lệnh nhiều tín hiệu thành COMBINED

${profile('exclusive')}

E05 và E06 chỉ xuất hiện cùng các tín hiệu khác. Đánh giá riêng E03 thuần vì kết quả có thể khác khi tính cả lệnh nhiều tín hiệu.

## Bao gồm tín hiệu trùng

${profile('contains')}

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. E05 chỉ có 4 lệnh thắng. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
`);
console.log('Selected',name,preset);
