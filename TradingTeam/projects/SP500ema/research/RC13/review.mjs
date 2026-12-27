import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const saved=fs.readFileSync('Day/Locked.json','utf8');
assert.equal(saved,fs.readFileSync('Selection.json','utf8'));
const selection=JSON.parse(saved);
const day=read('Day/Runs'),positions=read('Day/Positions');
const prior=read('../RC12/Runs').filter(r=>r.name==='Soft');
const replay=read('Runs').filter(r=>r.name==='Trace');
const shown=read('Day/Sources');
const t=(h,a)=>[h,h.map(()=> '---'),...a].map(r=>'| '+r.join(' | ')+' |').join('\n');
const money=x=>(+x).toFixed(2);
const pf=x=>x===''?'—':(+x).toFixed(4);
const n=x=>x==='Trace'?'RC12 Soft':'RC13 '+x;
assert.equal(day.length,2);
assert.deepEqual(day.map(x=>x.name).sort(),[selection.name,'Trace'].sort());
for(const row of day){
 assert.equal(row.from,'2026.12.18');
 assert.equal(+row.days,1);
 assert.equal(+row.delay,200);
 assert.equal(+row.rc13,row.name==='Trace'?0:selection.InpRC13Rules);
 assert.equal(+row.N,positions.filter(p=>p.name===row.name).length);
 assert(positions.filter(p=>p.name===row.name).every(p=>p.time.startsWith('2026-12-18')));
 const src=shown.find(x=>x.name===row.name);
 assert.equal(src.source,'real_tick_mode');assert.equal(src.toExclusive,'2026.12.19');
 const group=row.name==='Trace'?'Base':'Rules';
 const cfg=(key,f,to)=>fs.readFileSync('../../build/'+key+'-'+group+'-'+f+'-'+to+'-'+row.name+'.ini','utf16le')
  .replace(/^FromDate=.*$/m,'').replace(/^ToDate=.*$/m,'');
 assert.equal(cfg('Day13','2026.12.18','2026.12.19'),cfg('RC13','2026.01.01','2026.12.18'));
}
const sortKey=r=>[r.time,r.group,r.side,r.net].join('|');
const ledger=key=>positions.filter(x=>x.name===key).map(sortKey).sort();
const same=JSON.stringify(ledger('Trace'))===JSON.stringify(ledger(selection.name));
fs.writeFileSync('Day/Review.md',`# Kiểm chứng riêng ngày 18/12/2026

Đã lưu [lựa chọn](Locked.json) trước hai lượt Strategy Tester. Ngày này nằm sau kỳ phát triển kết thúc 17/12 và trước kỳ forward dự kiến 19/12. Khởi động lại trên US500m M1 với 10.000 USD, độ trễ 200 ms và cùng preset. MT5 báo một ngày hợp lệ cho mỗi lượt ở chế độ tick thực.

${t(['Cấu hình','Lệnh','Thắng','Thua','Net USD','PF','DD %','Đỉnh vị thế'],day.map(r=>[n(r.name),r.N,r.W,r.L,money(r.Net),pf(r.PF),r.DD,r.peak]))}

${same?'Hai sổ lệnh khớp theo thời gian mở, chiều, tổ hợp và net. Ngày này chưa phân biệt được hai cấu hình.':'Có khác biệt về lệnh hoặc net giữa hai phiên bản.'} Một ngày chưa đủ để kết luận về độ ổn định. Không tính chung với kỳ phát triển. Dấu — biểu thị không có lỗ để tính PF.

## Vị thế của ứng viên

${t(['Giờ máy chủ','Setup','Chiều','Net USD'],positions.filter(x=>x.name===selection.name).map(x=>[x.time.slice(11),x.group,x.side,money(x.net)]))}

[Chi tiết vị thế](Positions.csv) · [Nguồn dữ liệu](Sources.csv) · [Kết quả chính](../Results.md)
`);
const diffs=fs.existsSync('ReplayDifferences.csv')?read('ReplayDifferences'):[];
assert.equal(replay.length,6);
fs.writeFileSync('Replay.md',`# Đối chiếu RC12 Soft giữa hai phiên Tester

Chạy lại cả sáu kỳ với EA 1.093 và cùng thông số. Phiên 18/12 khớp từng bản ghi với bản lưu RC12. Dùng lượt chạy lại ngày 19/12 làm chuẩn cho RC13. Đối chiếu ${replay.reduce((s,r)=>s+Number(r.N),0)} vị thế theo kỳ, mã, ngày giờ, chiều và tổ hợp. Có ${diffs.length} bản ghi khác net. Không gán phần chênh lệch này cho quy tắc RC13.

${t(['Bắt đầu','Lệnh','Net lưu RC12','Net chạy lại','Chênh lệch','PF cũ','PF mới'],replay.map(r=>{
 const b=prior.find(x=>x.from===r.from);
 assert.equal(b.N,r.N);
 return [r.from,r.N,money(b.Net),money(r.Net),money(r.Net-b.Net),pf(b.PF),pf(r.PF)];
}))}

${diffs.length?'[Các vị thế khác net](ReplayDifferences.csv)':''} Hai kỳ tháng 12 trùng kỳ liên tục. Không cộng các dòng để tính tổng hiệu suất.
`);
console.log('Verified locked configuration, separate test day and six controls. Same day ledger:',same);
