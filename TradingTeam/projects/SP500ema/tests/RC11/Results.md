# SP500ema 1.092 · RC11 Entry

[So sánh tương tác](Report.html) · [Preset Entry](Tester/US500m-M1-1.092-Entry.set) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được 5. Chỉ chạy Strategy Tester.

**Entry** có PF 2026 cao nhất trong nhóm qua sàng lọc. Chưa đạt đủ mục tiêu của vòng. Giữ RC10 Pause làm đối chứng. Cấu hình này cũng có net cao nhất trong chín cấu hình mới. Xem [kế hoạch kiểm chứng](Forward.md) để đối chiếu với RC10 trên dữ liệu mới.

## Kết quả liên tục

| Chỉ tiêu | RC10 Pause | RC11 Entry |
| --- | --- | --- |
| Net USD | 2043.74 | 2082.40 |
| PF | 2.3584 | 2.4298 |
| Số lệnh | 2480 | 2460 |
| Lệnh/ngày trên 301 ngày hợp lệ | 8.24 | 8.17 |
| Tỷ lệ thắng % | 89.52 | 89.63 |
| Drawdown equity % | 0.7345 | 0.7345 |
| Tổng lãi USD | 3548.26 | 3538.79 |
| Tổng lỗ USD | 1504.52 | 1456.39 |
| Số lệnh lỗ từ 10 USD | 52 | 49 |
| Tổng lỗ nhóm này USD | 877.12 | 848.86 |
| Lệnh tệ nhất USD | -24.56 | -24.65 |

Net tăng 38.66 USD. Khi đối chiếu điểm vào, 43 lệnh của RC10 có net -30.13 USD không còn xuất hiện. Có 23 lệnh mới với net 13.45 USD. Tổng chênh lệch trên 2437 lệnh ghép được là -4.92 USD. [Chi tiết ghép lệnh](Matching.csv).

## Khoảng cách đến mục tiêu

| Chỉ tiêu | Mốc | Kết quả | Đánh giá |
| --- | --- | --- | --- |
| PF 2026 | ≥ 2,50 | 2.4298 | Chưa đạt |
| Net 2026 USD | > 2.100 | 2082.40 | Chưa đạt |
| DD equity 2026 | < 0,75% | 0.7345% | Đạt |
| Lệnh/ngày 2026 | ≥ 10 | 8.17 | Chưa đạt |
| PF 2025 mô phỏng | ≥ 1,50 | 1.3277 | Chưa đạt |

Hai dòng cuối theo dõi các mục tiêu ban đầu. Vòng này cho phép giảm số lệnh và chỉ yêu cầu cải thiện 2025 so với Pause để qua sàng lọc.

## Đối chiếu RC10 Pause và Gate

| Cấu hình | Lệnh | Net USD | PF | DD % | Net bỏ tháng 9 | PF bỏ tháng 9 | Δ net so với Gate |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Entry | 2460 | 2082.40 | 2.4298 | 0.7345 | 1901.56 | 2.4499 | 59.71 |
| EntrySoft | 2468 | 2081.55 | 2.4244 | 0.7345 | 1900.71 | 2.4438 | 58.86 |
| EntryWide | 2444 | 2068.04 | 2.4216 | 0.7333 | 1887.34 | 2.4408 | 45.35 |
| Heat | 2478 | 2077.11 | 2.4139 | 0.735 | 1896.12 | 2.4316 | 54.42 |
| Joint | 2491 | 2054.11 | 2.3740 | 0.7365 | 1878.25 | 2.3974 | 31.42 |
| Late | 2461 | 2048.64 | 2.3735 | 0.7342 | 1868.23 | 2.3870 | 25.95 |
| RC10 Pause | 2480 | 2043.74 | 2.3584 | 0.7345 | 1863.45 | 2.3703 | 21.05 |
| Soft | 2501 | 2038.57 | 2.3536 | 0.7469 | 1864.20 | 2.3770 | 15.88 |
| RC10 Gate | 2481 | 2022.69 | 2.3334 | 0.7351 | 1842.88 | 2.3427 | 0.00 |
| Wide | 2481 | 2000.77 | 2.3074 | 0.7317 | 1823.87 | 2.3209 | -21.92 |
| Cap | 2509 | 2003.16 | 2.2911 | 0.7376 | 1828.20 | 2.3049 | -19.53 |

Đã chạy lại Pause và so khớp từng lệnh với RC10. Gate dùng sổ lệnh và chỉ số đã lưu từ vòng RC10. Các cột bỏ tháng 9 loại lệnh theo ngày mở, giữ nguyên các lệnh khác. [Chi tiết sáu kỳ](Benchmark.csv).

## Ba nhóm được thử nghiệm

| Cấu hình | Nhóm | Lệnh | Net USD | PF | Số lỗ ≥ 10 USD | Tổng lỗ nhóm này USD |
| --- | --- | --- | --- | --- | --- | --- |
| Entry | E01 BUY | 131 | 62.47 | 3.7926 | 0 | 0.00 |
| Entry | PB23+E04 BUY | 91 | 61.58 | 2.0713 | 2 | 29.25 |
| Entry | E02 SELL | 131 | 75.48 | 2.1536 | 4 | 56.19 |
| RC10 Pause | E01 BUY | 151 | 43.30 | 1.8755 | 2 | 22.08 |
| RC10 Pause | PB23+E04 BUY | 105 | 40.73 | 1.4231 | 5 | 67.74 |
| RC10 Pause | E02 SELL | 128 | 71.57 | 2.0952 | 3 | 45.99 |

| Kỳ hoặc nhóm | Lệnh | Net USD | PF | Δ net với RC10 | Δ PF |
| --- | --- | --- | --- | --- | --- |
| H1 | 1283 | 903.33 | 2.5739 | 37.34 | 0.1871 |
| H2 | 1177 | 1179.07 | 2.3361 | 1.32 | -0.0021 |
| NoDec | 2259 | 1890.94 | 2.4859 | 37.84 | 0.0833 |
| NoSep | 2265 | 1901.56 | 2.4499 | 38.11 | 0.0796 |
| E01Buy | 131 | 62.47 | 3.7926 | 19.17 | 1.9171 |
| DualBuy | 91 | 61.58 | 2.0713 | 20.85 | 0.6482 |
| E02Sell | 131 | 75.48 | 2.1536 | 3.91 | 0.0584 |
| Other | 2107 | 1882.87 | 2.4361 | -5.27 | -0.0237 |

H1 và H2 chia theo nửa năm. NoDec loại tháng 12, NoSep loại tháng 9. E01Buy và E02Sell chỉ gồm tín hiệu thuần. DualBuy chỉ gồm tổ hợp PB23+E04 BUY. Other gồm mọi lệnh ngoài ba nhóm này.

### Đối chiếu các nhóm theo chiều qua hai năm

| Tổ hợp và chiều | Lệnh 2025 | Net 2025 | PF 2025 | Lệnh 2026 | Net 2026 | PF 2026 |
| --- | --- | --- | --- | --- | --- | --- |
| E01 BUY | 174 | 21.06 | 1.2328 | 131 | 62.47 | 3.7926 |
| PB23+E04 BUY | 126 | 77.32 | 2.0671 | 91 | 61.58 | 2.0713 |
| E02 SELL | 83 | 10.35 | 1.1041 | 131 | 75.48 | 2.1536 |
| E04 BUY | 132 | -59.21 | 0.7177 | 109 | 109.15 | 2.7722 |
| PB23+E04 SELL | 174 | -12.83 | 0.8650 | 122 | 38.20 | 2.3305 |
| PB23 SELL | 269 | 34.93 | 1.1869 | 562 | 225.55 | 2.1267 |

Các hàng dùng đúng tổ hợp tín hiệu khi mở vị thế. E04 BUY thuần và PB23+E04 SELL có kết quả trái dấu giữa hai năm. Cần kiểm tra thêm điều kiện thị trường và khác biệt giữa hai nguồn tick trước khi điều chỉnh. [Toàn bộ tổ hợp](ExactSignals.csv).

## Sàng lọc

| Cấu hình | Lệnh 2026 | Net 2026 | PF 2026 | DD % | PF 2025 | PF 08–15/12 | PF 16–17/12 | Đạt bộ tiêu chí |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Entry | 2460 | 2082.40 | 2.4298 | 0.7345 | 1.3277 | 1.7835 | 1.1185 | — |
| EntrySoft | 2468 | 2081.55 | 2.4244 | 0.7345 | 1.3216 | 1.7835 | 1.1185 | — |
| EntryWide | 2444 | 2068.04 | 2.4216 | 0.7333 | 1.3254 | 1.7835 | 1.1185 | — |
| Heat | 2478 | 2077.11 | 2.4139 | 0.735 | 1.3145 | 1.7835 | 1.1185 | — |
| Joint | 2491 | 2054.11 | 2.3740 | 0.7365 | 1.3208 | 1.7866 | 1.1185 | — |
| Late | 2461 | 2048.64 | 2.3735 | 0.7342 | 1.3190 | 1.7835 | 1.1185 | — |
| RC10 | 2480 | 2043.74 | 2.3584 | 0.7345 | 1.3061 | 1.7835 | 1.1185 | — |
| Soft | 2501 | 2038.57 | 2.3536 | 0.7469 | 1.3121 | 1.7862 | 1.1185 | — |
| Wide | 2481 | 2000.77 | 2.3074 | 0.7317 | 1.2974 | 1.7871 | 1.1185 | — |
| Cap | 2509 | 2003.16 | 2.2911 | 0.7376 | 1.3044 | 1.7866 | 1.1185 | — |

Mục tiêu 2026 là PF ≥ 2,50, net > 2.100 USD, DD < 0,75% và qua sàng lọc. [Screen.csv](Screen.csv) ghi các điều kiện chưa đạt. Hai cột PF tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

| Kỳ chạy | Lệnh | Net RC10 | Net RC11 | PF RC10 | PF RC11 | DD RC11 % |
| --- | --- | --- | --- | --- | --- | --- |
| Dec16 | 12 | 2.34 | 2.34 | 1.1185 | 1.1185 | 0.2814 |
| Dec08 | 86 | 52.25 | 52.25 | 1.7835 | 1.7835 | 0.5029 |
| H124 | 4 | 5.70 | 5.70 | 571.0000 | 571.0000 | 0.1831 |
| H224 | 360 | 113.95 | 109.82 | 1.5765 | 1.5569 | 0.4106 |
| Y25 | 2418 | 596.87 | 625.96 | 1.3061 | 1.3277 | 0.9951 |
| Y26 | 2460 | 2043.74 | 2082.40 | 2.3584 | 2.4298 | 0.7345 |

## Kiểm tra độ nhạy của hai bộ lọc vào lệnh

Hai cấu hình EntrySoft và EntryWide được thêm sau khi thấy giới hạn dừng lỗ làm giảm net 2026 của Joint so với Entry. Hai cấu hình này giữ nguyên dừng lỗ. Soft, Joint và Wide có giới hạn dừng lỗ E02 SELL lần lượt ở 9, 8 và 7 ATR. Dữ liệu đã dùng trong quá trình phát triển.

| Tên | Net 2025 | PF 2025 | DD 2025 % | Net 2026 | PF 2026 | DD 2026 % | Sàng lọc |
| --- | --- | --- | --- | --- | --- | --- | --- |
| RC10 Pause | 596.87 | 1.3061 | 1.2156 | 2043.74 | 2.3584 | 0.7345 | Chuẩn |
| EntrySoft | 617.33 | 1.3216 | 1.1068 | 2081.55 | 2.4244 | 0.7345 | PASS |
| Entry | 625.96 | 1.3277 | 0.9951 | 2082.40 | 2.4298 | 0.7345 | PASS |
| EntryWide | 621.10 | 1.3254 | 1.0339 | 2068.04 | 2.4216 | 0.7333 | PASS |
| Soft | 606.34 | 1.3121 | 1.1322 | 2038.57 | 2.3536 | 0.7469 | net |
| Joint | 619.24 | 1.3208 | 1.0213 | 2054.11 | 2.3740 | 0.7365 | PASS |
| Wide | 579.63 | 1.2974 | 1.1782 | 2000.77 | 2.3074 | 0.7317 | noSep, net, 2025 |

## Độ ổn định

### Ảnh hưởng của giới hạn dừng lỗ E02 SELL ở 8 ATR

| Năm | Δ net Joint − Entry | Tháng tốt hơn | Tháng kém hơn | Δ net bỏ tháng tốt nhất | Δ net P5 | Δ net P95 |
| --- | --- | --- | --- | --- | --- | --- |
| 2026 | -28.29 | 5 | 7 | -35.11 | -83.60 | 15.81 |
| 2025 | -6.72 | 8 | 4 | -17.25 | -50.72 | 34.19 |

So sánh hai cấu hình chạy riêng. P5 và P95 tính từ 10.000 mẫu ghép cặp theo khối 20 ngày có lệnh. Khoảng chứa 0 cho thấy dấu của chênh lệch có thể thay đổi theo mẫu. [Xem cả khối 5 ngày](StopImpact.csv).

### Tách giai đoạn

| Theo ngày mở lệnh liên tục | Lệnh RC11 | Net RC10 | Net RC11 | PF RC10 | PF RC11 |
| --- | --- | --- | --- | --- | --- |
| JanNov | 2259 | 1853.10 | 1890.94 | 2.4026 | 2.4859 |
| Dec01_07 | 98 | 128.28 | 128.65 | 2.6482 | 2.6472 |
| Dec08_15 | 89 | 59.50 | 59.82 | 1.7277 | 1.7303 |
| Dec16_17 | 14 | 2.86 | 2.99 | 1.1204 | 1.1259 |
| ToDec07 | 2357 | 1981.38 | 2019.59 | 2.4163 | 2.4952 |
| ToDec15 | 2446 | 2040.88 | 2079.41 | 2.3783 | 2.4515 |

- Chênh lệch net so với RC10 trong hai ngày 16–17/12 là 0.13 USD. Đến hết 15/12, chênh lệch là 38.53 USD, riêng tháng 1–11 là 37.84 USD.
- RC11 có 12/12 tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất 2.3315 khi bỏ 2026-04. [Xem từng tháng](Blocks.csv).
- Trong 230 cửa sổ 20 ngày có lệnh, RC11 có 223 cửa sổ lãi so với 223 của RC10. Net cao hơn trong 141 cửa sổ và thấp hơn trong 89. Kỳ tệ nhất đạt -19.15 USD so với -23.86 USD. Các cửa sổ chồng lấn nhau.
- Soft nới ngưỡng của Joint và đạt PF liên tục 2.3536. Wide siết cả ba ngưỡng và đạt PF 2.3074. Cả hai được đánh giá cùng kỳ phát triển. Chưa có forward độc lập.

## Kiểm tra cố định từ 09/02 đến 05/03/2026

| Cấu hình | Net kỳ cố định | PF kỳ cố định | E01 BUY | PB23+E04 BUY | E02 SELL | Phần còn lại | Net 20 ngày thấp nhất | Bắt đầu | Kết thúc |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Entry | -16.89 | 0.8996 | -2.25 | -18.43 | 2.05 | 1.74 | -19.15 | 2026-05-21 | 2026-06-17 |
| EntrySoft | -16.84 | 0.8999 | -2.25 | -18.43 | 2.05 | 1.79 | -19.31 | 2026-05-21 | 2026-06-17 |
| EntryWide | -18.68 | 0.8888 | -1.85 | -18.38 | -0.56 | 2.11 | -19.40 | 2026-05-21 | 2026-06-17 |
| Heat | -15.92 | 0.9053 | -1.22 | -18.43 | 2.05 | 1.68 | -24.56 | 2026-05-21 | 2026-06-17 |
| Joint | -18.34 | 0.8907 | -2.25 | -18.19 | 1.70 | 0.40 | -18.85 | 2026-05-21 | 2026-06-17 |
| Late | -13.44 | 0.9201 | -2.25 | -17.46 | 2.06 | 4.21 | -18.50 | 2026-05-21 | 2026-06-17 |
| RC10 Pause | -12.46 | 0.9259 | -1.22 | -17.46 | 2.06 | 4.16 | -23.86 | 2026-05-21 | 2026-06-17 |
| Soft | -16.29 | 0.9032 | -2.25 | -18.43 | 3.87 | 0.52 | -18.92 | 2026-05-21 | 2026-06-17 |
| Wide | -17.61 | 0.8950 | -1.85 | -18.38 | 2.06 | 0.56 | -19.44 | 2026-05-21 | 2026-06-17 |
| Cap | -11.60 | 0.9310 | -1.22 | -17.46 | 4.32 | 2.76 | -23.76 | 2026-05-21 | 2026-06-17 |

Giai đoạn tháng 2–3 được giữ từ nghiên cứu trước để đối chiếu cùng ngày. [Phân bổ lỗ](FixedStress.csv) · [Đối chiếu điểm vào theo setup](EntryChanges.csv)

## Kiểm tra trên đúng hai kỳ yếu nhất của Pause

| Từ | Đến | Net Pause | Net Entry | Δ net | PF Pause | PF Entry |
| --- | --- | --- | --- | --- | --- | --- |
| 2025-02-12 | 2025-03-10 | -61.10 | -57.29 | 3.81 | 0.6949 | 0.7079 |
| 2026-05-21 | 2026-06-17 | -23.86 | -19.15 | 4.71 | 0.8211 | 0.8514 |

Giữ cố định ngày mở lệnh theo báo cáo RC10 của từng năm để tránh so sánh các khoảng khác nhau. [Mọi cấu hình](PauseWindows.csv).

## Cửa sổ 20 ngày có lệnh tệ nhất

Trong giai đoạn 2026-05-21 đến 2026-06-17, Entry có 135 lệnh, PF 0.8514, net -19.15 USD. Pause trên đúng các ngày đó đạt -23.86 USD. Nhóm lỗ nhiều nhất là PB23 SELL. Nhóm giảm net nhiều nhất so với Pause là PB23+PB200 BUY, chênh lệch -5.93 USD.

| Tín hiệu | Lệnh RC10 | Lệnh RC11 | Net RC10 | Net RC11 | Δ net |
| --- | --- | --- | --- | --- | --- |
| PB23 SELL | 17 | 17 | -22.09 | -22.35 | -0.26 |
| E01 SELL | 10 | 10 | -10.87 | -10.87 | 0.00 |
| PB23+PB200 BUY | 9 | 10 | -4.21 | -10.14 | -5.93 |
| E07 BUY | 2 | 2 | -9.85 | -9.93 | -0.08 |
| PB200+E01 SELL | 2 | 2 | -6.70 | -6.70 | 0.00 |
| PB23+PB200 SELL | 1 | 1 | -5.92 | -5.92 | 0.00 |

Bảng hiển thị sáu nhóm có net thấp nhất. Các nhóm tín hiệu trùng được tách riêng theo chiều. Xem [toàn bộ cửa sổ yếu](StressSummary.csv) và [phân tích từng nhóm](StressDetails.csv).

## Độ nhạy với các ngày giao dịch

| Năm | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất |
| --- | --- | --- | --- | --- |
| 2026 | 38.66 | 21.84 | -6.95 | -19.84 |
| 2025 | 29.09 | 14.44 | -6.90 | -25.34 |

| Ngày mở lệnh | Net Pause | Net Entry | Δ net | Nhóm thay đổi nhiều nhất | Δ net nhóm |
| --- | --- | --- | --- | --- | --- |
| 2026-03-26 | -18.53 | -1.71 | 16.82 | PB23+E04 BUY | 13.32 |
| 2026-03-13 | 9.69 | 25.36 | 15.67 | PB23+E04 BUY | 13.17 |
| 2026-05-18 | 0.51 | 13.63 | 13.12 | PB23+E04 BUY | 12.65 |
| 2025-04-28 | -5.76 | 8.89 | 14.65 | PB23+E04 BUY | 12.59 |
| 2025-01-09 | -7.62 | 3.12 | 10.74 | E01 BUY | 10.27 |
| 2025-01-14 | -24.48 | -13.88 | 10.60 | PB23+E04 BUY | 9.30 |

Ba ngày được chọn theo chênh lệch tốt nhất từng năm. Nếu bỏ ba ngày mà chênh lệch âm thì phần cải thiện phụ thuộc nhiều vào những ngày này. Nhóm có biến động lớn nhất tính theo trị tuyệt đối. [Cả ba ngày tốt nhất và ba ngày kém nhất](DailyDrivers.csv).

| Cấu hình | Tháng đóng góp tốt nhất | Δ net tháng này | Δ net bỏ tháng này | Số tháng tốt hơn | Số tháng kém hơn |
| --- | --- | --- | --- | --- | --- |
| Entry | 2026-03 | 34.88 | 3.78 | 7 | 5 |
| EntrySoft | 2026-03 | 30.86 | 6.95 | 7 | 5 |
| EntryWide | 2026-03 | 29.98 | -5.68 | 3 | 9 |
| Heat | 2026-03 | 29.49 | 3.88 | 6 | 6 |
| Joint | 2026-05 | 16.13 | -5.76 | 6 | 6 |
| Late | 2026-03 | 6.21 | -1.31 | 4 | 8 |
| Soft | 2026-05 | 16.14 | -21.31 | 6 | 6 |
| Wide | 2026-05 | 14.79 | -57.76 | 4 | 8 |
| Cap | 2026-08 | 7.81 | -48.39 | 5 | 7 |

Đo mức tăng net so với RC10 theo tháng mở lệnh. Cột bỏ tháng cho biết chênh lệch còn lại nếu loại cùng tháng ở cả hai cấu hình. [Chi tiết](MonthlyDelta.csv).

| Cấu hình | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất | Ngày tốt hơn | Ngày kém hơn |
| --- | --- | --- | --- | --- | --- | --- |
| Cap | -40.58 | -48.33 | -59.30 | -63.54 | 39 | 92 |
| Entry | 38.66 | 21.84 | -6.95 | -19.84 | 89 | 54 |
| EntrySoft | 37.81 | 20.99 | -7.80 | -15.74 | 90 | 46 |
| EntryWide | 24.30 | 7.45 | -21.33 | -34.22 | 75 | 63 |
| Heat | 33.37 | 16.52 | -12.78 | -16.20 | 86 | 41 |
| Joint | 10.37 | -6.75 | -35.56 | -51.62 | 48 | 56 |
| Late | 4.90 | -3.11 | -8.35 | -8.75 | 35 | 29 |
| Soft | -5.17 | -22.29 | -51.11 | -62.34 | 48 | 57 |
| Wide | -42.97 | -60.09 | -88.90 | -103.62 | 36 | 97 |

Các cột bỏ ngày đo phần chênh lệch net còn lại sau khi loại những ngày đóng góp nhiều nhất cho mức cải thiện. Ngày được xếp theo chênh lệch giữa hai cấu hình.

| Cấu hình | Số ngày/khối | PF P5 | PF P50 | PF P95 | Δ net P5 | Δ net P95 | Mẫu có net tốt hơn RC10 (%) | Mẫu đạt PF 2,50 (%) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Cap | 5 | 1.8889 | 2.2953 | 2.8289 | -87.09 | -0.74 | 4.57 | 24.85 |
| Cap | 20 | 1.9299 | 2.2894 | 2.8412 | -99.65 | 8.86 | 10.25 | 23.47 |
| Entry | 5 | 1.9942 | 2.4344 | 3.0221 | -8.75 | 95.37 | 89.78 | 41.88 |
| Entry | 20 | 2.0319 | 2.4283 | 3.0491 | -11.48 | 97.65 | 88.08 | 40.92 |
| EntrySoft | 5 | 1.9913 | 2.4284 | 3.0117 | -6.78 | 90.58 | 91.17 | 41.12 |
| EntrySoft | 20 | 2.0266 | 2.4225 | 3.0448 | -7.52 | 91.43 | 90.31 | 40.28 |
| EntryWide | 5 | 1.9866 | 2.4258 | 3.0113 | -23.15 | 80.20 | 77.05 | 40.76 |
| EntryWide | 20 | 2.0235 | 2.4199 | 3.0421 | -23.37 | 80.71 | 76.32 | 40 |
| Heat | 5 | 1.9830 | 2.4186 | 2.9963 | -9.09 | 83.38 | 88.99 | 39.69 |
| Heat | 20 | 2.0135 | 2.4122 | 3.0347 | -11.35 | 86.01 | 87.19 | 38.95 |
| Joint | 5 | 1.9538 | 2.3778 | 2.9408 | -42.57 | 69.21 | 60.42 | 34.82 |
| Joint | 20 | 2.0068 | 2.3724 | 2.9331 | -44.00 | 64.28 | 62.01 | 32.82 |
| Late | 5 | 1.9506 | 2.3780 | 2.9397 | -8.96 | 22.19 | 66.76 | 34.34 |
| Late | 20 | 1.9901 | 2.3727 | 2.9666 | -8.06 | 20.28 | 68.4 | 33.45 |
| Soft | 5 | 1.9390 | 2.3571 | 2.9133 | -62.75 | 53.46 | 43.84 | 32.18 |
| Soft | 20 | 1.9898 | 2.3525 | 2.9095 | -65.91 | 50.94 | 44.78 | 30.46 |
| RC10 | 5 | 1.9403 | 2.3614 | 2.9196 | 0.00 | 0.00 | — | 32.64 |
| RC10 | 20 | 1.9707 | 2.3586 | 2.9533 | 0.00 | 0.00 | — | 31.94 |
| Wide | 5 | 1.9064 | 2.3102 | 2.8506 | -97.83 | 13.38 | 10.41 | 26.77 |
| Wide | 20 | 1.9530 | 2.3087 | 2.8518 | -98.35 | 11.94 | 9.7 | 25.37 |

Mỗi hàng dùng 10.000 mẫu ghép cặp theo khối ngày mở lệnh. Các phân vị mô tả độ nhạy trên dữ liệu từng dùng để chọn quy tắc. Không suy ra xác suất thắng trong tương lai. [Cách tính](README.md) · [Dữ liệu](Resampling.csv)

## Tách lệnh nhiều tín hiệu thành COMBINED

| Setup | Lệnh | Net RC10 | Net RC11 | PF RC10 | PF RC11 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 706 | 285.61 | 287.06 | 2.0699 | 2.0721 |
| PB200 | 62 | 36.14 | 36.65 | 3.4045 | 3.4385 |
| E01 | 430 | 154.96 | 174.97 | 2.2495 | 2.8008 |
| E02 | 167 | 106.53 | 110.52 | 2.3082 | 2.3559 |
| E03 | 8 | -0.32 | -0.32 | 0.9194 | 0.9194 |
| E04 | 243 | 192.56 | 195.21 | 3.1202 | 3.1416 |
| E05 | 0 | 0.00 | 0.00 | — | — |
| E06 | 0 | 0.00 | 0.00 | — | — |
| E07 | 29 | 198.61 | 197.95 | 2.8228 | 2.8137 |
| SWEEP | 166 | 787.59 | 790.11 | 2.5785 | 2.5782 |
| COMBINED | 649 | 282.06 | 290.25 | 1.8972 | 2.0007 |

E05 và E06 chỉ xuất hiện cùng các tín hiệu khác. Đánh giá riêng E03 thuần vì kết quả có thể khác khi tính cả lệnh nhiều tín hiệu.

## Bao gồm tín hiệu trùng

| Setup | Lệnh | Net RC10 | Net RC11 | PF RC10 | PF RC11 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 1046 | 410.25 | 428.13 | 1.9190 | 2.0330 |
| PB200 | 311 | 148.16 | 140.78 | 2.2511 | 2.1282 |
| E01 | 685 | 281.22 | 295.03 | 2.1623 | 2.3218 |
| E02 | 167 | 106.53 | 110.52 | 2.3082 | 2.3559 |
| E03 | 11 | 6.16 | 6.29 | 2.1282 | 2.1520 |
| E04 | 660 | 369.50 | 387.88 | 2.1818 | 2.3724 |
| E05 | 4 | 4.43 | 4.44 | — | — |
| E06 | 60 | 31.78 | 30.07 | 3.6864 | 3.5418 |
| E07 | 29 | 198.61 | 197.95 | 2.8228 | 2.8137 |
| SWEEP | 166 | 787.59 | 790.11 | 2.5785 | 2.5782 |

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. Cần thận trọng với E05 vì mẫu nhỏ. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
