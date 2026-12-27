# SP500ema 1.088 · RC8 Broad

[So sánh tương tác](Report.html) · [Preset Broad](Tester/US500m-M1-1.088-Broad.set) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được 6. Chỉ chạy Strategy Tester.

**Broad** đứng đầu về PF trong nhóm đạt tiêu chí. [Duo](Tester/US500m-M1-1.088-Duo.set) có net cao nhất trong bảy cấu hình mới, đạt 1884.35 USD với PF 2.1180. Xem [kế hoạch kiểm chứng](Forward.md) để đối chiếu với RC7 trên dữ liệu mới.

## Kết quả liên tục

| Chỉ tiêu | RC7 Trio | RC8 Broad |
| --- | --- | --- |
| Net USD | 1825.56 | 1835.81 |
| PF | 1.9255 | 2.1375 |
| Số lệnh | 2642 | 2591 |
| Lệnh/ngày trên 301 ngày hợp lệ | 8.78 | 8.61 |
| Tỷ lệ thắng % | 88.30 | 88.88 |
| Drawdown equity % | 1.1844 | 0.8102 |
| Tổng lãi USD | 3798.10 | 3449.69 |
| Tổng lỗ USD | 1972.54 | 1613.88 |
| Số lệnh lỗ từ 10 USD | 69 | 54 |
| Tổng lỗ nhóm này USD | 1198.18 | 878.04 |
| Lệnh tệ nhất USD | -24.18 | -24.05 |

Net tăng 10.25 USD. Khi đối chiếu điểm vào, 75 lệnh của RC7 có net -52.47 USD không còn xuất hiện. Có 24 lệnh mới với net 19.05 USD. Tổng chênh lệch trên 2567 lệnh ghép được là -61.27 USD. [Chi tiết ghép lệnh](Matching.csv).

## SWEEP SELL và các vị thế khác

| Cấu hình | Nhóm | Lệnh | Net USD | PF | Số lỗ ≥ 10 USD | Tổng lỗ nhóm này USD |
| --- | --- | --- | --- | --- | --- | --- |
| Broad | ALL | 147 | 719.49 | 2.7033 | 18 | 372.96 |
| Broad | BUY | 44 | 202.91 | 7.2859 | 1 | 20.09 |
| Broad | SELL | 103 | 516.58 | 2.3241 | 17 | 352.87 |
| RC7 | ALL | 207 | 698.53 | 1.8745 | 33 | 693.71 |
| RC7 | BUY | 44 | 202.23 | 7.2552 | 1 | 20.09 |
| RC7 | SELL | 163 | 496.30 | 1.6476 | 32 | 673.62 |

| Kỳ hoặc nhóm | Lệnh | Net USD | PF | Δ net với RC7 | Δ PF |
| --- | --- | --- | --- | --- | --- |
| H1 | 1363 | 765.18 | 2.0250 | 0.00 | 0.0000 |
| H2 | 1228 | 1070.63 | 2.2344 | 10.25 | 0.3695 |
| NoDec | 2391 | 1658.97 | 2.1450 | 21.10 | 0.2034 |
| SweepSell | 103 | 516.58 | 2.3241 | 20.28 | 0.6765 |
| Other | 2488 | 1319.23 | 2.0780 | -10.03 | -0.0241 |

H1 và H2 chia theo nửa năm. NoDec loại tháng 12. Other gồm mọi lệnh ngoài SWEEP SELL.

## Sàng lọc

| Cấu hình | Lệnh 2026 | Net 2026 | PF 2026 | DD % | PF 2025 | PF 08–15/12 | PF 16–17/12 | Đạt bộ tiêu chí |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Broad | 2591 | 1835.81 | 2.1375 | 0.8102 | 1.2199 | 2.2770 | 1.1185 | Đạt |
| Duo | 2603 | 1884.35 | 2.1180 | 0.7952 | 1.2100 | 1.7835 | 1.1185 | Đạt |
| Shield | 2606 | 1836.17 | 2.0685 | 0.7407 | 1.2077 | 1.6416 | 1.9718 | Đạt |
| Trend | 2613 | 1864.26 | 2.0684 | 0.8107 | 1.1985 | 1.5475 | 1.1185 | Đạt |
| Soft | 2612 | 1869.35 | 2.0655 | 1.067 | 1.1857 | 1.7390 | 1.1185 | Đạt |
| Near | 2631 | 1842.22 | 1.9624 | 1.0947 | 1.1973 | 1.9280 | 1.1185 | — |
| Guard | 2646 | 1853.37 | 1.9483 | 1.0272 | 1.1890 | 1.7199 | 1.9718 | — |
| RC7 | 2642 | 1825.56 | 1.9255 | 1.1844 | 1.1841 | 1.6905 | 1.1185 | — |

Chọn PF liên tục cao nhất trong nhóm đạt điều kiện ở [Screen.csv](Screen.csv). Hai cột cuối tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

| Kỳ chạy | Lệnh | Net RC7 | Net RC8 | PF RC7 | PF RC8 | DD RC8 % |
| --- | --- | --- | --- | --- | --- | --- |
| Dec16 | 12 | 2.34 | 2.34 | 1.1185 | 1.1185 | 0.2814 |
| Dec08 | 87 | 66.40 | 58.97 | 1.6905 | 2.2770 | 0.5029 |
| H124 | 4 | 5.70 | 5.70 | 571.0000 | 571.0000 | 0.1831 |
| H224 | 391 | 83.32 | 83.32 | 1.3297 | 1.3297 | 0.5565 |
| Y25 | 2559 | 400.31 | 460.95 | 1.1841 | 1.2199 | 1.5983 |
| Y26 | 2591 | 1825.56 | 1835.81 | 1.9255 | 2.1375 | 0.8102 |

## Độ ổn định

| Theo ngày mở lệnh liên tục | Lệnh RC8 | Net RC7 | Net RC8 | PF RC7 | PF RC8 |
| --- | --- | --- | --- | --- | --- |
| JanNov | 2391 | 1637.87 | 1658.97 | 1.9416 | 2.1450 |
| Dec01_07 | 98 | 110.66 | 108.22 | 2.1668 | 2.2654 |
| Dec08_15 | 89 | 74.47 | 66.07 | 1.6477 | 2.1750 |
| Dec16_17 | 13 | 2.56 | 2.55 | 1.1100 | 1.1096 |
| ToDec07 | 2489 | 1748.53 | 1767.19 | 1.9532 | 2.1517 |
| ToDec15 | 2578 | 1823.00 | 1833.26 | 1.9352 | 2.1526 |

- Chênh lệch net so với RC7 trong hai ngày 16–17/12 là -0.01 USD. Đến hết 15/12, chênh lệch là 10.26 USD, riêng tháng 1–11 là 21.10 USD.
- RC8 có 12/12 tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất 2.0525 khi bỏ 2026-04. [Xem từng tháng](Blocks.csv).
- Trong 235 cửa sổ 20 ngày có lệnh, RC8 có 225 cửa sổ lãi so với 223 của RC7. Net cao hơn trong 43 cửa sổ và thấp hơn trong 46. Kỳ tệ nhất đạt -29.78 USD so với -29.78 USD. Các cửa sổ chồng lấn nhau.
- Hai biến thể ngưỡng lân cận của Duo đạt PF liên tục 2.0655 (Soft) và 2.1375 (Broad). Cả hai được đánh giá cùng kỳ phát triển. Chưa có forward độc lập.

## Độ nhạy với các ngày giao dịch

| Cấu hình | Tháng đóng góp tốt nhất | Δ net tháng này | Δ net bỏ tháng này | Số tháng tốt hơn | Số tháng kém hơn |
| --- | --- | --- | --- | --- | --- |
| Broad | 2026-09 | 71.16 | -60.91 | 2 | 3 |
| Duo | 2026-09 | 78.60 | -19.81 | 2 | 3 |
| Shield | 2026-09 | 54.94 | -44.33 | 2 | 3 |
| Trend | 2026-09 | 56.34 | -17.64 | 2 | 3 |
| Soft | 2026-09 | 83.55 | -39.76 | 2 | 3 |
| Near | 2026-09 | 20.90 | -4.24 | 3 | 2 |
| Guard | 2026-12 | 18.24 | 9.57 | 3 | 2 |

Đo mức tăng net so với RC7 theo tháng mở lệnh. Cột bỏ tháng cho biết chênh lệch còn lại nếu loại cùng tháng ở cả hai cấu hình. [Chi tiết](MonthlyDelta.csv).

| Cấu hình | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất | Ngày tốt hơn | Ngày kém hơn |
| --- | --- | --- | --- | --- | --- | --- |
| Broad | 10.25 | -22.49 | -79.24 | -133.06 | 41 | 31 |
| Duo | 58.79 | 26.00 | -29.83 | -82.75 | 50 | 29 |
| Guard | 27.81 | 16.66 | -2.83 | -16.25 | 30 | 19 |
| Near | 16.66 | -5.67 | -34.20 | -45.18 | 38 | 21 |
| Shield | 10.61 | -22.13 | -77.91 | -127.42 | 35 | 31 |
| Soft | 43.79 | 13.91 | -42.07 | -95.66 | 46 | 33 |
| Trend | 38.70 | 5.96 | -49.87 | -102.75 | 38 | 36 |

Các cột bỏ ngày đo phần chênh lệch net còn lại sau khi loại những ngày đóng góp nhiều nhất cho mức cải thiện. Ngày được xếp theo chênh lệch giữa hai cấu hình.

| Cấu hình | Số ngày/khối | PF P5 | PF P50 | PF P95 | Δ net P5 | Δ net P95 | Mẫu có net tốt hơn RC7 (%) | Mẫu đạt PF 2 (%) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Broad | 5 | 1.7659 | 2.1399 | 2.6218 | -192.38 | 213.24 | 53.75 | 72.06 |
| Broad | 20 | 1.7928 | 2.1371 | 2.6353 | -186.67 | 212.77 | 52.37 | 72.25 |
| Duo | 5 | 1.7620 | 2.1205 | 2.5797 | -108.94 | 231.76 | 71.79 | 70.01 |
| Duo | 20 | 1.7806 | 2.1173 | 2.6073 | -86.50 | 224.54 | 71.59 | 68.96 |
| Guard | 5 | 1.6346 | 1.9523 | 2.3409 | -21.93 | 77.37 | 82.51 | 41.1 |
| Guard | 20 | 1.6525 | 1.9473 | 2.3716 | -21.21 | 81.62 | 80.85 | 40.2 |
| Near | 5 | 1.6377 | 1.9654 | 2.3800 | -32.09 | 71.50 | 69.14 | 43.79 |
| Near | 20 | 1.6575 | 1.9597 | 2.4074 | -20.01 | 57.95 | 75.42 | 43.07 |
| Shield | 5 | 1.7284 | 2.0701 | 2.5025 | -182.92 | 197.15 | 54.31 | 62.44 |
| Shield | 20 | 1.7523 | 2.0688 | 2.5188 | -141.60 | 168.42 | 52.99 | 62.1 |
| Soft | 5 | 1.7130 | 2.0681 | 2.5259 | -109.35 | 193.20 | 68.82 | 61.07 |
| Soft | 20 | 1.7340 | 2.0660 | 2.5548 | -92.37 | 210.85 | 64.38 | 60.84 |
| RC7 | 5 | 1.6102 | 1.9273 | 2.3333 | 0.00 | 0.00 | — | 37.53 |
| RC7 | 20 | 1.6213 | 1.9248 | 2.3635 | 0.00 | 0.00 | — | 36.83 |
| Trend | 5 | 1.7222 | 2.0722 | 2.5146 | -122.51 | 201.59 | 65.24 | 61.94 |
| Trend | 20 | 1.7432 | 2.0679 | 2.5396 | -94.10 | 182.02 | 65.74 | 61.65 |

Mỗi hàng dùng 10.000 mẫu ghép cặp theo khối ngày mở lệnh. Các phân vị mô tả độ nhạy trên dữ liệu từng dùng để chọn quy tắc. Không suy ra xác suất thắng trong tương lai. [Cách tính](README.md) · [Dữ liệu](Resampling.csv)

## Tách lệnh nhiều tín hiệu thành COMBINED

| Setup | Lệnh | Net RC7 | Net RC8 | PF RC7 | PF RC8 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 785 | 236.60 | 220.71 | 1.6881 | 1.6050 |
| PB200 | 54 | 29.47 | 29.47 | 3.0185 | 3.0185 |
| E01 | 445 | 150.93 | 150.98 | 2.2280 | 2.2213 |
| E02 | 161 | 108.24 | 113.37 | 2.4897 | 2.6524 |
| E03 | 8 | -0.33 | -0.28 | 0.9158 | 0.9286 |
| E04 | 275 | 184.07 | 184.07 | 2.5078 | 2.5078 |
| E05 | 0 | 0.00 | 0.00 | — | — |
| E06 | 0 | 0.00 | 0.00 | — | — |
| E07 | 37 | 147.87 | 147.87 | 1.8839 | 1.8839 |
| SWEEP | 147 | 698.53 | 719.49 | 1.8745 | 2.7033 |
| COMBINED | 679 | 270.18 | 270.13 | 1.8276 | 1.8272 |

E03 đứng riêng vẫn âm với 8 lệnh. E05 và E06 chỉ xuất hiện cùng các tín hiệu khác.

## Bao gồm tín hiệu trùng

| Setup | Lệnh | Net RC7 | Net RC8 | PF RC7 | PF RC8 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 1137 | 355.59 | 339.66 | 1.6756 | 1.6206 |
| PB200 | 302 | 137.62 | 137.55 | 2.1756 | 2.1743 |
| E01 | 718 | 273.58 | 273.63 | 2.0945 | 2.0916 |
| E02 | 161 | 108.24 | 113.37 | 2.4897 | 2.6524 |
| E03 | 11 | 6.13 | 6.18 | 2.1394 | 2.1487 |
| E04 | 722 | 351.93 | 351.94 | 1.9865 | 1.9865 |
| E05 | 4 | 4.40 | 4.40 | — | — |
| E06 | 60 | 28.55 | 28.55 | 3.4134 | 3.4134 |
| E07 | 37 | 147.87 | 147.87 | 1.8839 | 1.8839 |
| SWEEP | 147 | 698.53 | 719.49 | 1.8745 | 2.7033 |

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. E05 chỉ có 4 lệnh thắng. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
