import fs from 'node:fs';
import assert from 'node:assert/strict';
import {read} from './compare.mjs';
const current=read('Positions').filter(x=>x.name==='Trace');
const past=read('../RC13/Positions').filter(x=>x.name==='Blend');
const fails=read('ClosedSession').filter(x=>x.name==='Trace'&&x.action==='market');
const y='2026.01.01';
const net=a=>a.reduce((s,x)=>s+Math.round(+x.net*100),0)/100;
const dates=x=>new Date(x.time+'Z').getUTCDay();
const key=x=>[x.time.slice(0,16),x.side,x.group].join('|');
const rows=[],proxy=[];
function save(file,a){
 const keys=Object.keys(a[0]);
 fs.writeFileSync(file+'.csv',[keys.join(','),...a.map(x=>keys.map(k=>x[k]).join(','))].join('\n')+'\n');
}
const sources=[['current',current,read('Paths')],['archive',past,read('../RC13/Paths')]];
for(const {FromServerDate:from} of read('Periods')){
 const before=past.filter(x=>x.from===from),after=current.filter(x=>x.from===from);
 const diff=read('ReplayDifferences').filter(x=>x.from===from);
 assert.equal(net(after),+(net(before)+net(diff.map(d=>({net:d.delta})))).toFixed(2));
 for(let w=0;w<7;w++){
  const a=before.filter(x=>dates(x)===w),b=after.filter(x=>dates(x)===w);
  const same=new Set(a.map(key));
  rows.push({from,w,archive:a.length,now:b.length,common:b.filter(x=>same.has(key(x))).length,archiveNet:net(a),nowNet:net(b),
   rejected:fails.filter(x=>x.from===from&&+x.weekday===w).reduce((s,x)=>s+Number(x.n),0)});
 }
 if(!['2025.01.01',y].includes(from))continue;
 for(const [source,ledger,paths] of sources){
  const p=new Map(paths.filter(x=>x.from===from).map(x=>[key({...x,time:x.serverTime}),x]));
  const sell=ledger.filter(x=>x.from===from&&x.group==='E01'&&x.side==='SELL');
  const joined=sell.filter(x=>p.has(key(x)));
  for(const gap of [0.65,0.75,0.85]){
   const cut=joined.filter(x=>{
    const bar=p.get(key(x));
    return +bar.slopeATR> -0.10 && -bar.ema23GapATR>=gap;
   });
   const fri=cut.filter(x=>dates(x)===5);
   proxy.push({from,source,gap,sells:sell.length,matched:joined.length,excluded:cut.length,excludedNet:net(cut),fri:fri.length,friNet:net(fri)});
  }
 }
}
save('Weekday',rows);save('LateProxy',proxy);
const detail=rows.filter(r=>r.from===y);
const fri=detail.find(x=>x.w===5);
const n=a=>a.toFixed(2);
fs.writeFileSync('Replay.md',[
 '# Đối chiếu RC13 Blend giữa hai phiên MT5',
 '',
 'Cùng bản 1.094 và cùng tham số giao dịch. Trace bật nhật ký đường đi của giá. Control là 1.095 tắt quy tắc mới. Hai bản này phải khớp từng lệnh trong sáu kỳ chạy cùng phiên ngày 24/12. Bản lưu từ 19/12 có lịch khớp khác.',
 '',
 'Từ đầu năm đến hết 17/12/2026, số lệnh mở vào thứ Sáu thay đổi từ '+fri.archive+' xuống '+fri.now+'. Tester ghi '+fri.rejected+' yêu cầu market bị từ chối vào thứ Sáu do Market closed. Một tín hiệu có thể phát sinh nhiều yêu cầu. Việc sửa dừng lỗ cũng có thể bị từ chối. Chưa xác minh nguyên nhân thay đổi lịch.',
 '',
 '| Ngày máy chủ | Lệnh lưu | Lệnh chạy lại | Trùng | Net lưu | Net chạy lại | Yêu cầu bị từ chối |',
 '|---|---:|---:|---:|---:|---:|---:|',
 ...detail.map(r=>'| '+[['CN','T2','T3','T4','T5','T6','T7'][r.w],r.archive,r.now,r.common,n(r.archiveNet),n(r.nowNet),r.rejected].join(' | ')+' |'),
 '',
 'Khớp theo phút mở, chiều và tổ hợp. Đối chiếu [theo ngày trong tuần](Weekday.csv), [theo lệnh](ReplayDifferences.csv) và [yêu cầu bị từ chối](ClosedSession.csv). Các kỳ tháng 12 trùng một phần kỳ năm.',
 '',
 '## Kiểm tra độ nhạy của Late',
 '',
 'Ước tính tĩnh từ giá khớp và EMA23 của nhật ký Trace. Lần chạy thực dùng bid lúc phát tín hiệu. Với bản lưu 19/12, ghép lệnh Blend với bối cảnh của RC12 Soft theo phút, chiều và tổ hợp. Chỉ tính các dòng ghép được. Cột net cho biết tổng lãi lỗ của các lệnh có khả năng bị loại. Giá trị âm có lợi cho giả thuyết lọc. Phép tính này bỏ qua các lệnh thay thế, thời gian chờ và thay đổi khối lượng.',
 '',
 '| Năm | Nguồn | ATR | Khớp / E01 SELL | Lệnh lọc | Net nhóm lọc | Riêng T6 |',
 '|---|---|---:|---:|---:|---:|---:|',
 ...proxy.map(x=>'| '+[x.from.slice(0,4),x.source,x.gap,x.matched+' / '+x.sells,x.excluded,n(x.excludedNet),n(x.friNet)].join(' | ')+' |'),
 '',
 'Cần chạy lại khi lịch giao dịch trở về bình thường. Không dùng chênh lệch giữa hai phiên để đánh giá cải thiện của RC14.'
].join('\n')+'\n');
