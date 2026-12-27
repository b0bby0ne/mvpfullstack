import fs from 'node:fs';
import {fileURLToPath} from 'node:url';
process.chdir(fileURLToPath(new URL('../../tests/RC6/',import.meta.url)));
const db={};
for(const table of ['Runs','Lanes','Screen','Quarters','WindowSummary']){
 const [header,...data]=fs.readFileSync(table+'.csv','utf8').trim().split(/\r?\n/);
 const keys=header.split(',');
 db[table]=data.map(row=>Object.fromEntries(row.split(',').map((x,i)=>[keys[i],x])));
}
const labels={Trace:'RC5 · JointWide',Chase:'PB23 + PB200 · Giới hạn giá mua',
 Stall:'PB23 + PB200 · Thoát sau 5 phút nếu yếu',Lock:'PB23 + PB200 · Hòa vốn từ 0,75 ATR',
 Guard:'PB23 + E04 · Giới hạn SL',Slope:'PB23 + E04 · Giới hạn độ dốc'};
const notes={Trace:labels.Trace};
for(const x of db.Screen)notes[x.name]=labels[x.name]??[[8388608,'Chase'],[16777216,'Stall'],[33554432,'Lock'],[67108864,'Guard'],[134217728,'Slope']].filter(([flag])=>+x.flags&flag).map(([,s])=>s).join(' + ');
for(const x of db.Screen)if(!notes[x.name])throw Error('Missing profile '+x.name);
function render(){
 const el=id=>document.getElementById(id);
 const num=(x,d=2)=>x===''||x==null?'—':(+x).toLocaleString('vi-VN',{minimumFractionDigits:d,maximumFractionDigits:d});
 const delta=(x,y,d=2)=>x===''||y===''?'—':((+x>+y?'+':'')+num(x-y,d));
 const cls=n=>n>0?'pos':n<0?'neg':'';
 const period=el('period').value,group=el('group').value,side=el('side').value,mode=el('mode').value;
 el('side').disabled=group==='ALL';
 el('mode').disabled=group==='ALL'||group==='COMBINED';
 if(group==='COMBINED')el('mode').value='exclusive';
 const list=(group==='ALL'?db.Runs:db.Lanes.filter(x=>x.mode===(group==='COMBINED'?'exclusive':mode)&&x.group===group&&x.side===side)).filter(x=>x.from===period);
 const main=db.Screen.find(x=>x.name==='Trace');
 const metric=(x,ref,d=2)=>'<td class="'+cls(x-ref)+'">'+num(x,d)+'</td>';
 el('overview').innerHTML=Object.keys(notes).map(name=>{
   const x=db.Screen.find(y=>y.name===name);
   return '<tr class="'+(name==='Trace'?'base':'')+'"><th>'+name+'<small>'+notes[name]+'</small></th>'+
      metric(x.pf25,main.pf25,4)+metric(x.pf26,main.pf26,4)+metric(x.net26,main.net26)+
      metric(x.pairPF,main.pairPF,4)+metric(x.pairNet,main.pairNet)+metric(x.pfDec,main.pfDec,4)+metric(x.netDec,main.netDec)+
      '<td>'+x.betterQuarters+'/10</td><td>'+(name==='Trace'?'Đối chứng':x.screen==='PASS'?'Đạt':'Chưa đạt')+
      '</td><td>'+(x.goal==='YES'?'Đạt':'Chưa đạt')+'</td></tr>';
 }).join('');
 const base=list.find(x=>x.name==='Trace');
 let html='';
 for(const [name,title] of Object.entries(notes)){
  const a=list.find(x=>x.name===name);if(!a)continue;
  const dd=group==='ALL'?num(a.DD,4)+'%':'—';
  html+='<tr class="'+(name==='Trace'?'base':'')+'"><th>'+name+'<small>'+title+'</small></th><td>'+num(a.N,0)+'</td><td>'+num(a.WinPct)+'</td><td>'+num(a.PF,4)+'</td><td>'+delta(a.PF,base.PF,4)+'</td><td class="'+cls(a.Net)+'">'+num(a.Net)+'</td><td class="'+cls(a.Net-base.Net)+'">'+delta(a.Net,base.Net)+'</td><td>'+dd+'</td><td>'+num(a.meanWin)+'</td><td>'+num(a.meanLoss)+'</td><td>'+num(a.netWithoutBest)+'</td></tr>';
 }
 el('results').innerHTML=html;
 const all=db.Quarters.filter(a=>['2024.07.01','2025.01.01','2026.01.01'].includes(a.from));
 let heat='';
 for(const name of Object.keys(notes)){
  const series=all.filter(x=>x.name===name);if(!series.length)continue;
  heat+='<tr><th>'+name+'</th>';
  for(const x of series){
   const ref=all.find(y=>y.name==='Trace'&&y.q===x.q);
   const diff=+x.Net-ref.Net;
   heat+='<td class="'+cls(name==='Trace'?x.Net:diff)+'" title="Net '+num(x.Net)+' USD · PF '+num(x.PF,4)+'">'+(name==='Trace'?num(x.Net):delta(x.Net,ref.Net))+'</td>';
  }
  heat+='</tr>';
 }
 el('heat').innerHTML=heat;
 const summary=db.WindowSummary.filter(x=>x.from===el('windowPeriod').value);
 const ref=summary.find(x=>x.name==='Trace');
 el('windows').innerHTML=Object.keys(notes).map(name=>{
  const x=summary.find(v=>v.name===name);
  return '<tr class="'+(name==='Trace'?'base':'')+'"><th>'+name+'</th><td>'+x.total+'</td>'+
   metric(x.positive,ref.positive,0)+metric(x.above15,ref.above15,0)+
   '<td>'+x.better+'</td><td>'+x.worse+'</td>'+metric(x.lowestNet,ref.lowestNet)+
   '<td>'+x.start+' – '+x.end+'</td></tr>';
 }).join('');
}
const tests=['Continuous','Holdout'].flatMap((key,i)=>{
 if(!fs.existsSync(key+'/Runs.csv'))return [];
 const [h,...rows]=fs.readFileSync(key+'/Runs.csv','utf8').trim().split(/\r?\n/);
 return rows.map(row=>{
  const fields=row.split(','),x=Object.fromEntries(h.split(',').map((k,j)=>[k,fields[j]]));
  const num=(v,d)=>Number(v).toLocaleString('vi-VN',{minimumFractionDigits:d,maximumFractionDigits:d});
  return '<tr><th>'+x.name+'</th><td>'+(i?'16–17/12':'01/01–17/12')+'</td><td>'+x.N+'</td><td>'+num(x.perDay,2)+'</td><td>'+num(x.PF,4)+'</td><td class="'+(+x.Net<0?'neg':'pos')+'">'+num(x.Net,2)+'</td><td>'+num(x.DD,4)+'%</td></tr>';
 });
});
const html=`<!DOCTYPE html>
<html lang="vi"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>SP500ema · So sánh RC6</title>
<style>
*{box-sizing:border-box}body{margin:0;background:#f1f5f8;color:#112a41;font:15px/1.5 system-ui,sans-serif}
main{max-width:1340px;margin:auto;padding:32px 3%}header{background:#102e42;color:white;border-bottom:4px solid #12bda2}header main{padding-block:26px}
h1{margin:4px 0;font-size:clamp(24px,4vw,38px);letter-spacing:-1px}h2{margin:28px 0 8px;font-size:20px}p{margin:8px 0 15px}
b{color:#7cead5;letter-spacing:1.5px;font-size:12px}.filters{display:flex;gap:14px;flex-wrap:wrap;margin-bottom:18px}
label{display:grid;gap:5px;font-size:13px;color:#416176}select{padding:9px 14px;border-radius:7px;border:1px solid #b7cbd7;background:white;color:#102e42;font:inherit}
section{overflow:auto;background:white;border:1px solid #d2dfe5;border-radius:10px}table{border-collapse:collapse;width:100%;font-variant-numeric:tabular-nums;white-space:nowrap;font-size:13px}
th,td{border-bottom:1px solid #e4edf1;padding:10px;text-align:right}th:first-child{text-align:left;position:sticky;left:0;background:white}thead th,thead th:first-child{background:#24465a;color:#fff;font-weight:550}
small{display:block;font-size:11px;font-weight:400;color:#455d70}.base td,.base th:first-child{background:#e3eff9;font-weight:650}
.pos{color:#006553;background:#e4f7f0}.neg{color:#a4342b;background:#fff1ee}tr:hover td{box-shadow:inset 0 -2px #3fa99f}
footer{margin:16px 0;color:#445e70;font-size:13px}
</style></head><body>
<header><main><b>SP500ema &nbsp; / &nbsp; STRATEGY TESTER</b><h1>So sánh các phương án RC6</h1>US500m &nbsp; · &nbsp; M1 &nbsp; · &nbsp; 200 ms &nbsp; · &nbsp; 10.000 USD &nbsp; · &nbsp; Tối đa 10 vị thế</main></header>
<main><p><strong>Nguồn tick</strong> · Journal ghi nhận tick thật từ 01/01/2026. Các kỳ 2024–2025 dùng tick mô phỏng từ nến M1. Hai kỳ 2026 dùng chế độ dựa trên tick thật.</p>
${tests.length?'<h2>Kiểm tra sau khi cố định cấu hình</h2><section><table><thead><tr><th>Cấu hình</th><th>Kỳ 2026</th><th>Lệnh</th><th>Lệnh/ngày</th><th>PF</th><th>Net USD</th><th>DD equity</th></tr></thead><tbody>'+tests.join('')+'</tbody></table></section><footer>Kỳ liên tục gồm cả dữ liệu dùng tinh chỉnh. Chỉ hai ngày 16–17/12 được giữ riêng. Trong 16 lệnh của mỗi bản không có tín hiệu BUY thuộc hai nhóm đã sửa.</footer>':''}
<h2>Toàn EA qua các kỳ</h2>
<section><table><thead><tr><th>Phương án</th><th>PF 2025</th><th>PF kỳ chính</th><th>Net kỳ chính</th><th>PF BUY hai EMA</th><th>Net BUY hai EMA</th><th>PF 08–15/12</th><th>Net 08–15/12</th><th>Quý cải thiện</th><th>Sàng lọc</th><th>Mục tiêu RC6</th></tr></thead><tbody id="overview"></tbody></table></section>
<footer>Kỳ chính từ 01/01 đến hết 07/12/2026. BUY hai EMA chỉ tính lệnh có đúng PB23 và PB200. Màu xanh và đỏ chỉ các giá trị cao và thấp hơn RC5 JointWide. Net tính bằng USD. RC6 yêu cầu giữ tiêu chí RC5, PF kỳ chính ≥ 1,90, net kỳ chính &gt; 1.660,55, PF 2025 &gt; 1,1461, PF BUY hai EMA ≥ 1,50 với net dương và không có nhóm gộp nào có PF tính được dưới 1,50. Xem <a href="README.md">cách sàng lọc</a>.</footer>
<h2>Tra cứu từng nhóm lệnh</h2>
<div class="filters">
<label>Kỳ kiểm thử<select id="period"><option value="2026.12.08">08–15/12/2026 · Chẩn đoán</option><option value="2026.01.01">01/01–07/12/2026</option><option value="2025.01.01">Năm 2025</option><option value="2024.07.01">Nửa cuối 2024</option><option value="2024.01.01">Nửa đầu 2024 · Mẫu nhỏ</option></select></label>
<label>Setup<select id="group"><option value="ALL">Toàn EA</option><option value="COMBINED">Tín hiệu trùng</option>${['PB23','PB200','E01','E02','E03','E04','E05','E06','E07','SWEEP'].map(n=>'<option>'+n+'</option>').join('')}</select></label>
<label>Chiều<select id="side"><option value="ALL">Hai chiều</option><option>SELL</option><option>BUY</option></select></label>
<label>Cách tính<select id="mode"><option value="exclusive">Tín hiệu thuần</option><option value="contains">Gồm tín hiệu trùng</option></select></label></div>
<section><table><thead><tr><th>Phương án</th><th>Lệnh</th><th>Thắng %</th><th>PF</th><th>Δ PF</th><th>Net USD</th><th>Δ Net</th><th>DD equity</th><th>Lãi TB</th><th>Lỗ TB</th><th>Bỏ lệnh tốt nhất</th></tr></thead><tbody id="results"></tbody></table></section>
<footer>Δ là thay đổi so với đối chứng cùng kỳ. DD chỉ có cho toàn EA. PF để trống khi không có lỗ gộp. Lỗ trung bình hiển thị trị tuyệt đối. Cột cuối là net USD sau khi trừ lệnh lãi lớn nhất. Các hàng có ít lệnh cần thêm dữ liệu.</footer>
<h2>Độ ổn định trong từng khoảng 20 ngày có lệnh</h2>
<div class="filters"><label>Kỳ kiểm tra<select id="windowPeriod"><option value="2026.01.01">01/01–07/12/2026</option><option value="2025.01.01">Năm 2025</option></select></label></div>
<section><table><thead><tr><th>Phương án</th><th>Số khoảng</th><th>Net dương</th><th>PF ≥ 1,50</th><th>Net cao hơn RC5</th><th>Net thấp hơn RC5</th><th>Net thấp nhất</th><th>Khoảng yếu nhất</th></tr></thead><tbody id="windows"></tbody></table></section>
<footer>Mỗi khoảng gồm 20 ngày liên tiếp trong danh sách ngày có lệnh mở của ít nhất một cấu hình. Trượt từng ngày, dùng cùng mốc cho mọi cấu hình. Các khoảng chồng lấn, chỉ dùng để kiểm tra độ ổn định trên lịch sử.</footer>
<h2>Đóng góp theo quý của toàn EA</h2>
<p>Hàng Trace ghi net đối chứng. Các hàng còn lại ghi chênh lệch net theo USD. Bảng này cố định cho 10 quý dùng tinh chỉnh.</p>
<section><table><thead><tr><th>Quý mở lệnh</th>${db.Quarters.filter(x=>x.name==='Trace'&&['2024.07.01','2025.01.01','2026.01.01'].includes(x.from)).map(x=>'<th>'+x.q+'</th>').join('')}</tr></thead><tbody id="heat"></tbody></table></section>
<footer>Quý 4/2026 tính đến hết 07/12. Tất cả các kỳ là kiểm thử lịch sử. Kỳ 08–15/12 đã được dùng để định hướng RC6. Hiệu suất demo cần được đo riêng.</footer></main>
<script>const db=${JSON.stringify(db).replaceAll('<','\\u003c')},notes=${JSON.stringify(notes)}; ${render.toString()}
document.querySelectorAll('select').forEach(x=>x.addEventListener('change',render));render();</script></body></html>`;
fs.writeFileSync('Report.html',html);
