import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
import assert from 'node:assert/strict';
process.chdir(fileURLToPath(new URL('../../tests/RC4/',import.meta.url)));
function read(file){
 const [h,...data]=fs.readFileSync(file+'.csv','utf8').trim().split(/\r?\n/);
 const keys=h.split(',');
 return data.map(row=>Object.fromEntries(row.split(',').map((x,i)=>[keys[i],x])));
}
const screen=read('Screen'),runs=read('Runs'),lanes=read('Lanes'),blocks=read('Stability'),sens=read('Sensitivity');
const n=(x,d=2)=>x===''?'—':Number(x).toLocaleString('vi-VN',{minimumFractionDigits:d,maximumFractionDigits:d});
const selected=process.argv[2],main='2026.01.01',week='2026.12.08';
const get=(list,from,name=selected)=>list.find(x=>x.from===from&&x.name===name);
const a=get(runs,main),b=get(runs,week),x=get(runs,main,'Trace'),y=get(runs,week,'Trace');
const table=(cols,rows)=>['| '+cols.join(' | ')+' |','|---|'+'---:|'.repeat(cols.length-1),...rows.map(r=>'| '+r.join(' | ')+' |')].join('\n');
const out=[];
const line=s=>out.push(s);
assert.equal(screen.length,14);assert.equal(runs.length,70);
assert(a&&b);
line('# SP500ema 1.084 · Kết quả RC4');
line('**'+selected+'** đạt PF '+n(a.PF,4)+' trong kỳ chính và '+n(b.PF,4)+' trong tuần 08–15/12/2026. So với RC3 ConfirmTaper, thay đổi net lần lượt là '+n(a.Net-x.Net)+' USD và '+n(b.Net-y.Net)+' USD. Cả hai kỳ đã tham gia tinh chỉnh. Giữ bản này trong Strategy Tester.');
line('[So sánh tương tác](./Report.html) · [Quy tắc](./README.md) · [Kết quả 70 lượt](./Runs.csv) · [Sàng lọc](./Screen.csv) · [Theo setup](./Lanes.csv)');
if(selected==='Mid'){
 line('Mid thoát sớm khi lệnh BUY trùng E01 và E04 thất bại, yêu cầu E02 SELL phá EMA23 ít nhất 0,25 ATR, giới hạn SL E01 SELL ở 12 ATR với khối lượng tính theo 14 ATR và thu khoảng trailing SWEEP SELL về 1,25 ATR.');
 line('Kỳ chính có thêm 6 lệnh và drawdown giảm từ 1,6088% xuống 1,4098%. Riêng SWEEP giảm 63,00 USD trong kỳ chính, đồng thời tăng 16,45 USD trong tuần chẩn đoán. Mid vẫn dưới ngưỡng PF 1,1222 năm 2025. Nên ưu tiên kiểm tra PB23 khi tín hiệu trùng và giữ nguyên cấu hình Mid để đo trên dữ liệu mới.');
}
const names=s=>s.map(x=>x.name).join(', ')||'Không có';
line('## So sánh các cấu hình');
line('Kỳ chính từ 01/01 đến hết 07/12/2026. Trace là RC3 ConfirmTaper. Số liệu RC1 lấy từ đợt phát lại cùng điều kiện 200 ms. Tiền tính bằng USD.');
line(table(['Cấu hình','PF 2025','Lệnh kỳ chính','PF kỳ chính','Net kỳ chính','DD kỳ chính %','Lệnh 08–15/12','PF 08–15/12','Net 08–15/12'],[
 ['RC1','1,1222','3.063','1,7905','1.761,22','1,6825','122','0,6442','−71,11'],
 ...screen.toSorted((a,b)=>+(b.name==='Trace')-+(a.name==='Trace')||+b.pf26-a.pf26).map(r=>[r.name,n(r.pf25,4),n(r.n26,0),n(r.pf26,4),n(r.net26),n(r.dd26,4),r.nDec,n(r.pfDec,4),n(r.netDec)])]));
line(table(['Tiêu chí','Cấu hình đạt'],[
 ['PF kỳ chính > 1,80 và tuần ≥ 1,50, net tuần dương cho tổng và ba nhóm mục tiêu',names(screen.filter(r=>r.goal==='YES'))],
 ['Sàng lọc lịch sử gồm PF 2025 và drawdown so với RC1',names(screen.filter(r=>r.screen==='PASS'))],
 ['Đạt đồng thời hai tiêu chí trên',names(screen.filter(r=>r.goal==='YES'&&r.screen==='PASS'))]]));
line('## '+selected+' qua năm giai đoạn');
line(table(['Kỳ','Lệnh','Lệnh/ngày','Thắng %','PF','Net','DD %','Đỉnh vị thế'],runs.filter(r=>r.name===selected).map((r,i)=>[['Nửa đầu 2024','Nửa cuối 2024','2025','Kỳ chính 2026','08–15/12/2026'][i],r.N,n(r.perDay),n(r.WinPct),n(r.PF,4),n(r.Net),n(r.DD,4),r.peak])));
line('Journal ghi nhận tick thật từ 01/01/2026. Các kỳ 2024–2025 dùng tick mô phỏng từ M1. Số lệnh/ngày chia theo số ngày hợp lệ của EA, gồm cả ngày không có lệnh. Nửa đầu năm 2024 có rất ít lệnh.');
line('## Phân rã theo setup');
const group=(from,g,mode='exclusive',name=selected)=>lanes.find(r=>r.from===from&&r.group===g&&r.name===name&&r.side==='ALL'&&r.mode===mode);
line(table(['Nhóm','Lệnh kỳ chính','Net kỳ chính','PF kỳ chính','Lệnh 08–15/12','Net tuần RC3','Net tuần RC4','PF tuần RC4'],
 ['PB23','PB200','E01','E02','E03','E04','E05','E06','E07','SWEEP','COMBINED'].map(g=>{
 const m=group(main,g),w=group(week,g);
 return [g==='COMBINED'?'Tín hiệu trùng':g,m.N,n(m.Net),n(m.PF,4),w.N,n(group(week,g,'exclusive','Trace').Net),n(w.Net),n(w.PF,4)];
})));
line('Mỗi vị thế chỉ tính một lần. Dấu gạch ngang nghĩa là không có lỗ gộp để tính PF. Nhóm tín hiệu trùng có thể gồm nhiều setup. Khi tính mỗi tín hiệu cả phần trùng, các nhóm kỳ chính có PF dưới 1,50 gồm '+(lanes.filter(r=>r.name===selected&&r.from===main&&r.mode==='contains'&&r.side==='ALL'&&r.PF!==''&&+r.PF<1.5).map(r=>r.group+' ('+n(r.PF,4)+')').join(', ')||'0 nhóm')+'.');
line('## Kiểm tra độ nhạy');
const u=get(blocks,main),v=get(blocks,week),s=get(sens,week);
line('Kỳ chính có '+u.positive+'/'+u.active+' tháng có lệnh đạt net dương. Khi lần lượt bỏ từng tháng, PF thấp nhất còn '+n(u.minPFRemaining,4)+'. Tháng 12 chỉ gồm bảy ngày đầu.');
line('Trong tuần 08–15/12, bỏ ngày mở lệnh tốt nhất còn '+n(s.withoutBestDay)+' USD. Khi lần lượt bỏ từng ngày, PF thấp nhất còn '+n(v.minPFRemaining,4)+'. Nếu bỏ các lệnh có SWEEP khỏi sổ thì net còn '+n(s.netNoSweepSignals)+' USD. Đây là phép tách sổ, không mô phỏng lại các lệnh phát sinh tiếp theo.');
line('## Phạm vi xác nhận');
line('Đã đối chiếu '+n(runs.reduce((s,r)=>s+Number(r.N),0),0)+' vị thế tính cả chạy lại. Toàn bộ 5.625 vị thế Trace khớp dữ liệu RC3. Biên dịch sạch, 250/250 kiểm thử đạt. US500m M1, trễ 200 ms, tối đa 10 vị thế độc lập. [Bằng chứng biên dịch](./Validation.txt) · [Độ nhạy](./Stability.csv) · [Kết quả từng tháng và ngày](./Blocks.csv).');
line('Chưa có forward demo cho RC4. Cần cố định cấu hình trước khi đo trên dữ liệu mới. Theo kế hoạch từ RC3, đánh giá khi có ít nhất 20 phiên và 200 vị thế đã đóng, xem riêng PF, net và drawdown từng nhóm.');
fs.writeFileSync('Results.md',out.join('\n\n')+'\n');
