# SP500ema 1.094 · RC13 Blend

[So sánh tương tác](Report.html) · [Preset Blend](Tester/US500m-M1-1.094-Blend.set) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được 5. Chỉ chạy Strategy Tester.

**Blend** đứng đầu về PF trong nhóm đạt tiêu chí. Cấu hình này cũng có net cao nhất trong tám cấu hình mới. Xem [kế hoạch kiểm chứng](Forward.md) để đối chiếu với RC12 trên dữ liệu mới.

[Kiểm tra trên dữ liệu 18/12/2026](Day/Review.md) · Ngày này được giữ riêng khi xếp hạng.

## Kết quả liên tục

| Chỉ tiêu | RC12 Soft | RC13 Blend |
| --- | --- | --- |
| Net USD | 2135.65 | 2192.11 |
| PF | 2.5083 | 2.6819 |
| Số lệnh | 2447 | 2410 |
| Lệnh/ngày trên 301 ngày hợp lệ | 8.13 | 8.01 |
| Tỷ lệ thắng % | 89.70 | 90.08 |
| Drawdown equity % | 0.735 | 0.6625 |
| Tổng lãi USD | 3551.57 | 3495.43 |
| Tổng lỗ USD | 1415.92 | 1303.32 |
| Số lệnh lỗ từ 10 USD | 46 | 42 |
| Tổng lỗ nhóm này USD | 815.12 | 728.83 |
| Lệnh tệ nhất USD | -24.75 | -24.84 |

Net tăng 56.46 USD. Khi đối chiếu điểm vào, 52 lệnh của RC12 có net -21.95 USD không còn xuất hiện. Có 15 lệnh mới với net 13.96 USD. Tổng chênh lệch trên 2395 lệnh ghép được là 20.55 USD. [Chi tiết ghép lệnh](Matching.csv).

## Khoảng cách đến mục tiêu

| Chỉ tiêu | Mốc | Kết quả | Đánh giá |
| --- | --- | --- | --- |
| PF 2026 | ≥ 2,60 | 2.6819 | Đạt |
| Net 2026 USD | > 2.135,67 | 2192.11 | Đạt |
| DD equity 2026 | < 0,75% | 0.6625% | Đạt |
| Lệnh/ngày 2026 | ≥ 10 | 8.01 | Chưa đạt |
| PF 2025 mô phỏng | ≥ 1,50 | 1.3659 | Chưa đạt |

Hai dòng cuối theo dõi các mục tiêu ban đầu. Vòng này cho phép giảm số lệnh và chỉ yêu cầu cải thiện 2025 so với Soft để qua sàng lọc.

## Đối chiếu RC12 Soft và Full

| Cấu hình | Lệnh | Net USD | PF | DD % | Net bỏ tháng 9 | PF bỏ tháng 9 | Δ net so với Full |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Blend | 2410 | 2192.11 | 2.6819 | 0.6625 | 2005.33 | 2.7269 | 67.53 |
| Firm | 2386 | 2143.48 | 2.6370 | 0.6778 | 1957.12 | 2.6739 | 18.90 |
| Ease | 2427 | 2171.90 | 2.6310 | 0.6603 | 1990.77 | 2.6788 | 47.32 |
| Sweep | 2432 | 2159.94 | 2.6226 | 0.6575 | 1978.77 | 2.6695 | 35.36 |
| Core | 2426 | 2168.53 | 2.5624 | 0.7397 | 1981.75 | 2.5907 | 43.95 |
| Pull | 2429 | 2166.96 | 2.5569 | 0.7352 | 1980.18 | 2.5845 | 42.38 |
| Band | 2444 | 2137.10 | 2.5135 | 0.7401 | 1955.93 | 2.5447 | 12.52 |
| Snap | 2447 | 2135.65 | 2.5083 | 0.735 | 1954.48 | 2.5389 | 11.07 |
| RC12 Soft | 2447 | 2135.65 | 2.5083 | 0.735 | 1954.48 | 2.5389 | 11.07 |
| RC12 Full | 2431 | 2124.58 | 2.5009 | 0.7354 | 1943.48 | 2.5305 | 0.00 |

Chạy lại Soft trong cùng phiên với RC13. So khớp thời gian, tín hiệu và chiều của từng vị thế với RC12. [Đối chiếu net](Replay.md). Full dùng sổ lệnh và chỉ số đã lưu từ vòng RC12. Các cột bỏ tháng 9 loại lệnh theo ngày mở, giữ nguyên các lệnh khác. [Chi tiết sáu kỳ](Benchmark.csv).

## Các nhóm được thử nghiệm

| Cấu hình | Nhóm | Lệnh | Net USD | PF | Số lỗ ≥ 10 USD | Tổng lỗ nhóm này USD |
| --- | --- | --- | --- | --- | --- | --- |
| Blend | E03 BUY | 4 | 3.08 | 26.6667 | 0 | 0.00 |
| Blend | E03 SELL | 1 | -0.05 | 0.0000 | 0 | 0.00 |
| Blend | PB23 SELL | 546 | 243.52 | 2.3750 | 1 | 16.30 |
| Blend | SWEEP SELL | 105 | 604.92 | 2.5670 | 17 | 350.92 |
| Blend | E04 BUY | 104 | 145.42 | 6.9258 | 1 | 17.30 |
| RC12 Soft | E03 BUY | 7 | -0.32 | 0.9194 | 0 | 0.00 |
| RC12 Soft | E03 SELL | 1 | -0.05 | 0.0000 | 0 | 0.00 |
| RC12 Soft | PB23 SELL | 567 | 230.00 | 2.1402 | 2 | 34.23 |
| RC12 Soft | SWEEP SELL | 121 | 579.46 | 2.2318 | 20 | 419.28 |
| RC12 Soft | E04 BUY | 104 | 145.42 | 6.9258 | 1 | 17.30 |

| Kỳ hoặc nhóm | Lệnh | Net USD | PF | Δ net với RC12 | Δ PF |
| --- | --- | --- | --- | --- | --- |
| H1 | 1270 | 957.54 | 2.8193 | 1.55 | 0.0078 |
| H2 | 1140 | 1234.57 | 2.5889 | 54.91 | 0.2608 |
| JanOct | 1890 | 1577.63 | 2.6918 | -1.87 | 0.0127 |
| NovDec | 520 | 614.48 | 2.6573 | 58.33 | 0.4870 |
| NoDec | 2220 | 1967.16 | 2.6859 | 23.55 | 0.1076 |
| NoSep | 2217 | 2005.33 | 2.7269 | 50.85 | 0.1880 |
| E04Buy | 104 | 145.42 | 6.9258 | 0.00 | 0.0000 |
| E03 | 5 | 3.03 | 18.8235 | 3.40 | 17.9155 |
| SweepSell | 105 | 604.92 | 2.5670 | 25.46 | 0.3352 |
| PullSell | 546 | 243.52 | 2.3750 | 13.52 | 0.2348 |
| Other | 1650 | 1195.22 | 2.6705 | 14.08 | 0.0191 |

H1 và H2 chia theo nửa năm. NoDec loại tháng 12, NoSep loại tháng 9. E04Buy chỉ gồm E04 BUY thuần. E03 gộp hai chiều thuần. PullSell và SweepSell là PB23 SELL và SWEEP SELL thuần. Other là phần còn lại.

### Đối chiếu các nhóm theo chiều qua hai năm

| Tổ hợp và chiều | Lệnh 2025 | Net 2025 | PF 2025 | Lệnh 2026 | Net 2026 | PF 2026 |
| --- | --- | --- | --- | --- | --- | --- |
| E04 BUY | 127 | -19.93 | 0.8812 | 104 | 145.42 | 6.9258 |
| PB23 SELL | 274 | 38.66 | 1.2075 | 546 | 243.52 | 2.3750 |
| SWEEP SELL | 35 | 78.53 | 1.5478 | 105 | 604.92 | 2.5670 |
| E03 BUY | 1 | 0.21 | — | 4 | 3.08 | 26.6667 |
| E03 SELL | 0 | 0.00 | — | 1 | -0.05 | 0.0000 |

Các hàng dùng đúng tổ hợp tín hiệu khi mở vị thế. RC12 Soft chỉ có 8 lệnh E03 thuần năm 2026. Mẫu nhỏ và ít lệnh thua có thể khiến PF biến động lớn. Cần kiểm tra thêm điều kiện thị trường và khác biệt giữa hai nguồn tick trước khi điều chỉnh. [Toàn bộ tổ hợp](ExactSignals.csv).

| Năm | Tổ hợp | Net Soft | Net Blend | Δ net | Lệnh bỏ | Lệnh mới | Δ net trên lệnh giữ |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 2025 | E04 BUY | -45.11 | -19.93 | 25.18 | 0 | 2 | 34.09 |
| 2025 | E03 BUY | 0.21 | 0.21 | 0.00 | 0 | 0 | 0.00 |
| 2025 | E03 SELL | 0.00 | 0.00 | 0.00 | 0 | 0 | 0.00 |
| 2025 | PB23 SELL | 38.87 | 38.66 | -0.21 | 2 | 2 | 0.13 |
| 2025 | SWEEP SELL | 70.78 | 78.53 | 7.75 | 3 | 1 | 0.11 |
| 2026 | E04 BUY | 145.42 | 145.42 | 0.00 | 0 | 0 | 0.00 |
| 2026 | E03 BUY | -0.32 | 3.08 | 3.40 | 3 | 0 | 0.00 |
| 2026 | E03 SELL | -0.05 | -0.05 | 0.00 | 0 | 0 | 0.00 |
| 2026 | PB23 SELL | 230.00 | 243.52 | 13.52 | 32 | 11 | -3.09 |
| 2026 | SWEEP SELL | 579.46 | 604.92 | 25.46 | 17 | 1 | 11.31 |

Các lệnh giữ được ghép theo phút mở, chiều và tổ hợp. Quy tắc thoát sớm có thể giải phóng chỗ cho lệnh mới. Bảng trên chỉ gồm các nhóm mục tiêu nên tổng thay đổi có thể khác chênh lệch toàn hệ thống.

## Sàng lọc

| Cấu hình | Lệnh 2026 | Net 2026 | PF 2026 | DD % | PF 2025 | PF 08–15/12 | PF 16–17/12 | Đạt bộ tiêu chí |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Blend | 2410 | 2192.11 | 2.6819 | 0.6625 | 1.3659 | 1.5695 | — | Đạt |
| Firm | 2386 | 2143.48 | 2.6370 | 0.6778 | 1.3661 | 1.5595 | — | Đạt |
| Ease | 2427 | 2171.90 | 2.6310 | 0.6603 | 1.3549 | 1.7071 | — | Đạt |
| Sweep | 2432 | 2159.94 | 2.6226 | 0.6575 | 1.3489 | 1.4537 | — | — |
| Core | 2426 | 2168.53 | 2.5624 | 0.7397 | 1.3620 | 1.9247 | 1.1185 | — |
| Pull | 2429 | 2166.96 | 2.5569 | 0.7352 | 1.3448 | 1.8606 | 1.1185 | — |
| Band | 2444 | 2137.10 | 2.5135 | 0.7401 | 1.3450 | 1.8438 | 1.1185 | — |
| Snap | 2447 | 2135.65 | 2.5083 | 0.735 | 1.3623 | 1.7835 | 1.1185 | — |
| RC12 | 2447 | 2135.65 | 2.5083 | 0.735 | 1.3450 | 1.7835 | 1.1185 | — |

Mục tiêu 2026 là PF ≥ 2,60, net > 2.135,67 USD, DD < 0,75% và qua sàng lọc. [Screen.csv](Screen.csv) ghi các điều kiện chưa đạt. Hai cột PF tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

| Kỳ chạy | Lệnh | Net RC12 | Net RC13 | PF RC12 | PF RC13 | DD RC13 % |
| --- | --- | --- | --- | --- | --- | --- |
| Dec16 | 10 | 2.34 | 22.50 | 1.1185 | — | 0.2523 |
| Dec08 | 81 | 52.25 | 35.39 | 1.7835 | 1.5695 | 0.4745 |
| H124 | 4 | 5.70 | 5.70 | 571.0000 | 571.0000 | 0.1831 |
| H224 | 351 | 103.16 | 103.16 | 1.5203 | 1.5203 | 0.4147 |
| Y25 | 2383 | 648.39 | 680.19 | 1.3450 | 1.3659 | 0.7558 |
| Y26 | 2410 | 2135.65 | 2192.11 | 2.5083 | 2.6819 | 0.6625 |

## Kiểm tra độ nhạy của các quy tắc mới

Snap thoát sớm E04 BUY sau một phút. Band lọc E03 thuần theo giá và chi phí. Pull xử lý PB23 SELL khi EMA200 giảm chậm. Sweep tránh SWEEP SELL khi biến động lớn và Bid đã dưới EMA23. Core gồm Snap, Band và Pull. Blend thêm Sweep vào Core. Ease và Firm thử các ngưỡng lân cận.

| Tên | Net 2025 | PF 2025 | DD 2025 % | Net 2026 | PF 2026 | DD 2026 % | Sàng lọc |
| --- | --- | --- | --- | --- | --- | --- | --- |
| RC12 Soft | 648.39 | 1.3450 | 0.809 | 2135.65 | 2.5083 | 0.735 | Chuẩn |
| Snap | 673.22 | 1.3623 | 0.7556 | 2135.65 | 2.5083 | 0.735 | noSep, net, largeLoss |
| Band | 648.39 | 1.3450 | 0.809 | 2137.10 | 2.5135 | 0.7401 | 2025, largeLoss |
| Pull | 648.05 | 1.3448 | 0.809 | 2166.96 | 2.5569 | 0.7352 | 2025 |
| Sweep | 655.84 | 1.3489 | 0.809 | 2159.94 | 2.6226 | 0.6575 | Dec08 |
| Core | 672.88 | 1.3620 | 0.7556 | 2168.53 | 2.5624 | 0.7397 | PASS |
| Blend | 680.19 | 1.3659 | 0.7558 | 2192.11 | 2.6819 | 0.6625 | PASS |
| Ease | 663.04 | 1.3549 | 0.7571 | 2171.90 | 2.6310 | 0.6603 | PASS |
| Firm | 675.71 | 1.3661 | 0.7588 | 2143.48 | 2.6370 | 0.6778 | PASS |

## Độ ổn định

### Các tháng cuối kỳ có quyết định kết quả không?

| Cấu hình | Δ net tháng 1–10 | PF tháng 1–10 | Δ net tháng 11–12 | Δ net sau khi bỏ ba ngày tốt nhất | PF thêm 0,05 USD/lệnh | Đạt mục tiêu vòng |
| --- | --- | --- | --- | --- | --- | --- |
| Blend | -1.87 | 2.6918 | 58.33 | -26.73 | 2.5748 | Đạt |
| Firm | -42.01 | 2.6333 | 49.84 | -74.90 | 2.5315 | Đạt |
| Ease | -6.80 | 2.6762 | 43.05 | -40.63 | 2.5257 | Đạt |
| Sweep | 0.00 | 2.6791 | 24.29 | -48.58 | 2.5170 | — |
| Core | -1.87 | 2.6918 | 34.75 | -8.20 | 2.4620 | — |
| Pull | -1.87 | 2.6918 | 33.18 | -9.77 | 2.4566 | — |
| Band | 0.00 | 2.6791 | 1.45 | -1.11 | 2.4142 | — |
| Snap | 0.00 | 2.6791 | 0.00 | 0.00 | 2.4092 | — |

Các cột Δ so với RC12 Soft cùng kỳ năm 2026. Kỳ cuối tính đến hết 17/12. Các nhóm ngày được chọn sau khi xem kết quả nên chỉ dùng để đánh giá độ nhạy.

### Độ nhạy với chi phí phát sinh

| Chi phí thêm mỗi lệnh USD | Net 2026 USD | PF 2026 | PF ≥ 2,50 |
| --- | --- | --- | --- |
| 0.00 | 2192.11 | 2.6819 | Đạt |
| 0.01 | 2168.01 | 2.6604 | Đạt |
| 0.02 | 2143.91 | 2.6389 | Đạt |
| 0.05 | 2071.61 | 2.5748 | Đạt |
| 0.10 | 1951.11 | 2.4679 | Chưa đạt |

Giữ nguyên sổ giao dịch, trừ thêm chi phí cố định bằng USD trên mỗi vị thế đã đóng và tính lại PF theo dấu từng kết quả mới. Đây là các kịch bản giả định. Không thay đổi độ trễ 200 ms và không chạy lại khớp lệnh. [Toàn bộ kịch bản](FeeSensitivity.csv).

### Loại cùng ngày ở ba phiên bản

| Năm | Kịch bản | Số ngày bỏ | Net RC13 | PF RC13 | Δ net với RC12 | Δ net với RC11 |
| --- | --- | --- | --- | --- | --- | --- |
| 2025 | Toàn kỳ | 0 | 680.19 | 1.3659 | 31.80 | 54.23 |
| 2025 | Bỏ 3 ngày RC12 | 3 | 696.20 | 1.3834 | 31.79 | 33.13 |
| 2025 | Bỏ 3 ngày RC13 | 3 | 650.12 | 1.3517 | -6.55 | 16.25 |
| 2025 | Bỏ cả hai nhóm | 6 | 666.13 | 1.3690 | -6.56 | -4.85 |
| 2026 | Toàn kỳ | 0 | 2192.11 | 2.6819 | 56.46 | 109.71 |
| 2026 | Bỏ 3 ngày RC12 | 3 | 2162.81 | 2.7026 | 54.53 | 63.14 |
| 2026 | Bỏ 3 ngày RC13 | 3 | 2112.25 | 2.6281 | -26.73 | 26.54 |
| 2026 | Bỏ cả hai nhóm | 6 | 2082.95 | 2.6475 | -28.66 | -20.03 |

Chọn ba ngày đóng góp nhiều nhất cho RC12 Soft so với RC11 Entry và ba ngày đóng góp nhiều nhất cho Blend so với RC12 Soft. Khi loại cả hai nhóm, ngày trùng chỉ tính một lần. [Danh sách ngày](ExcludedDays.csv).

### Ảnh hưởng của thoát sớm E04 BUY sau một phút

| Năm | Số lần thoát sớm của Blend | Net các lệnh này USD | Thời gian giữ từng lệnh (giây) |
| --- | --- | --- | --- |
| 2025 | 4 | -6.71 | 60, 60, 60, 60 |
| 2026 | 0 | 0.00 | — |

Net các lệnh đã thoát sớm chưa cho biết hiệu quả của quy tắc. Bảng kế tiếp đo riêng tác động của Sweep bằng cách đối chiếu Blend và Core ở cùng ngưỡng. Hai cấu hình chỉ khác bộ lọc SWEEP SELL. [Sổ vị thế](Positions.csv).

| Năm | Δ net Blend − Core | Tháng tốt hơn | Tháng kém hơn | Δ net bỏ tháng tốt nhất | Δ net P5 | Δ net P95 |
| --- | --- | --- | --- | --- | --- | --- |
| 2026 | 23.58 | 1 | 1 | -3.51 | -20.42 | 82.35 |
| 2025 | 7.31 | 2 | 1 | -0.33 | -3.30 | 22.68 |

So sánh hai cấu hình chạy riêng. P5 và P95 tính từ 10.000 mẫu ghép cặp theo khối 20 ngày có lệnh. Khoảng chứa 0 cho thấy dấu của chênh lệch có thể thay đổi theo mẫu. [Xem cả khối 5 ngày](SweepImpact.csv).

### Tách giai đoạn

| Theo ngày mở lệnh liên tục | Lệnh RC13 | Net RC12 | Net RC13 | PF RC12 | PF RC13 |
| --- | --- | --- | --- | --- | --- |
| JanNov | 2220 | 1943.61 | 1967.16 | 2.5783 | 2.6859 |
| Dec01_07 | 93 | 129.05 | 156.90 | 2.6475 | 3.6445 |
| Dec08_15 | 85 | 60.17 | 40.71 | 1.7324 | 1.5276 |
| Dec16_17 | 12 | 2.82 | 27.34 | 1.1176 | — |
| ToDec07 | 2313 | 2072.66 | 2124.06 | 2.5824 | 2.7323 |
| ToDec15 | 2398 | 2132.83 | 2164.77 | 2.5323 | 2.6610 |

- Chênh lệch net so với RC12 trong hai ngày 16–17/12 là 24.52 USD. Đến hết 15/12, chênh lệch là 31.94 USD, riêng tháng 1–11 là 23.55 USD.
- RC13 có 12/12 tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất 2.5831 khi bỏ 2026-04. [Xem từng tháng](Blocks.csv).
- Trong 228 cửa sổ 20 ngày có lệnh, RC13 có 224 cửa sổ lãi so với 224 của RC12. Net cao hơn trong 73 cửa sổ và thấp hơn trong 54. Kỳ tệ nhất đạt -9.55 USD so với -9.7 USD. Các cửa sổ chồng lấn nhau.
- Ease nới ngưỡng của Blend và đạt PF liên tục 2.6310. Firm siết ngưỡng và đạt PF 2.6370. Cả hai được đánh giá cùng kỳ phát triển. Chưa có forward độc lập.

## Kiểm tra cố định từ 09/02 đến 05/03/2026

| Cấu hình | Net kỳ cố định | PF kỳ cố định | E04 BUY | E03 BUY | E03 SELL | PB23 SELL | SWEEP SELL | Phần còn lại | Net 20 ngày thấp nhất | Bắt đầu | Kết thúc |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Blend | -14.21 | 0.9139 | 14.25 | 0.00 | 0.00 | 9.93 | 0.00 | -38.39 | -9.55 | 2026-07-02 | 2026-08-05 |
| Firm | -26.02 | 0.8488 | 10.05 | 0.00 | 0.00 | 16.52 | 0.00 | -52.59 | -9.63 | 2026-07-02 | 2026-08-05 |
| Ease | -14.21 | 0.9139 | 14.25 | 0.00 | 0.00 | 9.93 | 0.00 | -38.39 | -9.70 | 2026-07-02 | 2026-08-05 |
| Sweep | -14.21 | 0.9139 | 14.25 | 0.00 | 0.00 | 9.93 | 0.00 | -38.39 | -9.70 | 2026-07-02 | 2026-08-05 |
| Core | -14.21 | 0.9139 | 14.25 | 0.00 | 0.00 | 9.93 | 0.00 | -38.39 | -9.55 | 2026-07-02 | 2026-08-05 |
| Pull | -14.21 | 0.9139 | 14.25 | 0.00 | 0.00 | 9.93 | 0.00 | -38.39 | -9.55 | 2026-07-02 | 2026-08-05 |
| Band | -14.21 | 0.9139 | 14.25 | 0.00 | 0.00 | 9.93 | 0.00 | -38.39 | -9.70 | 2026-07-02 | 2026-08-05 |
| Snap | -14.21 | 0.9139 | 14.25 | 0.00 | 0.00 | 9.93 | 0.00 | -38.39 | -9.70 | 2026-07-02 | 2026-08-05 |
| RC12 Soft | -14.21 | 0.9139 | 14.25 | 0.00 | 0.00 | 9.93 | 0.00 | -38.39 | -9.70 | 2026-07-02 | 2026-08-05 |

Giai đoạn tháng 2–3 được giữ từ nghiên cứu trước để đối chiếu cùng ngày. [Phân bổ lỗ](FixedStress.csv) · [Đối chiếu điểm vào theo setup](EntryChanges.csv)

## Kiểm tra trên đúng hai kỳ yếu nhất của Soft

| Từ | Đến | Net Soft | Net Blend | Δ net | PF Soft | PF Blend |
| --- | --- | --- | --- | --- | --- | --- |
| 2025-02-12 | 2025-03-10 | -38.27 | -24.04 | 14.23 | 0.7863 | 0.8552 |
| 2026-07-03 | 2026-08-05 | -12.29 | -12.14 | 0.15 | 0.7721 | 0.7749 |

Giữ cố định ngày mở lệnh theo báo cáo RC12 của từng năm để tránh so sánh các khoảng khác nhau. [Mọi cấu hình](SoftWindows.csv).

## Cửa sổ 20 ngày có lệnh tệ nhất

Trong giai đoạn 2026-07-02 đến 2026-08-05, Blend có 72 lệnh, PF 0.8256, net -9.55 USD. Soft trên đúng các ngày đó đạt -9.70 USD. Nhóm lỗ nhiều nhất là E07 BUY. Nhóm giảm net nhiều nhất so với Soft là E07 BUY, chênh lệch 0.00 USD.

| Tín hiệu | Lệnh RC12 | Lệnh RC13 | Net RC12 | Net RC13 | Δ net |
| --- | --- | --- | --- | --- | --- |
| E07 BUY | 1 | 1 | -16.37 | -16.37 | 0.00 |
| E02 SELL | 2 | 2 | -13.06 | -13.06 | 0.00 |
| E04 BUY | 7 | 7 | -5.83 | -5.83 | 0.00 |
| PB23+PB200 BUY | 6 | 6 | -2.91 | -2.91 | 0.00 |
| PB23+E03 BUY | 1 | 1 | -1.49 | -1.49 | 0.00 |
| PB200+E06 BUY | 4 | 4 | -0.66 | -0.66 | 0.00 |

Bảng hiển thị sáu nhóm có net thấp nhất. Các nhóm tín hiệu trùng được tách riêng theo chiều. Xem [toàn bộ cửa sổ yếu](StressSummary.csv) và [phân tích từng nhóm](StressDetails.csv).

## Độ nhạy với các ngày giao dịch

| Năm | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất |
| --- | --- | --- | --- | --- |
| 2026 | 56.46 | 24.75 | -26.73 | -55.98 |
| 2025 | 31.80 | 17.72 | -6.55 | -6.93 |

| Ngày mở lệnh | Net Soft | Net Blend | Δ net | Nhóm thay đổi nhiều nhất | Δ net nhóm |
| --- | --- | --- | --- | --- | --- |
| 2026-12-01 | -5.37 | 26.34 | 31.71 | PB23 SELL | 17.93 |
| 2026-11-16 | 8.28 | 35.29 | 27.01 | SWEEP SELL | 27.02 |
| 2026-12-16 | -6.24 | 18.23 | 24.47 | SWEEP SELL | 24.47 |
| 2025-02-28 | -2.94 | 11.14 | 14.08 | E04 BUY | 14.08 |
| 2025-06-02 | -18.46 | -5.26 | 13.20 | E04 BUY | 13.98 |
| 2025-10-17 | 13.12 | 24.19 | 11.07 | SWEEP SELL | 11.02 |

Ba ngày được chọn theo chênh lệch tốt nhất từng năm. Nếu bỏ ba ngày mà chênh lệch âm thì phần cải thiện phụ thuộc nhiều vào những ngày này. Nhóm có biến động lớn nhất tính theo trị tuyệt đối. [Cả ba ngày tốt nhất và ba ngày kém nhất](DailyDrivers.csv).

| Cấu hình | Tháng đóng góp tốt nhất | Δ net tháng này | Δ net bỏ tháng này | Số tháng tốt hơn | Số tháng kém hơn |
| --- | --- | --- | --- | --- | --- |
| Blend | 2026-12 | 32.91 | 23.55 | 4 | 2 |
| Firm | 2026-12 | 30.50 | -22.67 | 3 | 8 |
| Ease | 2026-12 | 44.37 | -8.12 | 3 | 3 |
| Sweep | 2026-11 | 27.15 | -2.86 | 1 | 1 |
| Core | 2026-12 | 36.42 | -3.54 | 3 | 3 |
| Pull | 2026-12 | 33.86 | -2.55 | 3 | 3 |
| Band | 2026-12 | 2.50 | -1.05 | 1 | 1 |
| Snap | 2026-01 | 0.00 | 0.00 | 0 | 0 |

Đo mức tăng net so với RC12 theo tháng mở lệnh. Cột bỏ tháng cho biết chênh lệch còn lại nếu loại cùng tháng ở cả hai cấu hình. [Chi tiết](MonthlyDelta.csv).

| Cấu hình | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất | Ngày tốt hơn | Ngày kém hơn |
| --- | --- | --- | --- | --- | --- | --- |
| Band | 1.45 | -1.11 | -1.11 | -1.11 | 1 | 3 |
| Blend | 56.46 | 24.75 | -26.73 | -55.98 | 28 | 25 |
| Core | 32.88 | 1.25 | -8.20 | -12.90 | 21 | 26 |
| Ease | 36.25 | 4.62 | -40.63 | -53.01 | 26 | 26 |
| Firm | 7.83 | -23.77 | -74.90 | -103.05 | 41 | 85 |
| Pull | 31.31 | -0.32 | -9.77 | -13.68 | 20 | 24 |
| Snap | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0 |
| Sweep | 24.29 | -2.72 | -48.58 | -60.88 | 17 | 8 |

Các cột bỏ ngày đo phần chênh lệch net còn lại sau khi loại những ngày đóng góp nhiều nhất cho mức cải thiện. Ngày được xếp theo chênh lệch giữa hai cấu hình.

| Cấu hình | Số ngày/khối | PF P5 | PF P50 | PF P95 | Δ net P5 | Δ net P95 | Mẫu có net tốt hơn RC12 (%) | Mẫu đạt PF 2,60 (%) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Band | 5 | 2.0635 | 2.5110 | 3.1145 | -1.97 | 6.60 | 61.2 | 39.08 |
| Band | 20 | 2.0915 | 2.5146 | 3.1505 | -1.76 | 5.46 | 61.12 | 39.43 |
| Blend | 5 | 2.1959 | 2.6799 | 3.3247 | -32.16 | 162.35 | 83.05 | 58.92 |
| Blend | 20 | 2.2317 | 2.6740 | 3.3356 | -12.40 | 151.53 | 86.51 | 59.85 |
| Core | 5 | 2.1115 | 2.5566 | 3.1613 | -8.89 | 91.73 | 86.6 | 44.81 |
| Core | 20 | 2.1482 | 2.5596 | 3.1837 | -10.56 | 96.29 | 83.22 | 44.66 |
| Ease | 5 | 2.1593 | 2.6299 | 3.2518 | -38.61 | 121.56 | 76.99 | 53.04 |
| Ease | 20 | 2.2009 | 2.6254 | 3.2630 | -21.72 | 116.21 | 76.74 | 53.31 |
| Firm | 5 | 2.1556 | 2.6328 | 3.2692 | -87.07 | 116.47 | 52.72 | 53.99 |
| Firm | 20 | 2.1837 | 2.6287 | 3.2910 | -66.66 | 101.22 | 51.67 | 53.68 |
| Pull | 5 | 2.1067 | 2.5515 | 3.1543 | -10.03 | 90.87 | 84.47 | 44.13 |
| Pull | 20 | 2.1441 | 2.5548 | 3.1794 | -11.14 | 93.70 | 82.04 | 43.93 |
| Snap | 5 | 2.0613 | 2.5065 | 3.1084 | 0.00 | 0.00 | 0 | 38.37 |
| Snap | 20 | 2.0864 | 2.5094 | 3.1452 | 0.00 | 0.00 | 0 | 38.89 |
| Sweep | 5 | 2.1413 | 2.6204 | 3.2630 | -46.43 | 113.32 | 65.93 | 52.32 |
| Sweep | 20 | 2.1702 | 2.6173 | 3.2913 | -19.46 | 83.18 | 70.93 | 52.1 |
| RC12 | 5 | 2.0613 | 2.5065 | 3.1084 | 0.00 | 0.00 | — | 38.37 |
| RC12 | 20 | 2.0864 | 2.5094 | 3.1452 | 0.00 | 0.00 | — | 38.89 |

Mỗi hàng dùng 10.000 mẫu ghép cặp theo khối ngày mở lệnh. Các phân vị mô tả độ nhạy trên dữ liệu từng dùng để chọn quy tắc. Không suy ra xác suất thắng trong tương lai. [Cách tính](README.md) · [Dữ liệu](Resampling.csv)

## Tách lệnh nhiều tín hiệu thành COMBINED

| Setup | Lệnh | Net RC12 | Net RC13 | PF RC12 | PF RC13 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 690 | 291.83 | 305.14 | 2.0824 | 2.2441 |
| PB200 | 62 | 37.94 | 37.96 | 3.5243 | 3.5239 |
| E01 | 435 | 177.21 | 178.84 | 2.8209 | 2.8380 |
| E02 | 167 | 109.00 | 109.22 | 2.3040 | 2.3066 |
| E03 | 5 | -0.37 | 3.03 | 0.9080 | 18.8235 |
| E04 | 240 | 232.33 | 232.33 | 5.2945 | 5.2945 |
| E05 | 0 | 0.00 | 0.00 | — | — |
| E06 | 0 | 0.00 | 0.00 | — | — |
| E07 | 29 | 198.70 | 198.70 | 2.8181 | 2.8181 |
| SWEEP | 150 | 792.58 | 830.38 | 2.5736 | 2.9804 |
| COMBINED | 632 | 296.43 | 296.51 | 2.0614 | 2.0617 |

E05 và E06 chỉ xuất hiện cùng các tín hiệu khác. Đánh giá riêng E03 thuần vì kết quả có thể khác khi tính cả lệnh nhiều tín hiệu.

## Bao gồm tín hiệu trùng

| Setup | Lệnh | Net RC12 | Net RC13 | PF RC12 | PF RC13 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 1011 | 438.66 | 452.05 | 2.0818 | 2.1861 |
| PB200 | 311 | 141.67 | 141.77 | 2.1299 | 2.1306 |
| E01 | 692 | 297.71 | 299.34 | 2.3326 | 2.3400 |
| E02 | 167 | 109.00 | 109.22 | 2.3040 | 2.3066 |
| E03 | 8 | 6.24 | 9.64 | 2.1325 | 6.8072 |
| E04 | 640 | 431.57 | 431.57 | 2.8426 | 2.8426 |
| E05 | 4 | 4.44 | 4.44 | — | — |
| E06 | 60 | 30.09 | 30.09 | 3.5414 | 3.5414 |
| E07 | 29 | 198.70 | 198.70 | 2.8181 | 2.8181 |
| SWEEP | 150 | 792.58 | 830.38 | 2.5736 | 2.9804 |

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. Cần thận trọng với E05 vì mẫu nhỏ. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
