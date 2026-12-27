# SP500ema 1.089 · RC9 Stack

[So sánh tương tác](Report.html) · [Preset Stack](Tester/US500m-M1-1.089-Stack.set) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được 5. Chỉ chạy Strategy Tester.

**Stack** đứng đầu về PF trong nhóm đạt tiêu chí. Cấu hình này cũng có net cao nhất trong bảy cấu hình mới. Xem [kế hoạch kiểm chứng](Forward.md) để đối chiếu với RC8 trên dữ liệu mới.

## Kết quả liên tục

| Chỉ tiêu | RC8 Duo | RC9 Stack |
| --- | --- | --- |
| Net USD | 1884.35 | 1988.21 |
| PF | 2.1180 | 2.2797 |
| Số lệnh | 2603 | 2511 |
| Lệnh/ngày trên 301 ngày hợp lệ | 8.65 | 8.34 |
| Tỷ lệ thắng % | 88.74 | 89.33 |
| Drawdown equity % | 0.7952 | 0.7363 |
| Tổng lãi USD | 3569.76 | 3541.82 |
| Tổng lỗ USD | 1685.41 | 1553.61 |
| Số lệnh lỗ từ 10 USD | 57 | 53 |
| Tổng lỗ nhóm này USD | 936.7 | 883.47 |
| Lệnh tệ nhất USD | -24.28 | -24.47 |

Net tăng 103.86 USD. Khi đối chiếu điểm vào, 131 lệnh của RC8 có net -90.65 USD không còn xuất hiện. Có 39 lệnh mới với net 7.66 USD. Tổng chênh lệch trên 2472 lệnh ghép được là 5.55 USD. [Chi tiết ghép lệnh](Matching.csv).

## Đối chiếu RC8 Duo và Broad

| Cấu hình | Lệnh | Net USD | PF | DD % | Net bỏ tháng 9 | PF bỏ tháng 9 | Δ net so với Broad |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Stack | 2511 | 1988.21 | 2.2797 | 0.7363 | 1808.91 | 2.2834 | 152.40 |
| Pair | 2530 | 1983.86 | 2.2679 | 0.7366 | 1804.67 | 2.2704 | 148.05 |
| Wide | 2477 | 1935.27 | 2.2571 | 0.7331 | 1759.09 | 2.2598 | 99.46 |
| Drift | 2536 | 1948.00 | 2.2128 | 0.7326 | 1769.67 | 2.2099 | 112.19 |
| Soft | 2569 | 1957.04 | 2.2124 | 0.734 | 1781.52 | 2.2187 | 121.23 |
| Room | 2596 | 1933.33 | 2.1811 | 0.7979 | 1767.44 | 2.1998 | 97.52 |
| RC8 Broad | 2591 | 1835.81 | 2.1375 | 0.8102 | 1678.26 | 2.1347 | 0.00 |
| Stretch | 2582 | 1885.77 | 2.1252 | 0.7951 | 1720.79 | 2.1376 | 49.96 |
| RC8 Duo | 2603 | 1884.35 | 2.1180 | 0.7952 | 1719.36 | 2.1294 | 48.54 |

Đã chạy lại Duo và so khớp từng lệnh với RC8. Broad dùng sổ lệnh và chỉ số đã lưu từ vòng RC8. Các cột bỏ tháng 9 loại lệnh theo ngày mở, giữ nguyên các lệnh khác. [Chi tiết sáu kỳ](Benchmark.csv).

## Ba nhóm được lọc

| Cấu hình | Nhóm | Lệnh | Net USD | PF | Số lỗ ≥ 10 USD | Tổng lỗ nhóm này USD |
| --- | --- | --- | --- | --- | --- | --- |
| Stack | PB23 SELL | 559 | 221.34 | 2.1120 | 2 | 33.63 |
| Stack | E07 BUY | 30 | 181.12 | 2.4995 | 7 | 107.74 |
| Stack | E01+E04 SELL | 111 | 17.43 | 1.3835 | 0 | 0.00 |
| RC8 Duo | PB23 SELL | 638 | 157.88 | 1.5289 | 4 | 60.74 |
| RC8 Duo | E07 BUY | 37 | 147.87 | 1.8839 | 10 | 154.24 |
| RC8 Duo | E01+E04 SELL | 132 | 15.38 | 1.2708 | 0 | 0.00 |

| Kỳ hoặc nhóm | Lệnh | Net USD | PF | Δ net với RC8 | Δ PF |
| --- | --- | --- | --- | --- | --- |
| H1 | 1330 | 817.90 | 2.2092 | 52.72 | 0.1842 |
| H2 | 1181 | 1170.31 | 2.3341 | 51.14 | 0.1421 |
| NoDec | 2310 | 1798.30 | 2.3116 | 86.29 | 0.1663 |
| NoSep | 2316 | 1808.91 | 2.2834 | 89.55 | 0.1540 |
| PB23Sell | 559 | 221.34 | 2.1120 | 63.46 | 0.5831 |
| E07Buy | 30 | 181.12 | 2.4995 | 33.25 | 0.6156 |
| JointSell | 111 | 17.43 | 1.3835 | 2.05 | 0.1127 |
| Other | 1811 | 1568.32 | 2.3198 | 5.10 | -0.0245 |

H1 và H2 chia theo nửa năm. NoDec loại tháng 12, NoSep loại tháng 9. JointSell là lệnh SELL trùng đúng E01 và E04. Other gồm mọi lệnh ngoài ba nhóm được lọc.

## Sàng lọc

| Cấu hình | Lệnh 2026 | Net 2026 | PF 2026 | DD % | PF 2025 | PF 08–15/12 | PF 16–17/12 | Đạt bộ tiêu chí |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Stack | 2511 | 1988.21 | 2.2797 | 0.7363 | 1.2995 | 1.7835 | 1.1185 | Đạt |
| Pair | 2530 | 1983.86 | 2.2679 | 0.7366 | 1.2890 | 1.7835 | 1.1185 | Đạt |
| Wide | 2477 | 1935.27 | 2.2571 | 0.7331 | 1.2592 | 1.7114 | 1.1230 | Đạt |
| Drift | 2536 | 1948.00 | 2.2128 | 0.7326 | 1.2477 | 1.7835 | 1.1185 | Đạt |
| Soft | 2569 | 1957.04 | 2.2124 | 0.734 | 1.2737 | 1.7835 | 1.1185 | Đạt |
| Room | 2596 | 1933.33 | 2.1811 | 0.7979 | 1.2534 | 1.7835 | 1.1185 | — |
| Stretch | 2582 | 1885.77 | 2.1252 | 0.7951 | 1.2187 | 1.7835 | 1.1185 | — |
| RC8 | 2603 | 1884.35 | 2.1180 | 0.7952 | 1.2100 | 1.7835 | 1.1185 | — |

Chọn PF liên tục cao nhất trong nhóm đạt điều kiện ở [Screen.csv](Screen.csv). Hai cột cuối tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

| Kỳ chạy | Lệnh | Net RC8 | Net RC9 | PF RC8 | PF RC9 | DD RC9 % |
| --- | --- | --- | --- | --- | --- | --- |
| Dec16 | 12 | 2.34 | 2.34 | 1.1185 | 1.1185 | 0.2814 |
| Dec08 | 86 | 52.25 | 52.25 | 1.7835 | 1.7835 | 0.5029 |
| H124 | 4 | 5.70 | 5.70 | 571.0000 | 571.0000 | 0.1831 |
| H224 | 377 | 83.32 | 103.13 | 1.3297 | 1.4907 | 0.4327 |
| Y25 | 2474 | 445.22 | 588.55 | 1.2100 | 1.2995 | 1.3441 |
| Y26 | 2511 | 1884.35 | 1988.21 | 2.1180 | 2.2797 | 0.7363 |

## Độ ổn định

### Tác động khi thêm Stretch vào Pair

| Năm | Δ net Stack − Pair | Tháng tốt hơn | Tháng kém hơn | Δ net bỏ tháng tốt nhất | Δ net P5 | Δ net P95 |
| --- | --- | --- | --- | --- | --- | --- |
| 2026 | 4.35 | 7 | 5 | -1.15 | -6.94 | 16.93 |
| 2025 | 10.74 | 7 | 5 | 1.07 | -13.91 | 34.74 |

So sánh hai cấu hình chạy riêng. P5 và P95 tính từ 10.000 mẫu ghép cặp theo khối 20 ngày có lệnh. Khoảng chứa 0 cho thấy dấu của chênh lệch có thể thay đổi theo mẫu. [Xem cả khối 5 ngày](StretchImpact.csv).

### Tách giai đoạn

| Theo ngày mở lệnh liên tục | Lệnh RC9 | Net RC8 | Net RC9 | PF RC8 | PF RC9 |
| --- | --- | --- | --- | --- | --- |
| JanNov | 2310 | 1712.01 | 1798.30 | 2.1453 | 2.3116 |
| Dec01_07 | 98 | 111.26 | 128.04 | 2.2886 | 2.6570 |
| Dec08_15 | 89 | 58.60 | 59.19 | 1.7255 | 1.7263 |
| Dec16_17 | 14 | 2.48 | 2.68 | 1.1055 | 1.1128 |
| ToDec07 | 2408 | 1823.27 | 1926.34 | 2.1531 | 2.3300 |
| ToDec15 | 2497 | 1881.87 | 1985.53 | 2.1324 | 2.2979 |

- Chênh lệch net so với RC8 trong hai ngày 16–17/12 là 0.20 USD. Đến hết 15/12, chênh lệch là 103.66 USD, riêng tháng 1–11 là 86.29 USD.
- RC9 có 12/12 tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất 2.1774 khi bỏ 2026-04. [Xem từng tháng](Blocks.csv).
- Trong 235 cửa sổ 20 ngày có lệnh, RC9 có 227 cửa sổ lãi so với 225 của RC8. Net cao hơn trong 148 cửa sổ và thấp hơn trong 87. Kỳ tệ nhất đạt -35.65 USD so với -29.78 USD. Các cửa sổ chồng lấn nhau.
- Hai biến thể ngưỡng lân cận của Pair đạt PF liên tục 2.2124 (Soft) và 2.2571 (Wide). Cả hai được đánh giá cùng kỳ phát triển. Chưa có forward độc lập.

## Cửa sổ 20 ngày có lệnh tệ nhất

Trong giai đoạn 2026-02-09 đến 2026-03-05, Stack có 210 lệnh, PF 0.8063, net -35.65 USD. Duo trên đúng các ngày đó đạt -26.96 USD. Nhóm lỗ nhiều nhất là E07 BUY. Nhóm giảm net nhiều nhất so với Duo là E04 SELL, chênh lệch -7.95 USD.

| Tín hiệu | Lệnh RC8 | Lệnh RC9 | Net RC8 | Net RC9 | Δ net |
| --- | --- | --- | --- | --- | --- |
| E07 BUY | 7 | 7 | -53.65 | -53.69 | -0.04 |
| PB23+E04 BUY | 7 | 7 | -22.45 | -22.45 | 0.00 |
| E01+E04 BUY | 12 | 12 | -17.86 | -17.86 | 0.00 |
| PB23+E04 SELL | 13 | 13 | -6.86 | -6.81 | 0.05 |
| PB200+E06 BUY | 7 | 7 | -5.18 | -5.18 | 0.00 |
| PB200+E01 SELL | 2 | 2 | -4.55 | -4.55 | 0.00 |

Bảng hiển thị sáu nhóm có net thấp nhất. Các nhóm tín hiệu trùng được tách riêng theo chiều. Xem [toàn bộ cửa sổ yếu](StressSummary.csv) và [phân tích từng nhóm](StressDetails.csv).

## Độ nhạy với các ngày giao dịch

| Cấu hình | Tháng đóng góp tốt nhất | Δ net tháng này | Δ net bỏ tháng này | Số tháng tốt hơn | Số tháng kém hơn |
| --- | --- | --- | --- | --- | --- |
| Stack | 2026-10 | 36.76 | 67.10 | 7 | 5 |
| Pair | 2026-10 | 36.83 | 62.68 | 6 | 5 |
| Wide | 2026-10 | 33.59 | 17.33 | 5 | 5 |
| Drift | 2026-10 | 35.97 | 27.68 | 6 | 4 |
| Soft | 2026-10 | 29.79 | 42.90 | 8 | 3 |
| Room | 2026-03 | 23.93 | 25.05 | 8 | 2 |
| Stretch | 2026-01 | 5.50 | -4.08 | 5 | 7 |

Đo mức tăng net so với RC8 theo tháng mở lệnh. Cột bỏ tháng cho biết chênh lệch còn lại nếu loại cùng tháng ở cả hai cấu hình. [Chi tiết](MonthlyDelta.csv).

| Cấu hình | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất | Ngày tốt hơn | Ngày kém hơn |
| --- | --- | --- | --- | --- | --- | --- |
| Drift | 63.65 | 39.62 | 2.70 | -19.03 | 56 | 53 |
| Pair | 99.51 | 75.58 | 36.60 | 5.75 | 104 | 49 |
| Room | 48.98 | 32.85 | 2.08 | -6.05 | 110 | 26 |
| Soft | 72.69 | 56.76 | 27.81 | 4.87 | 106 | 39 |
| Stack | 103.86 | 79.93 | 40.95 | 10.10 | 112 | 61 |
| Stretch | 1.42 | -4.23 | -10.10 | -10.73 | 30 | 26 |
| Wide | 50.92 | 26.89 | -12.07 | -42.97 | 57 | 68 |

Các cột bỏ ngày đo phần chênh lệch net còn lại sau khi loại những ngày đóng góp nhiều nhất cho mức cải thiện. Ngày được xếp theo chênh lệch giữa hai cấu hình.

| Cấu hình | Số ngày/khối | PF P5 | PF P50 | PF P95 | Δ net P5 | Δ net P95 | Mẫu có net tốt hơn RC8 (%) | Mẫu đạt PF 2,20 (%) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Drift | 5 | 1.8308 | 2.2181 | 2.7102 | 0.62 | 133.14 | 95.19 | 52.56 |
| Drift | 20 | 1.8451 | 2.2099 | 2.7340 | -4.79 | 141.69 | 93.45 | 51.59 |
| Pair | 5 | 1.8680 | 2.2744 | 2.7922 | 25.49 | 181.78 | 98.94 | 60.93 |
| Pair | 20 | 1.8966 | 2.2661 | 2.7994 | 24.72 | 181.28 | 98.91 | 59.92 |
| Room | 5 | 1.8003 | 2.1894 | 2.6705 | 6.55 | 97.92 | 97.61 | 48.28 |
| Room | 20 | 1.8304 | 2.1803 | 2.6973 | 13.85 | 89.25 | 99.68 | 47.08 |
| Soft | 5 | 1.8262 | 2.2195 | 2.7144 | 23.60 | 129.01 | 99.56 | 52.63 |
| Soft | 20 | 1.8576 | 2.2104 | 2.7253 | 24.65 | 126.36 | 99.9 | 51.8 |
| Stack | 5 | 1.8784 | 2.2868 | 2.8070 | 28.70 | 187.03 | 99.01 | 62.69 |
| Stack | 20 | 1.9063 | 2.2787 | 2.8178 | 26.52 | 186.48 | 99.06 | 61.48 |
| Stretch | 5 | 1.7642 | 2.1305 | 2.5833 | -10.87 | 16.09 | 52.57 | 39.3 |
| Stretch | 20 | 1.7841 | 2.1252 | 2.6228 | -10.11 | 14.47 | 54.62 | 38.31 |
| RC8 | 5 | 1.7589 | 2.1234 | 2.5732 | 0.00 | 0.00 | — | 38.3 |
| RC8 | 20 | 1.7802 | 2.1166 | 2.6136 | 0.00 | 0.00 | — | 37.14 |
| Wide | 5 | 1.8637 | 2.2636 | 2.7752 | -47.17 | 151.10 | 80.03 | 59.71 |
| Wide | 20 | 1.8953 | 2.2535 | 2.7805 | -53.25 | 153.19 | 78.39 | 57.95 |

Mỗi hàng dùng 10.000 mẫu ghép cặp theo khối ngày mở lệnh. Các phân vị mô tả độ nhạy trên dữ liệu từng dùng để chọn quy tắc. Không suy ra xác suất thắng trong tương lai. [Cách tính](README.md) · [Dữ liệu](Resampling.csv)

## Tách lệnh nhiều tín hiệu thành COMBINED

| Setup | Lệnh | Net RC8 | Net RC9 | PF RC8 | PF RC9 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 704 | 217.25 | 282.49 | 1.5951 | 2.0607 |
| PB200 | 58 | 29.48 | 33.71 | 3.0192 | 3.2428 |
| E01 | 448 | 150.57 | 152.69 | 2.2200 | 2.2370 |
| E02 | 162 | 113.01 | 103.22 | 2.6412 | 2.2729 |
| E03 | 8 | -0.28 | -0.32 | 0.9286 | 0.9194 |
| E04 | 278 | 184.07 | 178.01 | 2.5078 | 2.3643 |
| E05 | 0 | 0.00 | 0.00 | — | — |
| E06 | 0 | 0.00 | 0.00 | — | — |
| E07 | 30 | 147.87 | 181.12 | 1.8839 | 2.4995 |
| SWEEP | 166 | 772.21 | 782.62 | 2.5641 | 2.5739 |
| COMBINED | 657 | 270.17 | 274.67 | 1.8275 | 1.8713 |

E05 và E06 chỉ xuất hiện cùng các tín hiệu khác. Đánh giá riêng E03 thuần vì kết quả có thể khác khi tính cả lệnh nhiều tín hiệu.

## Bao gồm tín hiệu trùng

| Setup | Lệnh | Net RC8 | Net RC9 | PF RC8 | PF RC9 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 1056 | 336.24 | 403.25 | 1.6141 | 1.8983 |
| PB200 | 306 | 137.62 | 142.63 | 2.1755 | 2.2130 |
| E01 | 699 | 273.22 | 278.02 | 2.0908 | 2.1626 |
| E02 | 162 | 113.01 | 103.22 | 2.6412 | 2.2729 |
| E03 | 11 | 6.18 | 6.11 | 2.1487 | 2.1190 |
| E04 | 703 | 351.92 | 349.73 | 1.9865 | 1.9885 |
| E05 | 4 | 4.40 | 4.36 | — | — |
| E06 | 60 | 28.55 | 29.30 | 3.4134 | 3.4768 |
| E07 | 30 | 147.87 | 181.12 | 1.8839 | 2.4995 |
| SWEEP | 166 | 772.21 | 782.62 | 2.5641 | 2.5739 |

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. E05 chỉ có 4 lệnh thắng. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
