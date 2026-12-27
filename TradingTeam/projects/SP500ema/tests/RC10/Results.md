# SP500ema 1.090 / 1.091 · RC10 Pause

[So sánh tương tác](Report.html) · [Preset Pause](Tester/US500m-M1-1.091-Pause.set) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được 5. Chỉ chạy Strategy Tester.

**Pause** đứng đầu về PF trong nhóm đạt tiêu chí. Cấu hình này cũng có net cao nhất trong tám cấu hình mới. Xem [kế hoạch kiểm chứng](Forward.md) để đối chiếu với RC9 trên dữ liệu mới.

## Kết quả liên tục

| Chỉ tiêu | RC9 Stack | RC10 Pause |
| --- | --- | --- |
| Net USD | 1988.21 | 2043.74 |
| PF | 2.2797 | 2.3584 |
| Số lệnh | 2511 | 2480 |
| Lệnh/ngày trên 301 ngày hợp lệ | 8.34 | 8.24 |
| Tỷ lệ thắng % | 89.33 | 89.52 |
| Drawdown equity % | 0.7363 | 0.7345 |
| Tổng lãi USD | 3541.82 | 3548.26 |
| Tổng lỗ USD | 1553.61 | 1504.52 |
| Số lệnh lỗ từ 10 USD | 53 | 52 |
| Tổng lỗ nhóm này USD | 883.47 | 877.12 |
| Lệnh tệ nhất USD | -24.47 | -24.56 |

Net tăng 55.53 USD. Khi đối chiếu điểm vào, 47 lệnh của RC9 có net -30.46 USD không còn xuất hiện. Có 16 lệnh mới với net 13.58 USD. Tổng chênh lệch trên 2464 lệnh ghép được là 11.49 USD. [Chi tiết ghép lệnh](Matching.csv).

## Đối chiếu RC9 Stack và Pair

| Cấu hình | Lệnh | Net USD | PF | DD % | Net bỏ tháng 9 | PF bỏ tháng 9 | Δ net so với Pair |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Pause | 2480 | 2043.74 | 2.3584 | 0.7345 | 1863.45 | 2.3703 | 59.88 |
| Gate | 2481 | 2022.69 | 2.3334 | 0.7351 | 1842.88 | 2.3427 | 38.83 |
| Soft | 2491 | 2010.97 | 2.3167 | 0.7358 | 1831.26 | 2.3242 | 27.11 |
| Wide | 2469 | 1916.37 | 2.2979 | 0.7398 | 1738.09 | 2.3035 | -67.49 |
| Blend | 2475 | 1963.36 | 2.2960 | 0.7346 | 1784.37 | 2.3014 | -20.50 |
| RC9 Stack | 2511 | 1988.21 | 2.2797 | 0.7363 | 1808.91 | 2.2834 | 4.35 |
| RC9 Pair | 2530 | 1983.86 | 2.2679 | 0.7366 | 1804.67 | 2.2704 | 0.00 |
| Buffer | 2509 | 1940.02 | 2.2529 | 0.7333 | 1761.69 | 2.2539 | -43.84 |
| Deep | 2497 | 1884.72 | 2.2475 | 0.7392 | 1706.89 | 2.2475 | -99.14 |
| Tight | 2506 | 1912.58 | 2.2241 | 0.7401 | 1734.25 | 2.2217 | -71.28 |

Đã chạy lại Stack và so khớp từng lệnh với RC9. Pair dùng sổ lệnh và chỉ số đã lưu từ vòng RC9. Các cột bỏ tháng 9 loại lệnh theo ngày mở, giữ nguyên các lệnh khác. [Chi tiết sáu kỳ](Benchmark.csv).

## Hai nhóm được thử nghiệm

| Cấu hình | Nhóm | Lệnh | Net USD | PF | Số lỗ ≥ 10 USD | Tổng lỗ nhóm này USD |
| --- | --- | --- | --- | --- | --- | --- |
| Pause | E07 BUY | 29 | 198.61 | 2.8228 | 6 | 95.82 |
| Pause | E04 SELL | 133 | 84.05 | 3.8434 | 0 | 0.00 |
| RC9 Stack | E07 BUY | 30 | 181.12 | 2.4995 | 7 | 107.74 |
| RC9 Stack | E04 SELL | 169 | 69.74 | 2.0081 | 0 | 0.00 |

| Kỳ hoặc nhóm | Lệnh | Net USD | PF | Δ net với RC9 | Δ PF |
| --- | --- | --- | --- | --- | --- |
| H1 | 1299 | 865.99 | 2.3868 | 48.09 | 0.1776 |
| H2 | 1181 | 1177.75 | 2.3382 | 7.44 | 0.0041 |
| NoDec | 2279 | 1853.10 | 2.4026 | 54.80 | 0.0910 |
| NoSep | 2285 | 1863.45 | 2.3703 | 54.54 | 0.0869 |
| E04Sell | 133 | 84.05 | 3.8434 | 14.31 | 1.8353 |
| E07Buy | 29 | 198.61 | 2.8228 | 17.49 | 0.3233 |
| Other | 2318 | 1761.08 | 2.2892 | 23.73 | 0.0151 |

H1 và H2 chia theo nửa năm. NoDec loại tháng 12, NoSep loại tháng 9. E04Sell và E07Buy chỉ gồm tín hiệu thuần. Other gồm mọi lệnh ngoài hai nhóm này.

## Sàng lọc

| Cấu hình | Lệnh 2026 | Net 2026 | PF 2026 | DD % | PF 2025 | PF 08–15/12 | PF 16–17/12 | Đạt bộ tiêu chí |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Pause | 2480 | 2043.74 | 2.3584 | 0.7345 | 1.3061 | 1.7835 | 1.1185 | Đạt |
| Gate | 2481 | 2022.69 | 2.3334 | 0.7351 | 1.3000 | 1.7835 | 1.1185 | — |
| Soft | 2491 | 2010.97 | 2.3167 | 0.7358 | 1.2988 | 1.7835 | 1.1185 | — |
| Wide | 2469 | 1916.37 | 2.2979 | 0.7398 | 1.2893 | 1.7835 | 1.1185 | — |
| Blend | 2475 | 1963.36 | 2.2960 | 0.7346 | 1.2770 | 1.7835 | 1.1185 | — |
| RC9 | 2511 | 1988.21 | 2.2797 | 0.7363 | 1.2995 | 1.7835 | 1.1185 | — |
| Buffer | 2509 | 1940.02 | 2.2529 | 0.7333 | 1.2754 | 1.7835 | 1.1185 | — |
| Deep | 2497 | 1884.72 | 2.2475 | 0.7392 | 1.2856 | 1.7835 | 1.1185 | — |
| Tight | 2506 | 1912.58 | 2.2241 | 0.7401 | 1.3136 | 1.7835 | 1.1185 | — |

Mục tiêu của vòng là PF liên tục từ 2,30, tăng net và giảm lỗ trong kỳ yếu của RC9. [Screen.csv](Screen.csv) ghi các điều kiện chưa đạt. Hai cột PF tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

| Kỳ chạy | Lệnh | Net RC9 | Net RC10 | PF RC9 | PF RC10 | DD RC10 % |
| --- | --- | --- | --- | --- | --- | --- |
| Dec16 | 12 | 2.34 | 2.34 | 1.1185 | 1.1185 | 0.2814 |
| Dec08 | 86 | 52.25 | 52.25 | 1.7835 | 1.7835 | 0.5029 |
| H124 | 4 | 5.70 | 5.70 | 571.0000 | 571.0000 | 0.1831 |
| H224 | 370 | 103.13 | 113.95 | 1.4907 | 1.5765 | 0.4063 |
| Y25 | 2456 | 588.55 | 596.87 | 1.2995 | 1.3061 | 1.2156 |
| Y26 | 2480 | 1988.21 | 2043.74 | 2.2797 | 2.3584 | 0.7345 |

## Thử bổ sung thời gian chờ E07

Pause dùng bộ lọc Gate và dừng nhận E07 BUY mới 30 phút sau khi đóng hết một E07 BUY lỗ ròng. Giả thuyết này được bổ sung sau khi quan sát một trường hợp trong năm 2025 và một trường hợp trong năm 2026. Mẫu quá nhỏ để xác nhận độ ổn định.

| Kỳ | Tín hiệu bị chặn | Số giây từ lệnh lỗ | Net Gate | Net Pause | Δ net | PF Gate | PF Pause |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Dec16 | 0 | — | 2.34 | 2.34 | 0.00 | 1.1185 | 1.1185 |
| Dec08 | 0 | — | 52.25 | 52.25 | 0.00 | 1.7835 | 1.7835 |
| H124 | 0 | — | 5.70 | 5.70 | 0.00 | 571.0000 | 571.0000 |
| H224 | 0 | — | 113.95 | 113.95 | 0.00 | 1.5765 | 1.5765 |
| Y25 | 1 | 140 | 587.43 | 596.87 | 9.44 | 1.3000 | 1.3061 |
| Y26 | 1 | 643 | 2022.69 | 2043.74 | 21.05 | 2.3334 | 2.3584 |

## Độ ổn định

### Tác động khi tăng dừng lỗ E07 từ 1,50 lên 1,75 ATR trên Gate

| Năm | Δ net Blend − Gate | Tháng tốt hơn | Tháng kém hơn | Δ net bỏ tháng tốt nhất | Δ net P5 | Δ net P95 |
| --- | --- | --- | --- | --- | --- | --- |
| 2026 | -59.33 | 2 | 10 | -60.15 | -89.98 | -31.95 |
| 2025 | -53.84 | 2 | 10 | -66.67 | -119.01 | 7.08 |

So sánh hai cấu hình chạy riêng. P5 và P95 tính từ 10.000 mẫu ghép cặp theo khối 20 ngày có lệnh. Khoảng chứa 0 cho thấy dấu của chênh lệch có thể thay đổi theo mẫu. [Xem cả khối 5 ngày](StopImpact.csv).

### Tách giai đoạn

| Theo ngày mở lệnh liên tục | Lệnh RC10 | Net RC9 | Net RC10 | PF RC9 | PF RC10 |
| --- | --- | --- | --- | --- | --- |
| JanNov | 2279 | 1798.30 | 1853.10 | 2.3116 | 2.4026 |
| Dec01_07 | 98 | 128.04 | 128.28 | 2.6570 | 2.6482 |
| Dec08_15 | 89 | 59.19 | 59.50 | 1.7263 | 1.7277 |
| Dec16_17 | 14 | 2.68 | 2.86 | 1.1128 | 1.1204 |
| ToDec07 | 2377 | 1926.34 | 1981.38 | 2.3300 | 2.4163 |
| ToDec15 | 2466 | 1985.53 | 2040.88 | 2.2979 | 2.3783 |

- Chênh lệch net so với RC9 trong hai ngày 16–17/12 là 0.18 USD. Đến hết 15/12, chênh lệch là 55.35 USD, riêng tháng 1–11 là 54.80 USD.
- RC10 có 12/12 tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất 2.2563 khi bỏ 2026-04. [Xem từng tháng](Blocks.csv).
- Trong 232 cửa sổ 20 ngày có lệnh, RC10 có 225 cửa sổ lãi so với 225 của RC9. Net cao hơn trong 153 cửa sổ và thấp hơn trong 79. Kỳ tệ nhất đạt -23.86 USD so với -18.16 USD. Các cửa sổ chồng lấn nhau.
- Soft nới ngưỡng lọc của Gate và đạt PF liên tục 2.3167. Wide kết hợp Gate với SL 2 ATR và đạt PF 2.2979. Cả hai được đánh giá cùng kỳ phát triển. Chưa có forward độc lập.

## Kiểm tra cố định từ 09/02 đến 05/03/2026

| Cấu hình | Net kỳ cố định | PF kỳ cố định | E07 BUY | E04 SELL | Phần còn lại | Net 20 ngày thấp nhất | Bắt đầu | Kết thúc |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Pause | -12.46 | 0.9259 | -41.58 | -0.90 | 30.02 | -23.86 | 2026-05-21 | 2026-06-17 |
| Gate | -28.68 | 0.8422 | -55.45 | -0.90 | 27.67 | -23.88 | 2026-05-21 | 2026-06-17 |
| Soft | -38.90 | 0.7920 | -55.45 | 0.24 | 16.31 | -22.33 | 2026-05-21 | 2026-06-17 |
| Wide | -23.64 | 0.8608 | -43.34 | -0.95 | 20.65 | -10.81 | 2026-07-03 | 2026-08-05 |
| Blend | -39.45 | 0.7886 | -56.99 | -0.95 | 18.49 | -24.65 | 2026-05-21 | 2026-06-17 |
| RC9 Stack | -35.65 | 0.8063 | -53.69 | 0.74 | 17.30 | -18.16 | 2026-05-21 | 2026-06-17 |
| Buffer | -37.28 | 0.7977 | -55.22 | 0.74 | 17.20 | -19.20 | 2026-05-21 | 2026-06-17 |
| Deep | -24.70 | 0.8534 | -41.70 | 0.50 | 16.50 | -10.85 | 2026-07-03 | 2026-08-05 |
| Tight | -25.26 | 0.8546 | -42.82 | 0.74 | 16.82 | -13.07 | 2026-05-21 | 2026-06-17 |

Giai đoạn cố định là cửa sổ yếu nhất đã thấy ở RC9. Cửa sổ yếu nhất của cấu hình khác có thể rơi vào thời gian khác. [Phân bổ lỗ](FixedStress.csv) · [Đối chiếu điểm vào theo setup](EntryChanges.csv)

## Cửa sổ 20 ngày có lệnh tệ nhất

Trong giai đoạn 2026-05-21 đến 2026-06-17, Pause có 137 lệnh, PF 0.8211, net -23.86 USD. Stack trên đúng các ngày đó đạt -18.16 USD. Nhóm lỗ nhiều nhất là PB23 SELL. Nhóm giảm net nhiều nhất so với Stack là E04 SELL, chênh lệch -5.62 USD.

| Tín hiệu | Lệnh RC9 | Lệnh RC10 | Net RC9 | Net RC10 | Δ net |
| --- | --- | --- | --- | --- | --- |
| PB23 SELL | 17 | 17 | -22.05 | -22.09 | -0.04 |
| E01 SELL | 10 | 10 | -10.99 | -10.87 | 0.12 |
| E07 BUY | 2 | 2 | -9.83 | -9.85 | -0.02 |
| E01 BUY | 9 | 9 | -8.05 | -8.52 | -0.47 |
| PB200+E01 SELL | 2 | 2 | -6.70 | -6.70 | 0.00 |
| PB23+PB200 SELL | 1 | 1 | -5.92 | -5.92 | 0.00 |

Bảng hiển thị sáu nhóm có net thấp nhất. Các nhóm tín hiệu trùng được tách riêng theo chiều. Xem [toàn bộ cửa sổ yếu](StressSummary.csv) và [phân tích từng nhóm](StressDetails.csv).

## Độ nhạy với các ngày giao dịch

| Cấu hình | Tháng đóng góp tốt nhất | Δ net tháng này | Δ net bỏ tháng này | Số tháng tốt hơn | Số tháng kém hơn |
| --- | --- | --- | --- | --- | --- |
| Pause | 2026-01 | 23.66 | 31.87 | 9 | 3 |
| Gate | 2026-01 | 23.66 | 10.82 | 9 | 3 |
| Soft | 2026-01 | 18.50 | 4.26 | 10 | 2 |
| Wide | 2026-01 | 13.88 | -85.72 | 2 | 10 |
| Blend | 2026-01 | 18.08 | -42.93 | 5 | 7 |
| Buffer | 2026-11 | 0.73 | -48.92 | 2 | 10 |
| Deep | 2026-06 | 2.95 | -106.44 | 1 | 11 |
| Tight | 2026-02 | 7.36 | -82.99 | 4 | 7 |

Đo mức tăng net so với RC9 theo tháng mở lệnh. Cột bỏ tháng cho biết chênh lệch còn lại nếu loại cùng tháng ở cả hai cấu hình. [Chi tiết](MonthlyDelta.csv).

| Cấu hình | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất | Ngày tốt hơn | Ngày kém hơn |
| --- | --- | --- | --- | --- | --- | --- |
| Blend | -24.85 | -33.71 | -50.82 | -63.56 | 36 | 96 |
| Buffer | -48.19 | -49.40 | -51.09 | -51.76 | 36 | 118 |
| Deep | -103.49 | -137.96 | -155.64 | -157.77 | 36 | 158 |
| Gate | 34.48 | 24.10 | 6.52 | -9.83 | 106 | 46 |
| Pause | 55.53 | 43.25 | 24.01 | 6.88 | 114 | 47 |
| Soft | 22.76 | 12.14 | -4.99 | -13.97 | 90 | 41 |
| Tight | -75.63 | -80.05 | -85.74 | -91.00 | 43 | 119 |
| Wide | -71.84 | -106.41 | -130.47 | -147.73 | 38 | 138 |

Các cột bỏ ngày đo phần chênh lệch net còn lại sau khi loại những ngày đóng góp nhiều nhất cho mức cải thiện. Ngày được xếp theo chênh lệch giữa hai cấu hình.

| Cấu hình | Số ngày/khối | PF P5 | PF P50 | PF P95 | Δ net P5 | Δ net P95 | Mẫu có net tốt hơn RC9 (%) | Mẫu đạt PF 2,30 (%) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Blend | 5 | 1.8842 | 2.2988 | 2.8527 | -65.23 | 15.95 | 15.63 | 49.84 |
| Blend | 20 | 1.9080 | 2.2951 | 2.8920 | -75.26 | 25.63 | 20.18 | 49.22 |
| Buffer | 5 | 1.8560 | 2.2546 | 2.7737 | -75.83 | -24.53 | 0 | 43.72 |
| Buffer | 20 | 1.8898 | 2.2496 | 2.7965 | -77.52 | -23.55 | 0 | 42.79 |
| Deep | 5 | 1.8752 | 2.2488 | 2.7391 | -227.71 | 10.37 | 6.9 | 42.17 |
| Deep | 20 | 1.9130 | 2.2428 | 2.7541 | -221.15 | -5.19 | 4.14 | 40.8 |
| Gate | 5 | 1.9135 | 2.3369 | 2.8988 | 0.72 | 72.68 | 95.43 | 54.88 |
| Gate | 20 | 1.9468 | 2.3322 | 2.9374 | -5.24 | 82.40 | 91.73 | 54.64 |
| Pause | 5 | 1.9380 | 2.3630 | 2.9257 | 12.47 | 104.10 | 98.88 | 58.15 |
| Pause | 20 | 1.9746 | 2.3565 | 2.9591 | 6.12 | 111.27 | 97.19 | 58.13 |
| Soft | 5 | 1.8996 | 2.3192 | 2.8761 | -5.29 | 55.18 | 90.08 | 52.64 |
| Soft | 20 | 1.9329 | 2.3149 | 2.9143 | -8.33 | 62.57 | 86.12 | 52.28 |
| Tight | 5 | 1.8464 | 2.2247 | 2.7185 | -187.30 | 8.80 | 9.56 | 39.19 |
| Tight | 20 | 1.8825 | 2.2178 | 2.7258 | -187.40 | 9.15 | 9.23 | 37.56 |
| RC9 | 5 | 1.8766 | 2.2818 | 2.8069 | 0.00 | 0.00 | — | 47.49 |
| RC9 | 20 | 1.9156 | 2.2762 | 2.8274 | 0.00 | 0.00 | — | 46.57 |
| Wide | 5 | 1.9095 | 2.3002 | 2.8236 | -191.62 | 38.38 | 15.01 | 50.02 |
| Wide | 20 | 1.9411 | 2.2913 | 2.8558 | -186.41 | 21.53 | 11.96 | 48.86 |

Mỗi hàng dùng 10.000 mẫu ghép cặp theo khối ngày mở lệnh. Các phân vị mô tả độ nhạy trên dữ liệu từng dùng để chọn quy tắc. Không suy ra xác suất thắng trong tương lai. [Cách tính](README.md) · [Dữ liệu](Resampling.csv)

## Tách lệnh nhiều tín hiệu thành COMBINED

| Setup | Lệnh | Net RC9 | Net RC10 | PF RC9 | PF RC10 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 704 | 282.49 | 285.61 | 2.0607 | 2.0699 |
| PB200 | 62 | 33.71 | 36.14 | 3.2428 | 3.4045 |
| E01 | 449 | 152.69 | 154.96 | 2.2370 | 2.2495 |
| E02 | 164 | 103.22 | 106.53 | 2.2729 | 2.3082 |
| E03 | 8 | -0.32 | -0.32 | 0.9194 | 0.9194 |
| E04 | 241 | 178.01 | 192.56 | 2.3643 | 3.1202 |
| E05 | 0 | 0.00 | 0.00 | — | — |
| E06 | 0 | 0.00 | 0.00 | — | — |
| E07 | 29 | 181.12 | 198.61 | 2.4995 | 2.8228 |
| SWEEP | 166 | 782.62 | 787.59 | 2.5739 | 2.5785 |
| COMBINED | 657 | 274.67 | 282.06 | 1.8713 | 1.8972 |

E05 và E06 chỉ xuất hiện cùng các tín hiệu khác. Đánh giá riêng E03 thuần vì kết quả có thể khác khi tính cả lệnh nhiều tín hiệu.

## Bao gồm tín hiệu trùng

| Setup | Lệnh | Net RC9 | Net RC10 | PF RC9 | PF RC10 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 1054 | 403.25 | 410.25 | 1.8983 | 1.9190 |
| PB200 | 310 | 142.63 | 148.16 | 2.2130 | 2.2511 |
| E01 | 701 | 278.02 | 281.22 | 2.1626 | 2.1623 |
| E02 | 164 | 103.22 | 106.53 | 2.2729 | 2.3082 |
| E03 | 11 | 6.11 | 6.16 | 2.1190 | 2.1282 |
| E04 | 667 | 349.73 | 369.50 | 1.9885 | 2.1818 |
| E05 | 4 | 4.36 | 4.43 | — | — |
| E06 | 61 | 29.30 | 31.78 | 3.4768 | 3.6864 |
| E07 | 29 | 181.12 | 198.61 | 2.4995 | 2.8228 |
| SWEEP | 166 | 782.62 | 787.59 | 2.5739 | 2.5785 |

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. E05 chỉ có 4 lệnh thắng. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
