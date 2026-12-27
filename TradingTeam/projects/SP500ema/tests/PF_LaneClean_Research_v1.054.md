# SP500ema v1.054 — Net theo từng setup

Backtest `US500m` trên `M1` với tick thật và độ trễ cố định `200 ms`. Kỳ liên tục từ 01/01 đến hết 07/12/2026 có 292 ngày giao dịch. Sàn so sánh là 6.201 lệnh. EA cho phép tối đa 10 vị thế độc lập và quản lý SL, TP và trailing theo ticket.

## Kết quả của FinishSweepBase

| Chỉ số | v1.046 đối chứng | v1.054 FinishSweepBase |
| --- | ---: | ---: |
| Lệnh đóng | 6.201 | 6.290 |
| Lệnh mỗi ngày giao dịch | 21,24 | 21,54 |
| Net kỳ liên tục | +1.402,48 USD | +1.345,02 USD |
| Profit factor | 1,2018 | 1,1995 |
| Drawdown equity | 2,8077% | 2,5465% |
| Net 01–11/12 | +0,85 USD | +31,53 USD |
| Net 10–11/12, khởi tạo ngày 10/12 | +34,11 USD | +36,35 USD |
| Net các lệnh mở 10–11/12, duy trì trạng thái từ 01/12 | +49,87 USD | +40,69 USD |

`FinishBalanced` đạt PF 1,2134 và net +1.480,67 USD trên 6.264 lệnh. Lượt khởi tạo mới 10–11/12 của biến thể này âm 2,43 USD. `FinishSweepBase` có PF cao nhất trong các biến thể đồng thời đạt net dương ở từng nhóm của kỳ dài và trong cả ba phép thử tháng 12.

Hai lượt chạy riêng theo giai đoạn của `FinishSweepBase` cũng có net dương. Kỳ 01/01–31/08 có 3.385 lệnh, net +621,85 USD và PF 1,2369. Kỳ 01/09–07/12 có 2.852 lệnh, net +701,55 USD và PF 1,1782. Trên kỳ liên tục, EA từng giữ đồng thời 8 vị thế và có vị thế Buy/Sell cùng mở.

Tất cả 10 setup có lệnh đều có net dương trên kỳ liên tục. Cả 17 nhóm Buy/Sell thuần hoặc nhiều tín hiệu và 17 nhóm Buy/Sell tính theo cờ setup đều dương. Với cách tính theo cờ, một ticket có thể thuộc nhiều setup. Báo cáo nhóm thuần và nhóm nhiều tín hiệu đối soát mỗi ticket đúng một lần với net tổng.

| Nhóm từng âm | Lệnh | Net v1.054 |
| --- | ---: | ---: |
| E01 Sell thuần | 941 | +51,15 USD |
| E02 Buy thuần | 44 | +6,72 USD |
| E04 Buy thuần | 214 | +13,25 USD |
| Sell nhiều tín hiệu | 129 | +16,06 USD |

| Setup có cờ trên ticket | Lệnh | Net |
| --- | ---: | ---: |
| PB23 | 3.014 | +153,75 USD |
| PB200 | 282 | +93,67 USD |
| E01 | 1.554 | +128,02 USD |
| E02 | 119 | +26,95 USD |
| E03 | 6 | +5,23 USD |
| E04 | 829 | +121,21 USD |
| E05 | 11 | +6,77 USD |
| E06 | 88 | +20,74 USD |
| E07 | 58 | +60,37 USD |
| SWEEP | 940 | +889,66 USD |

## Thay đổi đã kiểm thử

- v1.052 thử TP và SL riêng cho các nhóm E01 Sell, E02 Buy, E04 Buy cùng với quy mô lot riêng cho Sell nhiều tín hiệu.
- v1.053 thử bộ lọc giờ máy chủ cho các nhóm thua theo từng chiều. `CleanHoursDrift` đạt 6.666 lệnh và còn âm 1,94 USD ở nhóm Sell nhiều tín hiệu.
- v1.054 giới hạn khung 16–20 giờ máy chủ đối với Sell có PB200 cùng setup khác. `FinishSweepBase` cũng giới hạn E04 Buy thuần vào 04–16 và 20–24 giờ máy chủ, dùng trailing Sweep Sell theo thông số chung 1,60/1,25 ATR.
- Bản v1.054 biên dịch EA và script với 0 lỗi, 0 cảnh báo và qua 182 bài kiểm thử tín hiệu. Với bộ lọc PB200 ở giá trị mặc định, kết quả đối chứng khớp bản v1.053 ở cả kỳ dài và tháng 12.

Các kỳ tháng 12 tham gia chọn cấu hình. Kết luận dương theo từng nhóm Buy/Sell áp dụng cho kỳ 292 ngày. Net tổng dương trên các phép thử tháng 12, còn E01 Sell và SWEEP Buy âm trong hai lượt 10–11/12. Khi khởi tạo mới, hai nhóm lần lượt âm 21,78 và 19,88 USD. Khi duy trì trạng thái từ 01/12, hai nhóm lần lượt âm 20,78 và 8,57 USD trên các lệnh mở từ 10/12. Mẫu E03 và E05 lần lượt có 6 và 11 lệnh tính theo cờ setup. Mục tiêu PF 1,50 còn mở.

[Preset đã nạp vào Strategy Tester](./SP500ema-PF-LaneClean.set) · [Bảng so sánh cấu hình](./PF_LaneClean_Comparison.csv) · [Net từng setup và chiều](./PF_LaneClean_Lanes.csv) · [Kết quả từng lượt Tester](./PF_LaneClean_Runs.csv)
