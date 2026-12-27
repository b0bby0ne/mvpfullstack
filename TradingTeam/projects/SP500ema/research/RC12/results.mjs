import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const cases=read('Screen').sort((a,b)=>b.pf26-a.pf26);
const qualified=cases.find(x=>x.goal==='YES');
const best=qualified??cases.find(x=>x.screen==='PASS')??cases.find(x=>x.name!=='Trace');
const highestNet=cases.filter(x=>x.name!=='Trace').toSorted((a,b)=>b.net26-a.net26)[0];
const runs=read('Runs'),periods=read('Periods');
assert.equal(cases.length,8);assert.equal(runs.length,48);
assert(best);
const {name,flags}=best,from='2026.01.01';
const current=(file,key=name)=>read(file).find(x=>x.name===key&&x.from===from);
const base=current('Runs','Trace'),sel=current('Runs'),match=current('Matching');
const money=v=>(+v).toFixed(2),pf=v=>v===''?'—':(+v).toFixed(4);
const t=(h,a)=>[h,h.map(()=> '---'),...a].map(r=>'| '+r.join(' | ')+' |').join('\n');
const lanes=read('Lanes').filter(x=>x.from===from&&x.side==='ALL');
const exact=read('ExactSignals').filter(x=>x.name===name);
const focus=['E04 BUY','PB23+E04 SELL','E04 SELL','PB23+E04 BUY','PB23 SELL'];
const profile=mode=>t(['Setup','Lệnh','Net RC11','Net RC12','PF RC11','PF RC12'],lanes.filter(x=>x.name===name&&x.mode===mode).map(x=>{
 const b=lanes.find(y=>y.name==='Trace'&&y.mode===mode&&y.group===x.group);
 return [x.group,x.N,money(b.Net),money(x.Net),pf(b.PF),pf(x.PF)];
}));
const segments=read('Segments'),w=current('WindowSummary'),wb=current('WindowSummary','Trace');
const diff=k=>segments.filter(x=>x.period===k&&[name,'Trace'].includes(x.name)).reduce((s,x)=>s+(x.name===name?1:-1)*x.net,0);
const stability=current('Stability');
const stress=current('StressSummary');
const stressed=read('StressDetails').filter(x=>x.name===name&&x.from===from);
const preset='Tester/US500m-M1-'+sel.version+'-'+name+'.set';
const excluded=read('ExcludedDays').filter(x=>x.name===name);
const costs=read('FeeSensitivity').filter(x=>x.name===name);
const matched=read('Positions').filter(x=>x.name===name&&x.expertExit==='RC12_BRAKE_EXIT'&&['2025.01.01',from].includes(x.from));
const scenarios={All:'Toàn kỳ',Previous:'Bỏ 3 ngày RC11',Current:'Bỏ 3 ngày RC12',Union:'Bỏ cả hai nhóm'};
const selection={name,version:sel.version,InpRC12Rules:+flags,InpRC9Rules:7,InpRC10Rules:33,InpRC11Rules:3,InpRC8Rules:3,InpRC7Rules:7,InpRC2Rules:+sel.flags,preset,delayMs:+sel.delay,maxPositions:10,
 highestNet:{name:highestNet.name,preset:'Tester/US500m-M1-'+current('Runs',highestNet.name).version+'-'+highestNet.name+'.set',net:+highestNet.net26,pf:+highestNet.pf26,goal:highestNet.goal},
 selectedBy:qualified?'Highest 2026 continuous PF among profiles meeting Screen.csv goal':best.screen==='PASS'?'Highest PF among screened profiles. Target not met.':'Diagnostic only. Highest PF. Keep RC11 Entry as reference.',
 qualified:!!qualified,screen:best.screen,failures:[...(best.screen==='PASS'?[]:best.screen.split('|')),
  ...(+best.pf26<2.5?['PF26<2.50']:[]),...(+best.net26<=2100?['net26<=2100']:[])],
 eligible:cases.filter(x=>x.goal==='YES').map(x=>x.name),
 observedThrough:'2026-12-17',unseenValidation:false,environment:'Strategy Tester only',continuous:sel};
fs.writeFileSync('Selection.json',JSON.stringify(selection,null,2)+'\n');
const ref=cases.find(x=>x.name==='Trace');
fs.writeFileSync('Results.md',`# SP500ema 1.093 · RC12 ${name}

[So sánh tương tác](Report.html) · [Preset ${name}](${preset}) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được ${sel.peak}. Chỉ chạy Strategy Tester.

**${name}** ${qualified?'đứng đầu về PF trong nhóm đạt tiêu chí.':best.screen==='PASS'?'có PF 2026 cao nhất trong nhóm qua sàng lọc. Chưa đạt đủ mục tiêu của vòng. Giữ RC11 Entry làm đối chứng.':'có PF 2026 cao nhất nhưng chưa vượt qua sàng lọc. Giữ RC11 Entry làm chuẩn.'} ${highestNet.name===name?'Cấu hình này cũng có net cao nhất trong bảy cấu hình mới.':'['+highestNet.name+']('+selection.highestNet.preset+') có net cao nhất với '+money(highestNet.net26)+' USD.'} Xem [kế hoạch kiểm chứng](Forward.md) để đối chiếu với RC11 trên dữ liệu mới.

## Kết quả liên tục

${t(['Chỉ tiêu','RC11 Entry','RC12 '+name],[
 ['Net USD',money(base.Net),money(sel.Net)],['PF',pf(base.PF),pf(sel.PF)],['Số lệnh',base.N,sel.N],['Lệnh/ngày trên '+sel.days+' ngày hợp lệ',money(base.perDay),money(sel.perDay)],
 ['Tỷ lệ thắng %',money(base.WinPct),money(sel.WinPct)],['Drawdown equity %',base.DD,sel.DD],['Tổng lãi USD',money(base.gross),money(sel.gross)],['Tổng lỗ USD',money(base.abs),money(sel.abs)],
 ['Số lệnh lỗ từ 10 USD',ref.bigN,best.bigN],['Tổng lỗ nhóm này USD',ref.bigLoss,best.bigLoss],['Lệnh tệ nhất USD',base.worst,sel.worst]])}

Net tăng ${match.netChange} USD. Khi đối chiếu điểm vào, ${match.removed} lệnh của RC11 có net ${match.removedNet} USD không còn xuất hiện. Có ${match.newEntries} lệnh mới với net ${match.newNet} USD. Tổng chênh lệch trên ${match.retained} lệnh ghép được là ${match.retainedDelta} USD. [Chi tiết ghép lệnh](Matching.csv).

## Khoảng cách đến mục tiêu

${t(['Chỉ tiêu','Mốc','Kết quả','Đánh giá'],[
 ['PF 2026','≥ 2,50',pf(sel.PF),+sel.PF>=2.5?'Đạt':'Chưa đạt'],
 ['Net 2026 USD','> 2.100',money(sel.Net),+sel.Net>2100?'Đạt':'Chưa đạt'],
 ['DD equity 2026','< 0,75%',sel.DD+'%',+sel.DD<0.75?'Đạt':'Chưa đạt'],
 ['Lệnh/ngày 2026','≥ 10',money(sel.perDay),+sel.perDay>=10?'Đạt':'Chưa đạt'],
 ['PF 2025 mô phỏng','≥ 1,50',pf(best.pf25),+best.pf25>=1.5?'Đạt':'Chưa đạt']])}

Hai dòng cuối theo dõi các mục tiêu ban đầu. Vòng này cho phép giảm số lệnh và chỉ yêu cầu cải thiện 2025 so với Entry để qua sàng lọc.

## Đối chiếu RC11 Entry và EntrySoft

${t(['Cấu hình','Lệnh','Net USD','PF','DD %','Net bỏ tháng 9','PF bỏ tháng 9','Δ net so với EntrySoft'], read('Benchmark').filter(x=>x.from===from).sort((a,b)=>b.PF-a.PF).map(x=>[x.name==='Trace'?'RC11 Entry':x.name==='EntrySoft'?'RC11 EntrySoft':x.name,x.N,money(x.Net),pf(x.PF),x.DD,money(x.netNoSep),pf(x.pfNoSep),money(x.deltaNetVsEntrySoft)]))}

Đã chạy lại Entry và so khớp từng lệnh với RC11. EntrySoft dùng sổ lệnh và chỉ số đã lưu từ vòng RC11. Các cột bỏ tháng 9 loại lệnh theo ngày mở, giữ nguyên các lệnh khác. [Chi tiết sáu kỳ](Benchmark.csv).

## Hai nhóm được thử nghiệm

${t(['Cấu hình','Nhóm','Lệnh','Net USD','PF','Số lỗ ≥ 10 USD','Tổng lỗ nhóm này USD'],read('TailLoss').filter(x=>[name,'Trace'].includes(x.name)&&x.from===from&&['E04 BUY','PB23+E04 SELL'].includes(x.group+' '+x.side)).map(x=>[x.name==='Trace'?'RC11 Entry':x.name,x.group+' '+x.side,x.N,money(x.net),pf(x.pf),x.largeN,money(x.largeLoss)]))}

${t(['Kỳ hoặc nhóm','Lệnh','Net USD','PF','Δ net với RC11','Δ PF'],read('Slices').filter(x=>x.name===name&&x.from===from).map(x=>[x.part,x.N,money(x.net),pf(x.pf),money(x.deltaNet),pf(x.deltaPF)]))}

H1 và H2 chia theo nửa năm. NoDec loại tháng 12, NoSep loại tháng 9. E04Buy chỉ gồm E04 BUY thuần. DualSell chỉ gồm tổ hợp PB23+E04 SELL. Other gồm mọi lệnh ngoài hai nhóm này.

### Đối chiếu các nhóm theo chiều qua hai năm

${t(['Tổ hợp và chiều','Lệnh 2025','Net 2025','PF 2025','Lệnh 2026','Net 2026','PF 2026'],focus.map(label=>[label,...['2025.01.01',from].flatMap(f=>{
 const x=exact.find(a=>a.from===f&&a.group+' '+a.side===label);
 return [x.N,money(x.net),pf(x.PF)];
})]))}

Các hàng dùng đúng tổ hợp tín hiệu khi mở vị thế. Trong bản đối chứng RC11, E04 BUY thuần và PB23+E04 SELL có kết quả trái dấu giữa hai năm. Cần kiểm tra thêm điều kiện thị trường và khác biệt giữa hai nguồn tick trước khi điều chỉnh. [Toàn bộ tổ hợp](ExactSignals.csv).

${t(['Năm','Tổ hợp','Net Entry','Net '+name,'Δ net','Lệnh bỏ','Lệnh mới','Δ net trên lệnh giữ'],read('EntryChanges').filter(x=>x.name===name).map(x=>[x.from.slice(0,4),x.grp,money(x.baseNet),money(x.net),money(x.deltaNet),x.lost,x.added,money(x.retainedChange)]))}

Các lệnh giữ được ghép theo phút mở, chiều và tổ hợp. Quy tắc thoát sớm có thể giải phóng chỗ cho lệnh mới. Bảng trên chỉ gồm hai nhóm mục tiêu nên tổng thay đổi có thể khác chênh lệch toàn hệ thống.

## Sàng lọc

${t(['Cấu hình','Lệnh 2026','Net 2026','PF 2026','DD %','PF 2025','PF 08–15/12','PF 16–17/12','Đạt bộ tiêu chí'],cases.map(x=>[x.name==='Trace'?'RC11':x.name,x.N,money(x.net26),pf(x.pf26),x.dd26,pf(x.pf25),pf(x.pf08),pf(x.pf16),x.goal==='YES'?'Đạt':'—']))}

Mục tiêu 2026 là PF ≥ 2,50, net > 2.100 USD, DD < 0,75% và qua sàng lọc. [Screen.csv](Screen.csv) ghi các điều kiện chưa đạt. Hai cột PF tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

${t(['Kỳ chạy','Lệnh','Net RC11','Net RC12','PF RC11','PF RC12','DD RC12 %'],periods.map(p=>{
 const find=n=>runs.find(x=>x.name===n&&x.from===p.FromServerDate);
 const b=find('Trace'),r=find(name);
 return [p.Label,r.N,money(b.Net),money(r.Net),pf(b.PF),pf(r.PF),r.DD];
}))}

## Kiểm tra độ nhạy của các quy tắc mới

Brake thoát sớm E04 BUY, Sell lọc PB23+E04 SELL và Cost lọc E04 BUY theo tỷ lệ spread trên ATR khi xu hướng yếu. Filter ghép Sell với Cost. Full thêm Brake vào Filter. Soft và Wide kiểm tra các ngưỡng lân cận. Cả bảy cấu hình đều chạy trên cùng lịch sử.

${t(['Tên','Net 2025','PF 2025','DD 2025 %','Net 2026','PF 2026','DD 2026 %','Sàng lọc'], ['Trace','Brake','Sell','Cost','Filter','Full','Soft','Wide'].map(k=>{
 const x=cases.find(c=>c.name===k),y=runs.find(r=>r.name===k&&r.from==='2025.01.01');
 return [k==='Trace'?'RC11 Entry':k,money(x.net25),pf(x.pf25),y.DD,money(x.net26),pf(x.pf26),x.dd26,k==='Trace'?'Chuẩn':x.screen.replaceAll('|',', ')];
}))}

## Độ ổn định

### Độ nhạy với chi phí phát sinh

${t(['Chi phí thêm mỗi lệnh USD','Net 2026 USD','PF 2026','PF ≥ 2,50'],costs.filter(x=>x.from===from).map(x=>[money(x.extraUSD),money(x.net),pf(x.PF),x.atTarget==='YES'?'Đạt':'Chưa đạt']))}

Giữ nguyên sổ giao dịch, trừ thêm chi phí cố định bằng USD trên mỗi vị thế đã đóng và tính lại PF theo dấu từng kết quả mới. Đây là các kịch bản giả định. Không thay đổi độ trễ 200 ms và không chạy lại khớp lệnh. [Toàn bộ kịch bản](FeeSensitivity.csv).

### Loại cùng ngày ở ba phiên bản

${t(['Năm','Kịch bản','Số ngày bỏ','Net RC12','PF RC12','Δ net với RC11','Δ net với RC10'],excluded.map(x=>[x.from.slice(0,4),scenarios[x.mode],x.daysOmitted,money(x.net),pf(x.PF),money(x.deltaVsEntry),money(x.deltaVsPause)]))}

Chọn ba ngày đóng góp nhiều nhất cho RC11 Entry so với RC10 Pause và ba ngày đóng góp nhiều nhất cho ${name} so với RC11 Entry. Khi loại cả hai nhóm, ngày trùng chỉ tính một lần. [Danh sách ngày](ExcludedDays.csv).

### Ảnh hưởng của thoát sớm E04 BUY khi đã lọc spread

${t(['Năm','Số lần thoát sớm của '+name,'Net các lệnh này USD','Thời gian giữ từng lệnh (giây)'],['2025.01.01',from].map(f=>{
 const a=matched.filter(x=>x.from===f);
 return [f.slice(0,4),a.length,money(a.reduce((s,x)=>s+Number(x.net),0)),a.map(x=>x.brakeSeconds).join(', ')||'—'];
}))}

Net các lệnh đã thoát sớm chưa cho biết hiệu quả của quy tắc. Bảng dưới đối chiếu trực tiếp Full với Filter ở cùng ngưỡng. Hai cấu hình chỉ khác việc bật thoát sớm. [Sổ vị thế](Positions.csv).

${t(['Năm','Δ net Full − Filter','Tháng tốt hơn','Tháng kém hơn','Δ net bỏ tháng tốt nhất','Δ net P5','Δ net P95'],read('BrakeImpact').filter(x=>x.block==='20').map(x=>[x.from.slice(0,4),money(x.deltaNet),x.monthsBetter,x.monthsWorse,money(x.withoutBestMonth),money(x.deltaNetP5),money(x.deltaNetP95)]))}

So sánh hai cấu hình chạy riêng. P5 và P95 tính từ 10.000 mẫu ghép cặp theo khối 20 ngày có lệnh. Khoảng chứa 0 cho thấy dấu của chênh lệch có thể thay đổi theo mẫu. [Xem cả khối 5 ngày](BrakeImpact.csv).

### Tách giai đoạn

${t(['Theo ngày mở lệnh liên tục','Lệnh RC12','Net RC11','Net RC12','PF RC11','PF RC12'],segments.filter(x=>x.name===name).map(x=>{
 const b=segments.find(y=>y.name==='Trace'&&y.period===x.period);
 return [x.period,x.N,money(b.net),money(x.net),pf(b.pf),pf(x.pf)];
}))}

- Chênh lệch net so với RC11 trong hai ngày 16–17/12 là ${money(diff('Dec16_17'))} USD. Đến hết 15/12, chênh lệch là ${money(diff('ToDec15'))} USD, riêng tháng 1–11 là ${money(diff('JanNov'))} USD.
- RC12 có ${stability.positive}/${stability.active} tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất ${stability.minPFRemaining} khi bỏ ${stability.omittedAtMinPF}. [Xem từng tháng](Blocks.csv).
- Trong ${w.total} cửa sổ 20 ngày có lệnh, RC12 có ${w.positive} cửa sổ lãi so với ${wb.positive} của RC11. Net cao hơn trong ${w.better} cửa sổ và thấp hơn trong ${w.worse}. Kỳ tệ nhất đạt ${w.lowestNet} USD so với ${wb.lowestNet} USD. Các cửa sổ chồng lấn nhau.
- Soft nới ngưỡng của Full và đạt PF liên tục ${pf(cases.find(x=>x.name==='Soft').pf26)}. Wide siết điều kiện vào và giữ lệnh và đạt PF ${pf(cases.find(x=>x.name==='Wide').pf26)}. Cả hai được đánh giá cùng kỳ phát triển. Chưa có forward độc lập.

## Kiểm tra cố định từ 09/02 đến 05/03/2026

${t(['Cấu hình','Net kỳ cố định','PF kỳ cố định','E04 BUY','PB23+E04 SELL','Phần còn lại','Net 20 ngày thấp nhất','Bắt đầu','Kết thúc'],cases.map(x=>{
 const rows=read('FixedStress').filter(y=>y.name===x.name);
 return [x.name==='Trace'?'RC11 Entry':x.name,money(x.stressNet),pf(x.stressPF),...['E04 BUY','PB23+E04 SELL','Other'].map(g=>money(rows.find(r=>r.grp===g).net)),money(x.worstNet),x.worstStart,x.worstEnd];
}))}

Giai đoạn tháng 2–3 được giữ từ nghiên cứu trước để đối chiếu cùng ngày. [Phân bổ lỗ](FixedStress.csv) · [Đối chiếu điểm vào theo setup](EntryChanges.csv)

## Kiểm tra trên đúng hai kỳ yếu nhất của Entry

${t(['Từ','Đến','Net Entry','Net '+name,'Δ net','PF Entry','PF '+name],read('EntryWindows').filter(x=>x.name===name).map(x=>[x.start,x.end,money(x.baseNet),money(x.net),money(x.deltaNet),pf(x.basePF),pf(x.pf)]))}

Giữ cố định ngày mở lệnh theo báo cáo RC11 của từng năm để tránh so sánh các khoảng khác nhau. [Mọi cấu hình](EntryWindows.csv).

## Cửa sổ 20 ngày có lệnh tệ nhất

Trong giai đoạn ${stress.start} đến ${stress.end}, ${name} có ${stress.N} lệnh, PF ${pf(stress.pf)}, net ${money(stress.net)} USD. Entry trên đúng các ngày đó đạt ${money(stress.baseNet)} USD. Nhóm lỗ nhiều nhất là ${stress.worstGroup}. Nhóm giảm net nhiều nhất so với Entry là ${stress.worstDeltaGroup}, chênh lệch ${money(stress.worstDelta)} USD.

${t(['Tín hiệu','Lệnh RC11','Lệnh RC12','Net RC11','Net RC12','Δ net'],stressed.slice(0,6).map(x=>[x.label,x.baseN,x.N,money(x.baseNet),money(x.net),money(x.deltaNet)]))}

Bảng hiển thị sáu nhóm có net thấp nhất. Các nhóm tín hiệu trùng được tách riêng theo chiều. Xem [toàn bộ cửa sổ yếu](StressSummary.csv) và [phân tích từng nhóm](StressDetails.csv).

## Độ nhạy với các ngày giao dịch

${t(['Năm','Δ net','Bỏ ngày tốt nhất','Bỏ 3 ngày tốt nhất','Bỏ 5 ngày tốt nhất'],read('Concentration').filter(x=>x.name===name).map(x=>[x.from.slice(0,4),money(x.deltaNet),money(x.withoutBestDay),money(x.withoutBest3),money(x.withoutBest5)]))}

${t(['Ngày mở lệnh','Net Entry','Net '+name,'Δ net','Nhóm thay đổi nhiều nhất','Δ net nhóm'],read('DailyDrivers').filter(x=>x.name===name&&+x.rank<=3).map(x=>[x.date,money(x.baseNet),money(x.net),money(x.delta),x.largestGroup,money(x.groupDelta)]))}

Ba ngày được chọn theo chênh lệch tốt nhất từng năm. Nếu bỏ ba ngày mà chênh lệch âm thì phần cải thiện phụ thuộc nhiều vào những ngày này. Nhóm có biến động lớn nhất tính theo trị tuyệt đối. [Cả ba ngày tốt nhất và ba ngày kém nhất](DailyDrivers.csv).

${t(['Cấu hình','Tháng đóng góp tốt nhất','Δ net tháng này','Δ net bỏ tháng này','Số tháng tốt hơn','Số tháng kém hơn'],cases.filter(x=>x.name!=='Trace').map(x=>{
 const months=read('MonthlyDelta').filter(m=>m.from===from&&m.name===x.name).sort((a,b)=>b.delta-a.delta);
 const peak=months[0];
 return [x.name,peak.period,money(peak.delta),money(peak.deltaExcludingMonth),months.filter(m=>+m.delta>0).length,months.filter(m=>+m.delta<0).length];
}))}

Đo mức tăng net so với RC11 theo tháng mở lệnh. Cột bỏ tháng cho biết chênh lệch còn lại nếu loại cùng tháng ở cả hai cấu hình. [Chi tiết](MonthlyDelta.csv).

${t(['Cấu hình','Δ net','Bỏ ngày tốt nhất','Bỏ 3 ngày tốt nhất','Bỏ 5 ngày tốt nhất','Ngày tốt hơn','Ngày kém hơn'],read('Concentration').filter(x=>x.name!=='Trace'&&x.from===from).map(x=>[x.name,money(x.deltaNet),money(x.withoutBestDay),money(x.withoutBest3),money(x.withoutBest5),x.improved,x.worse]))}

Các cột bỏ ngày đo phần chênh lệch net còn lại sau khi loại những ngày đóng góp nhiều nhất cho mức cải thiện. Ngày được xếp theo chênh lệch giữa hai cấu hình.

${t(['Cấu hình','Số ngày/khối','PF P5','PF P50','PF P95','Δ net P5','Δ net P95','Mẫu có net tốt hơn RC11 (%)','Mẫu đạt PF 2,50 (%)'],read('Resampling').filter(x=>x.from===from).map(x=>[x.name==='Trace'?'RC11':x.name,x.block,pf(x.pfP5),pf(x.pfP50),pf(x.pfP95),money(x.deltaNetP5),money(x.deltaNetP95),x.name==='Trace'?'—':x.higherNetPct,x.atLeast25Pct]))}

Mỗi hàng dùng 10.000 mẫu ghép cặp theo khối ngày mở lệnh. Các phân vị mô tả độ nhạy trên dữ liệu từng dùng để chọn quy tắc. Không suy ra xác suất thắng trong tương lai. [Cách tính](README.md) · [Dữ liệu](Resampling.csv)

## Tách lệnh nhiều tín hiệu thành COMBINED

${profile('exclusive')}

E05 và E06 chỉ xuất hiện cùng các tín hiệu khác. Đánh giá riêng E03 thuần vì kết quả có thể khác khi tính cả lệnh nhiều tín hiệu.

## Bao gồm tín hiệu trùng

${profile('contains')}

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. Cần thận trọng với E05 vì mẫu nhỏ. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
`);
console.log('Selected',name,preset);
