# SP500ema — Đối chiếu E01 Sell, SWEEP Buy và PB23 Sell

Các lượt chạy dùng `US500m`, khung `M1`, tick thật và độ trễ cố định `200 ms`. Kỳ liên tục từ 01/01 đến hết 07/12/2026 gồm 292 ngày giao dịch. Sàn đối chiếu là 6.201 lệnh, trần 10 vị thế độc lập và SL, TP, trailing theo ticket.

## Từ đối chứng v1.054 đến ứng viên v1.056

| Pha đo | Nhóm | v1.054 | v1.056 `RecentDepth17No09Balanced` |
| --- | --- | ---: | ---: |
| 01–11/12 | E01 Sell | +16,95 USD | +47,45 USD |
| 01–11/12 | SWEEP Buy | −35,73 USD | +49,31 USD |
| 01–11/12 | PB23 Sell | −43,90 USD | −47,29 USD |
| 10–11/12, khởi tạo mới | E01 Sell | −21,78 USD | +10,70 USD |
| 10–11/12, khởi tạo mới | SWEEP Buy | −19,88 USD | +2,69 USD |
| 10–11/12, khởi tạo mới | PB23 Sell | +0,40 USD | −26,67 USD |
| 10–11/12, giữ trạng thái từ 01/12 | E01 Sell | −20,78 USD | +11,01 USD |
| 10–11/12, giữ trạng thái từ 01/12 | SWEEP Buy | −8,57 USD | +1,50 USD |
| 10–11/12, giữ trạng thái từ 01/12 | PB23 Sell | +1,02 USD | −25,61 USD |

`RecentDepth17No09Balanced` đạt 6.228 lệnh, net +1.443,29 USD, PF 1,2136 và drawdown equity 2,4118% trên kỳ 292 ngày. Tất cả 10 setup và 17 nhóm theo chiều có giao dịch dương trên kỳ liên tục. Hai lượt chạy riêng đạt +678,90 USD trong 01/01–31/08 và +708,28 USD trong 01/09–07/12. E01 Sell thuần trong lượt 01/09–07/12 còn âm 49,98 USD.

Ứng viên bỏ khung 09–10 giờ máy chủ cho E01 Sell và SWEEP Buy. Riêng 00–01 giờ máy chủ, SWEEP Buy dùng SL 0,80 ATR và lọc khi nến đóng sâu dưới EMA23 hơn 1,70 ATR. Các quy tắc này được chọn trên dữ liệu đến 11/12. Mỗi lượt 10–11/12 của ứng viên có 3 lệnh SWEEP Buy thuần.

Nhóm PB23 Sell của v1.056 nhận thêm lệnh trong khung 09–10 trên hai lượt 10–11/12 sau khi bỏ khung này cho E01 Sell. Tổng net PB23 Sell trong đúng khung giờ đó là −32,67 USD ở cả hai lượt. Biến thể v1.056 thoát PB23 Sell thiếu đà trên mọi giờ giảm lỗ kỳ ngắn, đồng thời hạ PF toàn kỳ xuống khoảng 1,12 và làm một số nhóm âm lại.

## Phối hợp ba nhóm trong v1.057

`RecentPB23RebalanceExitPB200` đạt **6.495 lệnh**, **22,24 lệnh/ngày**, net **+1.411,48 USD**, PF **1,2060**, tỷ lệ thắng **83,33%** và drawdown equity **2,42%** trên 292 ngày. Tất cả setup và nhóm Buy/Sell có giao dịch đều dương trên kỳ liên tục. EA từng mở đồng thời 7 vị thế trên trần 10.

Hai lượt chạy riêng của cấu hình này đạt net +600,82 USD trong 01/01–31/08 và +810,63 USD trong 01/09–07/12, với PF lần lượt 1,2203 và 1,2055.

| Kỳ đánh giá | E01 Sell | SWEEP Buy | PB23 Sell | Net tổng EA |
| --- | ---: | ---: | ---: | ---: |
| 01–11/12 | +30,06 USD | +53,23 USD | +20,07 USD | +165,00 USD |
| 10–11/12, khởi tạo mới | +10,75 USD | +2,69 USD | +8,77 USD | +84,85 USD |
| 10–11/12, giữ trạng thái từ 01/12 | +11,06 USD | +1,37 USD | +9,90 USD | +85,77 USD |

Preset bỏ khung 09–11 giờ máy chủ của E01 Sell. Quy tắc PB23 Sell xét thoát theo ticket sau 2 phút nếu đường giá đi thuận dưới 0,085R và giá hiện tại đi ngược từ 0,07R so với giá vào. Quy tắc chỉ xét ticket mở trong các khung 00–01, 06–07, 09–11 và 14–15 giờ máy chủ. PB200 Sell thuần được kiểm chứng trên khung 01–04 giờ máy chủ. Các thống kê kỳ tháng 12 ở bảng trên tham gia chọn cấu hình. Mốc PF 1,50 còn mở.

## Phiên đối chiếu 14/12

Phiên 14/12 được chạy riêng, khởi tạo mới. Dữ liệu phiên này chưa xuất hiện trong các lượt dùng để chọn tham số đến 11/12.

| Cấu hình | Lệnh | Net tổng | E01 Sell | SWEEP Buy | PB23 Sell |
| --- | ---: | ---: | ---: | ---: | ---: |
| v1.054 `FinishSweepBase` | 71 | −46,40 USD | −10,05 USD | −33,82 USD | −16,27 USD |
| v1.056 `RecentDepth17No09Balanced` | 45 | −107,30 USD | −10,87 USD | −38,09 USD | −17,49 USD |
| v1.056 `RecentDepth17Cooldown5Balanced` | 64 | −39,44 USD | −11,05 USD | −28,46 USD | −17,17 USD |
| v1.056 `RecentDepth17No09` | 46 | −106,11 USD | −10,73 USD | −38,09 USD | −17,66 USD |
| v1.057 `RecentPB23RebalanceExitPB200` | 66 | −39,92 USD | −10,80 USD | −38,09 USD | −10,44 USD |

v1.057 cải thiện net tổng phiên 14/12 thêm 6,48 USD so với v1.054. PB23 Sell giảm lỗ 5,83 USD. E01 Sell, SWEEP Buy và PB23 Sell vẫn lỗ trên phiên này. Trong lượt chạy riêng 01/09–07/12, E01 Sell thuần còn âm 27,87 USD.

[Preset v1.057 đã nạp vào Strategy Tester](./SP500ema-PF-RecentLanes.set) · [Kết quả theo lượt](./PF_RecentLanes_Runs.csv) · [Net theo setup và chiều](./PF_RecentLanes_Lanes.csv) · [Đối chiếu kỳ ngắn](./PF_RecentLanes_Comparison.csv) · [Đối chiếu kỳ 292 ngày](./PF_RecentLanes_Annual.csv) · [Phiên 14/12](./PF_RecentLanes_Forward.csv)
