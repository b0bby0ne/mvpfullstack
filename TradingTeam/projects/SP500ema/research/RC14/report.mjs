import fs from 'node:fs';
import {read} from './compare.mjs';
const {name,qualified}=JSON.parse(fs.readFileSync('Selection.json'));
const holdout=fs.existsSync('Day/Runs.csv')?read('Day/Runs').filter(r=>r.from==='2026.12.19'):[];
const profiles=[name,...read('Screen').map(x=>x.name).filter(x=>x!=='Trace'&&x!==name)];
const periods={'2026.01.01':'01/01 – 17/12/2026 · Liên tục','2026.12.08':'08 – 15/12/2026 · Chạy riêng','2026.12.16':'16 – 17/12/2026 · Chạy riêng','2025.01.01':'2025 · Tick mô phỏng','2024.07.01':'Nửa cuối 2024 · Tick mô phỏng','2024.01.01':'Nửa đầu 2024 · Tick mô phỏng'};
const opts=o=>Object.entries(o).map(([v,t])=>`<option value="${v}">${t}</option>`).join('');
function render(){
 const id=k=>document.getElementById(k);
 const from=id('period').value,side=id('side').value,mode=id('mode').value;
 const pick=id('profile').value;
 id('title').textContent='SP500ema · RC14 '+pick;
 id('laneTitle').textContent='Hiệu quả theo setup · '+pick+' và RC13';
 const fmt=(v,n=2)=>v===''?'—':(+v).toLocaleString('vi-VN',{minimumFractionDigits:n,maximumFractionDigits:n});
 const delta=v=>'<b class="'+(v>=0?'pos':'neg')+'">'+(v>0?'+':'')+fmt(v)+'</b>';
 const table=(h,rows)=>'<table><thead><tr>'+h.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+rows.map(r=>'<tr class="'+(r[0]===pick?'pick':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
 const runs=data.Runs.filter(r=>r.from===from).sort((a,b)=>+b.PF-a.PF);
 const ref=runs.find(x=>x.name==='Trace'),sel=runs.find(x=>x.name===pick);
 const money=r=>fmt(r.Net);
 id('summary').innerHTML=['Net · USD|'+money(sel),'Profit factor|'+fmt(sel.PF,4),'Drawdown · %|'+fmt(sel.DD,4),'Lệnh/ngày|'+fmt(sel.perDay)].map(x=>x.split('|')).map(([t,v])=>'<div>'+t+'<strong>'+v+'</strong></div>').join('');
 id('runs').innerHTML=table(['Cấu hình','Lệnh','Thắng %','Net USD','Δ net','PF','DD %','Lỗ ≥ 10 USD','Tổng lỗ nhóm này'],runs.map(r=>{
 const t=data.TailLoss.find(x=>x.from===from&&x.group==='ALL'&&x.name===r.name);
 return [r.name==='Trace'?'RC13':r.name,r.N,fmt(r.WinPct),money(r),delta(r.Net-ref.Net),fmt(r.PF,4),fmt(r.DD,4),t.largeN,fmt(t.largeLoss)];
 }));
 const groups=data.Lanes.filter(x=>x.from===from&&x.mode===mode&&x.side===side);
 const blocks=data.Blocks.filter(x=>x.from===from);
 const dates=[...new Set(blocks.filter(x=>x.name===pick||x.name==='Trace').map(x=>x.period))].sort();
 const series=dates.map(period=>{
  const ref=blocks.find(b=>b.name==='Trace'&&b.period===period);
  const x=blocks.find(b=>b.name===pick&&b.period===period);
  return {period,net:+(x?.net??0),baseline:+(ref?.net??0),pf:x?.PF??''};
 });
 const max=Math.max(1,...series.map(x=>Math.abs(x.net-x.baseline)));
 id('changes').innerHTML=table(['Kỳ mở lệnh','Net RC13','Net '+pick,'Δ USD','Chênh lệch so với RC13','PF '+pick],series.map(x=>{
  const v=x.net-x.baseline;
  const bar='<div class="axis"><i style="width:'+Math.abs(50*v/max)+'%;'+(v<0?'right:50%;background:#b94031':'left:50%')+'"></i></div>';
  return [x.period,fmt(x.baseline),fmt(x.net),delta(v),bar,fmt(x.pf,4)];
 }));
 const r=data.Resampling.find(x=>x.from===from&&x.name===pick&&x.block==='20');
 const same=x=>x.name===pick&&x.from===from;
 const fees=data.FeeSensitivity.filter(same);
 const cuts=data.ExcludedDays.filter(same);
 const labels={All:'Tất cả',Previous:'Bỏ 3 ngày của RC13',Current:'Bỏ 3 ngày của cấu hình này',Union:'Bỏ cả hai nhóm'};
 id('extra').hidden=!fees.length;
 id('fees').innerHTML=fees.length?table(['Chi phí thêm / lệnh','Net USD','PF','PF ≥ 2,80'],fees.map(x=>[fmt(x.extraUSD),fmt(x.net),fmt(x.PF,5),x.atTarget==='YES'?'Đạt':'Chưa đạt'])):'';
 id('days').innerHTML=cuts.length?table(['Theo ngày mở','Ngày bỏ','Lệnh','Net USD','PF','Δ net với RC13'],cuts.map(x=>[labels[x.mode],x.daysOmitted,x.N,fmt(x.net),fmt(x.PF,5),delta(+x.deltaVsBlend)])):'';
 const stress=data.StressSummary.find(x=>x.from===from&&x.name===pick);
 id('stress').hidden=!stress;
 id('stressNote').textContent=stress?'Từ '+stress.start+' đến '+stress.end+', '+pick+' có net '+fmt(stress.net)+' USD và PF '+fmt(stress.pf,4)+'. Blend cùng kỳ đạt '+fmt(stress.baseNet)+' USD. Sáu nhóm dưới đây có net thấp nhất trong giai đoạn này.':'';
 id('weak').innerHTML=stress?table(['Tín hiệu','Lệnh Blend','Lệnh '+pick,'Net Blend','Net '+pick,'Δ net','PF '+pick],data.StressDetails.filter(x=>x.from===from&&x.name===pick).slice(0,6).map(x=>[
  x.label,x.baseN,x.N,fmt(x.baseNet),fmt(x.net),delta(+x.deltaNet),fmt(x.pf,4)
 ])):'';
 id('sensitivity').textContent=r?'Khi lấy mẫu lại theo khối 20 ngày, 90% giá trị PF ở giữa nằm từ '+fmt(r.pfP5,4)+' đến '+fmt(r.pfP95,4)+'. Chênh lệch net tương ứng theo phân vị 5 và 95 là '+fmt(r.deltaNetP5)+' đến '+fmt(r.deltaNetP95)+' USD. Đây là độ nhạy trên lịch sử đã dùng để phát triển.':'Kỳ chạy ngắn. Kết quả dễ bị chi phối bởi từng lệnh.';
 id('lanes').innerHTML=table(['Setup','Lệnh RC13','Lệnh RC14','Net RC13','Net RC14','Δ net','PF RC13','PF RC14','Lỗ lớn nhất RC14'],groups.filter(x=>x.name===pick).map(r=>{
 const b=groups.find(x=>x.name==='Trace'&&x.group===r.group);
 return [r.group,b.N,r.N,money(b),money(r),delta(r.Net-b.Net),fmt(b.PF,4),fmt(r.PF,4),fmt(r.worst)];
 }));
 id('hint').textContent=mode==='contains'?'Một lệnh có thể thuộc nhiều setup. Không cộng các hàng.':'COMBINED gom các lệnh có nhiều tín hiệu. Mỗi lệnh chỉ tính một lần.';
}
fs.writeFileSync('Report.html',`<!doctype html><html lang="vi"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>SP500ema · RC14</title>
<style>
body{margin:0 auto;padding:4vw;max-width:1120px;background:#f4f6f9;font:15px/1.5 system-ui;color:#18344c}
h1{font-size:clamp(24px,4vw,38px);margin:12px 0}h2{margin:30px 0 10px;font-size:20px}
section{overflow:auto;border-radius:12px}select{padding:10px;background:white;color:inherit;border:1px solid #b0c1cf;border-radius:7px;font:inherit;margin:0 8px 12px 0}
#summary{display:grid;grid-template-columns:repeat(auto-fit,minmax(140px,1fr));gap:10px}
#summary div{padding:16px;background:#13364c;color:#dcf4fc;border-radius:10px}strong{display:block;font-size:26px;color:white}
table{border-collapse:collapse;font-variant-numeric:tabular-nums;width:100%;background:white;white-space:nowrap}
th,td{text-align:right;padding:10px;border-bottom:1px solid #e0eaf0}th{background:#dce7ee}td:first-child,th:first-child{text-align:left;position:sticky;left:0;background:inherit}thead tr{background:#dce7ee}tr{background:white}tr.pick{background:#d9f5ee}tbody tr:hover{background:#fff6d6}.pos,a{color:#006b5d}.neg{color:#ac312c}p{max-width:90ch}
.axis{width:100%;min-width:160px;height:16px;position:relative;background:linear-gradient(to right,#edf1f5 49.6%,#728999 49.6%,#728999 50.4%,#edf1f5 50.4%)}.axis i{position:absolute;top:2px;height:12px;background:#087a6c}
</style>
<body><b>US500m　/　M1　/　200 ms　/　STRATEGY TESTER</b><h1 id="title">SP500ema · RC14 ${name}</h1>
<section style="background:#fff1e5;padding:0 16px"><h2>Kỳ giữ riêng 19–23/12/2026</h2>
${holdout.map(x=>'<p><b>'+(x.name==='Trace'?'RC13 Blend':x.name)+'</b> · '+x.W+'/'+x.N+' lệnh thắng · Net '+x.Net.replace('.',',')+' USD · PF '+(x.PF||'—').replace('.',',')+'</p>').join('')}
<p><a href="Day/Review.md">Xem từng setup và từng lệnh thua</a>. Các bảng bên dưới dùng dữ liệu phát triển đến hết 17/12.</p></section>
<p><strong>Chỉ dùng để nghiên cứu.</strong> Lịch khớp lệnh của Tester đã thay đổi, đặc biệt vào thứ Sáu. So sánh với <a href="Replay.md">RC13 Blend chạy lại cùng phiên</a>. Kết quả 2026 dùng lịch sử tick. Dữ liệu 16–17/12 đã tham gia phát triển bộ lọc. Hai kỳ chạy riêng khởi động lại EA và trùng kỳ liên tục.</p>
<p>${qualified?name+' đạt mục tiêu backtest 2026.':'Chưa có cấu hình đạt đủ tiêu chí.'} Mục tiêu PF ≥ 2,80, net &gt; 2.192,11 USD và DD &lt; 0,75%. Xem <a href="Day/Review.md">ngày 18/12 và kỳ giữ riêng 19–23/12</a>. Kỳ kiểm chứng dài hạn chưa diễn ra.</p>
<select aria-label="Cấu hình" id="profile">${opts(Object.fromEntries(profiles.map(n=>[n,n===name?n+(qualified?' · Đã chọn':' · Phân tích'):n])))}</select>
<select aria-label="Kỳ kiểm thử" id="period">${opts(periods)}</select><div id="summary"></div>
<h2>So sánh 10 cấu hình chạy trong vòng này</h2><p>RC13 trong các bảng bên dưới là Blend chạy lại. Control là RC14 tắt toàn bộ quy tắc mới. Cột Δ net tính chênh lệch bằng USD so với Blend.</p><section id="runs"></section>
<h2 id="laneTitle">Hiệu quả theo setup · ${name} và RC13</h2>
<select aria-label="Cách nhóm" id="mode">${opts({exclusive:'Tách riêng tín hiệu trùng',contains:'Tính cả tín hiệu trùng'})}</select>
<select aria-label="Chiều giao dịch" id="side">${opts({ALL:'Cả hai chiều',BUY:'BUY',SELL:'SELL'})}</select>
<section id="lanes"></section><p id="hint"></p>
<h2>Chênh lệch net theo thời gian</h2><section id="changes"></section><p id="sensitivity"></p>
<div id="extra"><h2>Độ nhạy với những ngày đóng góp lớn</h2>
<p>Xếp ngày theo phần tăng net so với bản trước. Nhóm trước lấy từ 3 ngày đóng góp nhiều nhất cho RC13 khi phát triển. Loại cùng ngày ở hai sổ lệnh của phiên hiện tại.</p>
<section id="days"></section>
<h2>Độ nhạy với chi phí</h2><p>Giả định trừ thêm một khoản USD cố định cho mỗi vị thế đã đóng. Giữ nguyên điểm khớp và khối lượng. Đây là phép tính trên sổ lệnh, không phải mức phí của sàn.</p><section id="fees"></section></div>
<div id="stress"><h2>20 ngày có lệnh yếu nhất</h2><p id="stressNote"></p><section id="weak"></section></div>
<p>Dấu — nghĩa là chưa có mẫu hoặc chưa có lỗ để tính PF. Số lệnh nhỏ khiến PF dễ thay đổi. Kiểm tra <a href="Segments.csv">các đoạn liên tục</a> và <a href="WindowSummary.csv">cửa sổ 20 ngày</a>.</p>
<script>const data=${JSON.stringify(Object.fromEntries(['Runs','TailLoss','Lanes','Blocks','Resampling','StressSummary','StressDetails','FeeSensitivity','ExcludedDays'].map(k=>[k,read(k)])))};
${render}
for(const k of ['profile','period','side','mode'])document.getElementById(k).onchange=render;
render();</script></body></html>`);
