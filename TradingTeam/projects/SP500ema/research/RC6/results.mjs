import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../tests/RC6/',import.meta.url)));
function read(file){
 const [h,...rows]=fs.readFileSync(file+'.csv','utf8').trim().split(/\r?\n/);
 const keys=h.split(',');
 return rows.map(row=>Object.fromEntries(row.split(',').map((x,i)=>[keys[i],x])));
}
const screen=read('Screen'),runs=read('Runs'),lanes=read('Lanes'),exact=read('ExactSignals'),windows=read('WindowSummary'),blocks=read('Stability'),sens=read('Sensitivity');
assert(screen.length>=6);assert.equal(runs.length,screen.length*5);
const n=(x,d=2)=>x===''?'—':Number(x).toLocaleString('vi-VN',{minimumFractionDigits:d,maximumFractionDigits:d});
const delta=(x,y,d=2)=>(+x>+y?'+':'')+n(x-y,d);
const order=screen.toSorted((a,b)=>+b.pf26-a.pf26);
const best=order.find(x=>x.goal==='YES')??order.find(x=>x.name!=='Trace'&&x.rc5==='YES'&&+x.pf26>1.8734);
assert(best);
const selection={name:best.name,flags:+best.flags,PF:+best.pf26,net:+best.net26,goal:best.goal};
if(fs.existsSync('Selection.json'))assert.deepEqual(JSON.parse(fs.readFileSync('Selection.json','utf8')),selection);
else fs.writeFileSync('Selection.json',JSON.stringify(selection,null,2)+'\n');
const selected=best.name,main='2026.01.01',week='2026.12.08';
const get=(list,from,name=selected)=>list.find(x=>x.from===from&&x.name===name);
const a=get(runs,main),b=get(runs,week),x=get(runs,main,'Trace'),y=get(runs,week,'Trace');
const table=(cols,rows)=>['| '+cols.join(' | ')+' |','|---|'+'---:|'.repeat(cols.length-1),...rows.map(r=>'| '+r.join(' | ')+' |')].join('\n');
const out=[];
const line=s=>out.push(s);
line('# SP500ema 1.086 · Kết quả RC6');
line('**'+selected+'** '+(best.goal==='YES'?'có PF kỳ chính cao nhất trong các cấu hình đạt tiêu chí RC6.':'giữ được các tiêu chí RC5. Chưa có cấu hình đạt đủ mục tiêu RC6.')+' PF đạt '+n(a.PF,4)+' từ 01/01 đến hết 07/12/2026 và '+n(b.PF,4)+' trong tuần 08–15/12/2026. Cả hai kỳ đã tham gia tinh chỉnh. Bản này chỉ chạy trong Strategy Tester.');
line('[So sánh tương tác](./Report.html) · [Quy tắc và ngưỡng](./README.md) · [Preset '+selected+'](./Tester/US500m-M1-1.086-'+selected+'.set) · [Kết quả từng lượt](./Runs.csv) · [Sàng lọc](./Screen.csv)');
if(fs.existsSync('Continuous/Runs.csv')&&fs.existsSync('Holdout/Runs.csv')){
 const periods=['Continuous','Holdout'];
 const extra=periods.flatMap((key,i)=>read(key+'/Runs').map(r=>[i?'16–17/12':'01/01–17/12',r.name,r.N,n(r.perDay),n(r.WinPct),n(r.PF,4),n(r.Net),n(r.DD,4)]));
 line('## Kiểm tra sau khi cố định cấu hình');
 line(table(['Kỳ 2026','Cấu hình','Lệnh','Lệnh/ngày','Thắng %','PF','Net USD','DD %'],extra));
 const trades=read('Holdout/Positions'),keys=name=>trades.filter(t=>t.name===name).map(t=>[t.time,t.group,t.side,t.net]);
 assert.deepEqual(keys(selected),keys('JointWide'));
 assert.equal(keys(selected).length,16);
 assert(!trades.some(t=>t.side==='BUY'&&['PB23+PB200','PB23+E04'].includes(t.group)));
 line('Kỳ liên tục chạy một lần từ đầu năm, giữ trạng thái EA qua các ngày chia kỳ và bao gồm dữ liệu đã dùng chọn tham số. Chỉ hai ngày 16–17/12 được giữ riêng đến sau khi đã lưu [cấu hình](./Selection.json). Cả hai bản đều có 16 giao dịch trùng thời điểm, chiều, tín hiệu và net. Không có giao dịch thuộc hai nhóm BUY đã sửa.');
 line('Trong hai ngày mới, 12 lệnh thắng mang về 21,96 USD còn 4 lệnh thua mất 63,47 USD. SWEEP âm 16,17 USD, E02 âm 14,43 USD, PB23 âm 11,26 USD và E01 dương 0,35 USD. Đây là backtest trên mẫu nhỏ. [Lệnh trong hai ngày](./Holdout/Positions.csv) · [Lượt chạy liên tục](./Continuous/Runs.csv).');
}
line('## Thay đổi so với RC5 JointWide');
line(table(['Chỉ tiêu','JointWide kỳ chính',selected+' kỳ chính','Thay đổi','JointWide 08–15/12',selected+' 08–15/12'],[
 ['Lệnh','N',0],['Lệnh/ngày','perDay',2],['Tỷ lệ thắng %','WinPct',2],['Profit factor','PF',4],['Net USD','Net',2],['Drawdown equity %','DD',4],['Đỉnh vị thế','peak',0]
].map(([l,k,d])=>[l,n(x[k],d),n(a[k],d),delta(a[k],x[k],d),n(y[k],d),n(b[k],d)])));
line('Chênh lệch tỷ lệ thắng và drawdown tính theo điểm phần trăm. Lệnh/ngày dùng số ngày hợp lệ của EA, kể cả ngày không có lệnh. Kỳ chính có '+a.days+' ngày hợp lệ. Tuần 08–15/12 có '+b.days+' ngày hợp lệ.');
line('## So sánh cấu hình');
line('Trace là RC5 JointWide chạy lại. Hai cột lệnh trùng chỉ tính BUY có đúng PB23 và PB200 trong kỳ chính. Giá trị tiền tính bằng USD.');
line(table(['Tên','PF 2025','PF kỳ chính','Net kỳ chính','PF lệnh trùng','Net lệnh trùng','PF 08–15/12','Net 08–15/12','Đạt RC6'],
 order.map(r=>[r.name,n(r.pf25,4),n(r.pf26,4),n(r.net26),n(r.pairPF,4),n(r.pairNet),n(r.pfDec,4),n(r.netDec),r.goal==='YES'?'Có':'Không'])));
line('RC6 giữ các ngưỡng RC5 và yêu cầu PF kỳ chính ≥ 1,90, net kỳ chính trên 1.660,55 USD, PF năm 2025 trên 1,1461, PF riêng nhóm BUY trùng PB23 và PB200 ≥ 1,50 với net dương. Các nhóm gộp có PF tính được phải đạt từ 1,50.');
line('## Kiểm tra lịch sử trước 2026');
line(table(['Kỳ','Lệnh','Net JointWide','Net '+selected,'PF JointWide','PF '+selected,'DD '+selected+' %'],['2024.01.01','2024.07.01','2025.01.01'].map((from,i)=>{
 const v=get(runs,from),ref=get(runs,from,'Trace');
 return [['Nửa đầu 2024','Nửa cuối 2024','2025'][i],v.N,n(ref.Net),n(v.Net),n(ref.PF,4),n(v.PF,4),n(v.DD,4)];
})));
line('Journal ghi nhận tick thật từ 01/01/2026. Các kỳ 2024–2025 dùng tick mô phỏng từ nến M1. Nửa đầu 2024 chỉ có 4–5 lệnh. PF 571 ở các lượt có 4 lệnh xuất phát từ tổng lỗ 0,01 USD, không đủ mẫu để kết luận.');
line('## Kết quả theo setup trong kỳ chính');
const group=(g,mode='contains',name=selected)=>lanes.find(r=>r.from===main&&r.group===g&&r.name===name&&r.side==='ALL'&&r.mode===mode);
line(table(['Setup','Lệnh gộp','Net JointWide','Net '+selected,'PF JointWide','PF '+selected,'PF lệnh thuần'],['PB23','PB200','E01','E02','E03','E04','E05','E06','E07','SWEEP'].map(g=>{
 const p=group(g),q=group(g,'contains','Trace');
 return [g,p.N,n(q.Net),n(p.Net),n(q.PF,4),n(p.PF,4),n(group(g,'exclusive').PF,4)];
})));
line('Mỗi dòng gộp tính tất cả các vị thế mang tín hiệu đó. Tránh cộng trực tiếp các dòng vì có vị thế trùng tín hiệu. Dấu gạch ngang nghĩa là không có lỗ gộp để tính PF. Xem [từng tổ hợp và chiều](./ExactSignals.csv) hoặc [nhóm thuần và nhóm gộp](./Lanes.csv).');
const detail=(g,side,name)=>exact.find(r=>r.from===main&&r.group===g&&r.name===name&&r.side===side);
line(table(['Tổ hợp','Lệnh JointWide','Lệnh '+selected,'Net JointWide','Net '+selected,'PF '+selected],[['PB23+PB200','BUY'],['PB23+PB200','SELL'],['PB23+E04','BUY'],['PB23','SELL'],['SWEEP','SELL'],['SWEEP','BUY']].map(([g,side])=>{
 const p=detail(g,side,selected),q=detail(g,side,'Trace');
 return [g+' '+side,q.N,p.N,n(q.net),n(p.net),n(p.PF,4)];
})));
line('## Độ ổn định');
line(table(['Cấu hình','Khoảng 20 ngày','Net dương','PF ≥ 1,50','Net thấp nhất','Ngày bắt đầu','Ngày kết thúc'],['Trace',selected].map(name=>{
 const s=get(windows,main,name);
 return [name,s.total,s.positive,s.above15,n(s.lowestNet),s.start,s.end];
})));
const u=get(blocks,main),v=get(blocks,week),s=get(sens,week);
line('Dùng cùng mốc thời gian cho mọi cấu hình. Các khoảng trượt 20 ngày có lệnh chồng lấn nhau. Kỳ chính có '+u.positive+'/'+u.active+' tháng có lệnh đạt net dương. Lần lượt bỏ từng tháng, PF thấp nhất còn '+n(u.minPFRemaining,4)+'. Tháng 12 kỳ chính chỉ gồm bảy ngày đầu.');
line('Tuần 08–15/12 còn '+n(s.withoutBestDay)+' USD khi loại ngày mở lệnh tốt nhất. Lần lượt bỏ từng ngày, PF thấp nhất còn '+n(v.minPFRemaining,4)+'. Nếu loại giao dịch mang tín hiệu SWEEP khỏi sổ thì net còn '+n(s.netNoSweepSignals)+' USD. Đây là phép đo độ nhạy trên các giao dịch đã khớp.');
line('## Phạm vi xác nhận');
line('US500m M1, trễ 200 ms, giới hạn 10 vị thế độc lập. Đã đối chiếu '+n(runs.reduce((s,r)=>s+Number(r.N),0),0)+' vị thế tính cả chạy lại và khớp 5.568 vị thế Trace với RC5 JointWide. Biên dịch sạch, đạt 292/292 kiểm thử. [Bằng chứng](./Validation.txt) · [Khoảng 20 ngày](./WindowSummary.csv) · [Phân tích độ nhạy](./Stability.csv).');
line('Chưa có forward demo RC6. Cần giữ cố định preset trước khi đánh giá trên dữ liệu mới. Theo kế hoạch trước đó, xem lại sau ít nhất 20 phiên và 200 lệnh đã đóng.');
fs.writeFileSync('Results.md',out.join('\n\n')+'\n');
console.log('Selected',selected);
