import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const runs=read('Runs'),screen=read('Screen'),lanes=read('Lanes');
const ordered=screen.filter(x=>!['Trace','Control'].includes(x.name)).sort((a,b)=>b.pf26-a.pf26);
assert.equal(runs.length,60);assert.equal(ordered.length,8);
const year='2026.01.01',prior='2025.01.01';
const ref=screen.find(x=>x.name==='Trace');
const top=ordered.find(x=>x.goal==='YES')??ordered.find(x=>x.screen==='PASS')??ordered.find(x=>+x.net26>+ref.net26)??ordered[0];
const best=ordered.toSorted((a,b)=>b.net26-a.net26)[0];
const name=top.name,qualified=top.goal==='YES';
const selection={name,version:'1.095',InpRC14Rules:+top.flags,InpRC13Rules:15,InpRC12Rules:15,InpRC11Rules:3,
 InpRC10Rules:33,InpRC9Rules:7,InpRC8Rules:3,InpRC7Rules:7,InpRC2Rules:89824259,observedThrough:'2026-12-17',
 diagnosticSeen:'2026-12-18',holdoutFrom:'2026-12-19',holdoutExclusive:'2026-12-24',qualified,screen:top.screen,
 eligible:ordered.filter(x=>x.goal==='YES').map(x=>x.name),highestNet:{name:best.name,net:+best.net26},
 method:'Rank by PF within goal, then screen, then positive net change, then all variants. Tester only. Session drift blocks promotion.'};
const lock='Day/Locked.json',content=JSON.stringify(selection,null,2)+'\n';
if(fs.existsSync(lock))assert.equal(fs.readFileSync(lock,'utf8'),content);
fs.writeFileSync('Selection.json',content);
const f=(v,p=2)=>v===''?'—':(+v).toLocaleString('vi-VN',{minimumFractionDigits:p,maximumFractionDigits:p});
const pf=v=>f(v,4),delta=v=>(+v>0?'+':'')+f(v);
const get=(a,n,from)=>a.find(r=>r.name===n&&r.from===from);
const l=[],say=(...s)=>l.push(...s,'');
const table=(head,a)=>say('| '+head.join(' | ')+' |','|---|'+'---:|'.repeat(head.length-1),...a.map(r=>'| '+r.join(' | ')+' |'));
say('# SP500ema 1.095 · RC14 · US500m M1',
 '', '**Chỉ dùng trong Strategy Tester.** '+name+' được chọn để kiểm tra riêng. '+(qualified?'Đạt điều kiện số học.':'Chưa có cấu hình đạt đủ các điều kiện.')+' Giữ nguyên bản demo. [Bảng tương tác](Report.html) · [Đối chiếu lịch khớp](Replay.md) · [Kiểm chứng sau khi khóa](Day/Review.md) · [Kế hoạch](Forward.md)');
if(fs.existsSync('Day/Runs.csv')){
 const d=get(read('Day/Runs'),name,'2026.12.19');
 say('**Kỳ giữ riêng 19–23/12** · '+name+' có '+d.W+'/'+d.N+' lệnh thắng, net **'+f(d.Net)+' USD**, PF **'+pf(d.PF)+'**. Tổng lãi '+f(d.gross)+' USD và tổng lỗ '+f(d.abs)+' USD. Xem [từng lệnh thua](Day/Review.md).');
}
say('Độ trễ mô phỏng 200 ms, vốn 10.000 USD, tối đa 10 vị thế độc lập. RC13 trong các bảng là Blend chạy lại cùng phiên. Trong năm 2026, phiên 24/12 không khớp lệnh vào thứ Sáu. Bản lưu ngày 19/12 có 443 lệnh thứ Sáu. Không so sánh trực tiếp mức PF giữa hai phiên.');
say('## So sánh cùng phiên');
table(['Cấu hình','Kỳ','Lệnh','Lệnh/ngày','Thắng %','Net USD','PF','DD %','Δ net USD'],[year,prior,'2026.12.08','2026.12.16','2024.07.01','2024.01.01'].flatMap(from=>['Trace',name].map(n=>{
 const r=get(runs,n,from),b=get(runs,'Trace',from);
 return [n==='Trace'?'RC13':n,from,r.N,f(r.perDay),f(r.WinPct),f(r.Net),pf(r.PF),pf(r.DD),delta(r.Net-b.Net)];
})));
say('Kỳ 2026 kết thúc hết 17/12. Hai lượt 08–15/12 và 16–17/12 khởi động lại EA và trùng kỳ năm. Không cộng các lượt. Chỉ 2026 dùng chế độ tick thực. Năm 2024–2025 dùng tick mô phỏng từ M1. Dấu — chỉ PF chưa xác định.');
say('## Tám cấu hình mới, xếp theo PF năm 2026');
table(['Tên','Lệnh','Net 2026','Δ net','PF 2026','Net 2025','PF 2025','PF 08–15/12','Chưa đạt'],ordered.map(r=>[r.name,r.N,f(r.net26),delta(r.net26-ref.net26),pf(r.pf26),f(r.net25),pf(r.pf25),pf(r.pf08),r.screen.replaceAll('|',', ')]));
say('Mục tiêu nghiên cứu tiếp theo là PF ≥ 2,80 và net vượt 2.192,11 USD, đồng thời vượt qua [bộ tiêu chí](README.md). Lịch giao dịch thay đổi khiến mốc net tuyệt đối chỉ còn giá trị tham chiếu. Control tắt các quy tắc mới, được kiểm tra khớp từng vị thế với RC13.');
say('## Kiểm tra độ bền của '+name);
const fee=read('FeeSensitivity'),res=read('Resampling'),c=read('Concentration'),weak=read('StressSummary');
const sept=read('MonthlyDelta').find(x=>x.name===name&&x.period==='2026-09'&&x.from===year);
const risk=get(c,name,year);
say('So với RC13 chạy lại, chênh lệch net là '+delta(top.net26-ref.net26)+' USD. Riêng tháng 9 đóng góp '+delta(sept.delta)+' USD. Bỏ tháng 9 còn '+delta(sept.deltaExcludingMonth)+' USD. Bỏ ba ngày có mức cải thiện cao nhất trong năm còn '+delta(risk.withoutBest3)+' USD. Với 0,05 USD chi phí bổ sung mỗi lệnh, PF năm 2026 còn '+pf(get(fee.filter(x=>+x.extraUSD===0.05),name,year).PF)+'. [Đóng góp theo tháng](MonthlyDelta.csv) · [Đóng góp theo ngày](DailyDrivers.csv)');
table(['Năm','Δ net','Δ bỏ 3 ngày tốt nhất','PF thêm 0,05 USD/lệnh','Δ net P5 đến P95','Net 20 ngày yếu nhất','Nhóm yếu nhất'],[year,prior].map(from=>{
 const a=get(c,name,from),s=get(res.filter(x=>x.block==='20'),name,from),w=get(weak,name,from);
 return [from.slice(0,4),delta(a.deltaNet),delta(a.withoutBest3),pf(get(fee.filter(x=>+x.extraUSD===0.05),name,from).PF),delta(s.deltaNetP5)+' đến '+delta(s.deltaNetP95),f(w.net),w.worstGroup];
}));
say('Loại ba ngày đóng góp nhiều nhất vào phần tăng net ở cả hai sổ lệnh. Lấy mẫu ghép cặp 10.000 lần theo khối 20 ngày có lệnh. Phân vị mô tả độ nhạy trên lịch sử đã dùng. Giả định chi phí chỉ trừ thêm trên sổ lệnh, giữ nguyên khối lượng và giá khớp.');
for(const from of [year,prior]){
 say('## Setup '+from.slice(0,4)+' · '+name);
 const extract=lanes.filter(x=>x.from===from&&x.mode==='exclusive');
 const part=extract.filter(x=>x.name===name&&(x.side==='ALL'||['E01SELL','E04BUY','SWEEPSELL'].includes(x.group+x.side)));
 table(['Tín hiệu','Lệnh','Net RC13','Net RC14','Δ net','PF RC13','PF RC14'],part.map(x=>{
  const b=extract.find(r=>r.name==='Trace'&&r.group===x.group&&r.side===x.side);
  return [x.group+(x.side==='ALL'?'':' '+x.side),x.N,f(b.Net),f(x.Net),delta(x.Net-b.Net),pf(b.PF),pf(x.PF)];
 }));
}
say('COMBINED gom các lệnh trùng nhiều tín hiệu. Các dòng BUY và SELL là phần chi tiết đã nằm trong tổng setup. [Chi tiết lệnh thay đổi](EntryChanges.csv) · [Toàn bộ tín hiệu](Lanes.csv) · [Các kỳ](Periods.csv) · [Kiểm thử](Validation.txt)');
fs.writeFileSync('Results.md',l.join('\n'));
console.log(selection);
