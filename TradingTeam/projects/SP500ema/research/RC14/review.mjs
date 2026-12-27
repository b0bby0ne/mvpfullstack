import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const raw=fs.readFileSync('Day/Locked.json','utf8');
assert.equal(raw,fs.readFileSync('Selection.json','utf8'));
const {name,InpRC14Rules}=JSON.parse(raw);
const runs=read('Day/Runs'),positions=fs.existsSync('Day/Positions.csv')?read('Day/Positions'):[];
const sources=read('Day/Sources');
assert.equal(sources.length,4);assert.equal(runs.length,4);
const info=['# Kiểm tra sau khi khóa cấu hình '+name,'',
 'Ngày 18/12 đã được xem trước khi thiết kế quy tắc. Kỳ 19–23/12 được giữ riêng đến sau khi [khóa lựa chọn](Locked.json). Đây là kiểm tra trên lịch sử bằng Strategy Tester, 200 ms. Mỗi kỳ khởi động độc lập. Thời gian theo máy chủ.',
 '', '| Kỳ | Bản | Lệnh | Thắng | Net USD | PF | DD % |',
 '|---|---|---:|---:|---:|---:|---:|'];
const f=(x,p=2)=>x===''?'—':(+x).toFixed(p);
for(const from of ['2026.12.18','2026.12.19']){
 for(const n of ['Trace',name]){
  const r=runs.find(x=>x.from===from&&x.name===n),s=sources.find(x=>x.from===from&&x.name===n);
  assert.equal(s.toExclusive,from.endsWith('18')?'2026.12.19':'2026.12.24');
  assert(s.metricsServerTime.startsWith(from.endsWith('18')?'2026.12.18':'2026.12.23'),s.metricsServerTime);
  assert.equal(r.version,n==='Trace'?'1.094':'1.095');
  assert.equal(+r.rc14,n==='Trace'?0:InpRC14Rules);
  assert.equal(+r.delay,200);assert(+r.peak<=10);
  const a=positions.filter(x=>x.from===from&&x.name===n);
  assert.equal(a.length,+r.N);
  assert.equal(a.reduce((sum,x)=>sum+Math.round(100*x.net),0),Math.round(r.Net*100));
  info.push('| '+[from.endsWith('18')?'18/12':'19–23/12',n==='Trace'?'RC13 Blend':n,r.N,r.W,f(r.Net),f(r.PF,4),f(r.DD,4)].join(' | ')+' |');
 }
}
const a=runs.find(x=>x.name===name&&x.from.endsWith('19')),b=runs.find(x=>x.name==='Trace'&&x.from.endsWith('19'));
if(runs.filter(x=>x.from.endsWith('18')).every(x=>+x.N===0))info.push('','Ngày 18/12 không khớp lệnh ở cả hai bản. Không thể kết luận hai lệnh E01 SELL thua trước đây đã được xử lý.');
const entries=n=>positions.filter(x=>x.name===n&&x.from.endsWith('19')).map(({name,...x})=>x);
const equal=JSON.stringify(entries(name))===JSON.stringify(entries('Trace'));
info.push('','Chênh lệch net 19–23/12 là '+f(a.Net-b.Net)+' USD. '+(equal?'Hai sổ lệnh trùng nhau. Kỳ này chưa phân biệt được hai cấu hình.':'Mẫu ngắn, cần thêm dữ liệu.')+' Dấu — chỉ PF chưa xác định do không có lỗ hoặc không có lệnh.','',
 '[Kết quả](Runs.csv) · [Nguồn](Sources.csv)'+(positions.length?' · [Vị thế](Positions.csv)':'')+' · [Kỳ tiếp theo](../Forward.md)');
const parts=read('Day/Lanes').filter(x=>x.from===a.from&&x.name===name&&x.mode==='exclusive'&&x.side!=='ALL'&&+x.N>0);
assert.equal(parts.reduce((s,x)=>s+Math.round(100*x.Net),0),Math.round(100*a.Net));
info.push('','## Từng tín hiệu trong kỳ giữ riêng','',
 '| Setup | Lệnh | Thắng | Thua | Lãi gộp | Lỗ gộp | Net USD | PF |','|---|---:|---:|---:|---:|---:|---:|---:|',
 ...parts.map(x=>'| '+[x.group+' '+x.side,x.N,x.W,x.L,f(x.gross),f(x.abs),f(x.Net),f(x.PF,4)].join(' | ')+' |'),
 '', 'Tổng lãi '+f(a.gross)+' USD, tổng lỗ '+f(a.abs)+' USD. Lãi trung bình '+f(a.meanWin)+' USD mỗi lệnh thắng, lỗ trung bình '+f(a.meanLoss)+' USD mỗi lệnh thua.');
const losses=read('Day/Paths').filter(x=>x.from===a.from&&+x.net<0);
if(equal&&losses.length){
 assert.equal(losses.length,+a.L);
 info.push('','## Các lệnh thua trùng nhau ở hai bản','',
  '| Mở theo giờ máy chủ | Setup | Net USD | Mức đi thuận tối đa / ATR | Số vị thế khi mở |',
  '|---|---|---:|---:|---:|',
  ...losses.map(x=>'| '+[x.serverTime.replace('T',' '),x.group+' '+x.side,f(x.net),f(x.mfeATR,3),x.concurrent].join(' | ')+' |'),
  '', 'Mức đi thuận tính từ dữ liệu Trace. Cả '+losses.filter(x=>+x.mfeATR<1).length+' trong '+losses.length+' lệnh thua đi thuận dưới 1 ATR trước khi đóng. [Đường đi của từng vị thế](Paths.csv).');
}
fs.writeFileSync('Day/Review.md',info.join('\n')+'\n');
console.log('Locked profile and four separate tests verified, positions:',positions.length);
