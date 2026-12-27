# SP500ema 1.093 · RC12 Soft

[So sánh tương tác](Report.html) · [Preset Soft](Tester/US500m-M1-1.093-Soft.set) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được 5. Chỉ chạy Strategy Tester.

**Soft** đứng đầu về PF trong nhóm đạt tiêu chí. Cấu hình này cũng có net cao nhất trong bảy cấu hình mới. Xem [kế hoạch kiểm chứng](Forward.md) để đối chiếu với RC11 trên dữ liệu mới.

## Kết quả liên tục

| Chỉ tiêu | RC11 Entry | RC12 Soft |
| --- | --- | --- |
| Net USD | 2082.40 | 2135.67 |
| PF | 2.4298 | 2.5083 |
| Số lệnh | 2460 | 2447 |
| Lệnh/ngày trên 301 ngày hợp lệ | 8.17 | 8.13 |
| Tỷ lệ thắng % | 89.63 | 89.70 |
| Drawdown equity % | 0.7345 | 0.735 |
| Tổng lãi USD | 3538.79 | 3551.57 |
| Tổng lỗ USD | 1456.39 | 1415.90 |
| Số lệnh lỗ từ 10 USD | 49 | 46 |
| Tổng lỗ nhóm này USD | 848.86 | 815.12 |
| Lệnh tệ nhất USD | -24.65 | -24.75 |

Net tăng 53.27 USD. Khi đối chiếu điểm vào, 26 lệnh của RC11 có net -28.40 USD không còn xuất hiện. Có 13 lệnh mới với net 8.11 USD. Tổng chênh lệch trên 2434 lệnh ghép được là 16.76 USD. [Chi tiết ghép lệnh](Matching.csv).

## Khoảng cách đến mục tiêu

| Chỉ tiêu | Mốc | Kết quả | Đánh giá |
| --- | --- | --- | --- |
| PF 2026 | ≥ 2,50 | 2.5083 | Đạt |
| Net 2026 USD | > 2.100 | 2135.67 | Đạt |
| DD equity 2026 | < 0,75% | 0.735% | Đạt |
| Lệnh/ngày 2026 | ≥ 10 | 8.13 | Chưa đạt |
| PF 2025 mô phỏng | ≥ 1,50 | 1.3451 | Chưa đạt |

Hai dòng cuối theo dõi các mục tiêu ban đầu. Vòng này cho phép giảm số lệnh và chỉ yêu cầu cải thiện 2025 so với Entry để qua sàng lọc.

## Đối chiếu RC11 Entry và EntrySoft

| Cấu hình | Lệnh | Net USD | PF | DD % | Net bỏ tháng 9 | PF bỏ tháng 9 | Δ net so với EntrySoft |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Soft | 2447 | 2135.67 | 2.5083 | 0.735 | 1954.49 | 2.5389 | 54.12 |
| Full | 2431 | 2124.58 | 2.5009 | 0.7354 | 1943.48 | 2.5305 | 43.03 |
| Filter | 2430 | 2115.57 | 2.4869 | 0.7358 | 1934.07 | 2.5141 | 34.02 |
| Wide | 2411 | 2081.79 | 2.4735 | 0.7345 | 1900.95 | 2.4992 | 0.24 |
| Cost | 2461 | 2107.73 | 2.4686 | 0.7363 | 1926.21 | 2.4931 | 26.18 |
| Sell | 2429 | 2088.40 | 2.4470 | 0.7341 | 1907.38 | 2.4691 | 6.85 |
| Brake | 2461 | 2090.69 | 2.4424 | 0.734 | 1909.58 | 2.4640 | 9.14 |
| RC11 Entry | 2460 | 2082.40 | 2.4298 | 0.7345 | 1901.56 | 2.4499 | 0.85 |
| RC11 EntrySoft | 2468 | 2081.55 | 2.4244 | 0.7345 | 1900.71 | 2.4438 | 0.00 |

Đã chạy lại Entry và so khớp từng lệnh với RC11. EntrySoft dùng sổ lệnh và chỉ số đã lưu từ vòng RC11. Các cột bỏ tháng 9 loại lệnh theo ngày mở, giữ nguyên các lệnh khác. [Chi tiết sáu kỳ](Benchmark.csv).

## Hai nhóm được thử nghiệm

| Cấu hình | Nhóm | Lệnh | Net USD | PF | Số lỗ ≥ 10 USD | Tổng lỗ nhóm này USD |
| --- | --- | --- | --- | --- | --- | --- |
| Soft | PB23+E04 SELL | 103 | 43.97 | 3.5416 | 0 | 0.00 |
| Soft | E04 BUY | 104 | 145.42 | 6.9258 | 1 | 17.30 |
| RC11 Entry | PB23+E04 SELL | 122 | 38.20 | 2.3305 | 0 | 0.00 |
| RC11 Entry | E04 BUY | 109 | 109.15 | 2.7722 | 4 | 53.53 |

| Kỳ hoặc nhóm | Lệnh | Net USD | PF | Δ net với RC11 | Δ PF |
| --- | --- | --- | --- | --- | --- |
| H1 | 1272 | 955.99 | 2.8115 | 52.66 | 0.2376 |
| H2 | 1175 | 1179.68 | 2.3282 | 0.61 | -0.0079 |
| NoDec | 2246 | 1943.63 | 2.5784 | 52.69 | 0.0925 |
| NoSep | 2252 | 1954.49 | 2.5389 | 52.93 | 0.0890 |
| E04Buy | 104 | 145.42 | 6.9258 | 36.27 | 4.1536 |
| DualSell | 103 | 43.97 | 3.5416 | 5.77 | 1.2111 |
| Other | 2240 | 1946.28 | 2.4164 | 11.23 | -0.0001 |

H1 và H2 chia theo nửa năm. NoDec loại tháng 12, NoSep loại tháng 9. E04Buy chỉ gồm E04 BUY thuần. DualSell chỉ gồm tổ hợp PB23+E04 SELL. Other gồm mọi lệnh ngoài hai nhóm này.

### Đối chiếu các nhóm theo chiều qua hai năm

| Tổ hợp và chiều | Lệnh 2025 | Net 2025 | PF 2025 | Lệnh 2026 | Net 2026 | PF 2026 |
| --- | --- | --- | --- | --- | --- | --- |
| E04 BUY | 125 | -45.09 | 0.7651 | 104 | 145.42 | 6.9258 |
| PB23+E04 SELL | 138 | 4.14 | 1.0621 | 103 | 43.97 | 3.5416 |
| E04 SELL | 254 | 53.43 | 1.3625 | 136 | 86.91 | 3.9401 |
| PB23+E04 BUY | 126 | 77.31 | 2.0630 | 91 | 61.99 | 2.0785 |
| PB23 SELL | 274 | 38.87 | 1.2092 | 567 | 230.00 | 2.1402 |

Các hàng dùng đúng tổ hợp tín hiệu khi mở vị thế. Trong bản đối chứng RC11, E04 BUY thuần và PB23+E04 SELL có kết quả trái dấu giữa hai năm. Cần kiểm tra thêm điều kiện thị trường và khác biệt giữa hai nguồn tick trước khi điều chỉnh. [Toàn bộ tổ hợp](ExactSignals.csv).

| Năm | Tổ hợp | Net Entry | Net Soft | Δ net | Lệnh bỏ | Lệnh mới | Δ net trên lệnh giữ |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 2025 | E04 BUY | -59.21 | -45.09 | 14.12 | 7 | 0 | -0.79 |
| 2025 | PB23+E04 SELL | -12.83 | 4.14 | 16.97 | 37 | 1 | -1.39 |
| 2026 | E04 BUY | 109.15 | 145.42 | 36.27 | 5 | 0 | 13.43 |
| 2026 | PB23+E04 SELL | 38.20 | 43.97 | 5.77 | 19 | 0 | -0.08 |

Các lệnh giữ được ghép theo phút mở, chiều và tổ hợp. Quy tắc thoát sớm có thể giải phóng chỗ cho lệnh mới. Bảng trên chỉ gồm hai nhóm mục tiêu nên tổng thay đổi có thể khác chênh lệch toàn hệ thống.

## Sàng lọc

| Cấu hình | Lệnh 2026 | Net 2026 | PF 2026 | DD % | PF 2025 | PF 08–15/12 | PF 16–17/12 | Đạt bộ tiêu chí |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Soft | 2447 | 2135.67 | 2.5083 | 0.735 | 1.3451 | 1.7835 | 1.1185 | Đạt |
| Full | 2431 | 2124.58 | 2.5009 | 0.7354 | 1.3498 | 1.7835 | 1.1185 | Đạt |
| Filter | 2430 | 2115.57 | 2.4869 | 0.7358 | 1.3511 | 1.7835 | 1.1185 | — |
| Wide | 2411 | 2081.79 | 2.4735 | 0.7345 | 1.3586 | 1.7835 | 1.1185 | — |
| Cost | 2461 | 2107.73 | 2.4686 | 0.7363 | 1.3285 | 1.7835 | 1.1185 | — |
| Sell | 2429 | 2088.40 | 2.4470 | 0.7341 | 1.3485 | 1.7835 | 1.1185 | — |
| Brake | 2461 | 2090.69 | 2.4424 | 0.734 | 1.3265 | 1.7835 | 1.1185 | — |
| RC11 | 2460 | 2082.40 | 2.4298 | 0.7345 | 1.3277 | 1.7835 | 1.1185 | — |

Mục tiêu 2026 là PF ≥ 2,50, net > 2.100 USD, DD < 0,75% và qua sàng lọc. [Screen.csv](Screen.csv) ghi các điều kiện chưa đạt. Hai cột PF tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

| Kỳ chạy | Lệnh | Net RC11 | Net RC12 | PF RC11 | PF RC12 | DD RC12 % |
| --- | --- | --- | --- | --- | --- | --- |
| Dec16 | 12 | 2.34 | 2.34 | 1.1185 | 1.1185 | 0.2814 |
| Dec08 | 86 | 52.25 | 52.25 | 1.7835 | 1.7835 | 0.5029 |
| H124 | 4 | 5.70 | 5.70 | 571.0000 | 571.0000 | 0.1831 |
| H224 | 351 | 109.82 | 103.19 | 1.5569 | 1.5206 | 0.4146 |
| Y25 | 2383 | 625.96 | 648.51 | 1.3277 | 1.3451 | 0.8087 |
| Y26 | 2447 | 2082.40 | 2135.67 | 2.4298 | 2.5083 | 0.735 |

## Kiểm tra độ nhạy của các quy tắc mới

Brake thoát sớm E04 BUY, Sell lọc PB23+E04 SELL và Cost lọc E04 BUY theo tỷ lệ spread trên ATR khi xu hướng yếu. Filter ghép Sell với Cost. Full thêm Brake vào Filter. Soft và Wide kiểm tra các ngưỡng lân cận. Cả bảy cấu hình đều chạy trên cùng lịch sử.

| Tên | Net 2025 | PF 2025 | DD 2025 % | Net 2026 | PF 2026 | DD 2026 % | Sàng lọc |
| --- | --- | --- | --- | --- | --- | --- | --- |
| RC11 Entry | 625.96 | 1.3277 | 0.9951 | 2082.40 | 2.4298 | 0.7345 | Chuẩn |
| Brake | 624.39 | 1.3265 | 0.9951 | 2090.69 | 2.4424 | 0.734 | 2025 |
| Sell | 652.11 | 1.3485 | 0.8314 | 2088.40 | 2.4470 | 0.7341 | largeLoss |
| Cost | 626.36 | 1.3285 | 0.9361 | 2107.73 | 2.4686 | 0.7363 | PASS |
| Filter | 655.52 | 1.3511 | 0.807 | 2115.57 | 2.4869 | 0.7358 | PASS |
| Full | 653.92 | 1.3498 | 0.807 | 2124.58 | 2.5009 | 0.7354 | PASS |
| Soft | 648.51 | 1.3451 | 0.8087 | 2135.67 | 2.5083 | 0.735 | PASS |
| Wide | 663.46 | 1.3586 | 0.8133 | 2081.79 | 2.4735 | 0.7345 | noSep, net |

## Độ ổn định

### Độ nhạy với chi phí phát sinh

| Chi phí thêm mỗi lệnh USD | Net 2026 USD | PF 2026 | PF ≥ 2,50 |
| --- | --- | --- | --- |
| 0.00 | 2135.67 | 2.5084 | Đạt |
| 0.01 | 2111.20 | 2.4884 | Chưa đạt |
| 0.02 | 2086.73 | 2.4685 | Chưa đạt |
| 0.05 | 2013.32 | 2.4092 | Chưa đạt |
| 0.10 | 1890.97 | 2.3104 | Chưa đạt |

Giữ nguyên sổ giao dịch, trừ thêm chi phí cố định bằng USD trên mỗi vị thế đã đóng và tính lại PF theo dấu từng kết quả mới. Đây là các kịch bản giả định. Không thay đổi độ trễ 200 ms và không chạy lại khớp lệnh. [Toàn bộ kịch bản](FeeSensitivity.csv).

### Loại cùng ngày ở ba phiên bản

| Năm | Kịch bản | Số ngày bỏ | Net RC12 | PF RC12 | Δ net với RC11 | Δ net với RC10 |
| --- | --- | --- | --- | --- | --- | --- |
| 2025 | Toàn kỳ | 0 | 648.51 | 1.3451 | 22.55 | 51.64 |
| 2025 | Bỏ 3 ngày RC11 | 3 | 650.33 | 1.3492 | 22.50 | 15.60 |
| 2025 | Bỏ 3 ngày RC12 | 3 | 664.53 | 1.3620 | 1.46 | 30.84 |
| 2025 | Bỏ cả hai nhóm | 6 | 666.35 | 1.3664 | 1.41 | -5.20 |
| 2026 | Toàn kỳ | 0 | 2135.67 | 2.5084 | 53.27 | 91.93 |
| 2026 | Bỏ 3 ngày RC11 | 3 | 2098.20 | 2.5093 | 53.08 | 46.13 |
| 2026 | Bỏ 3 ngày RC12 | 3 | 2108.30 | 2.5261 | 8.63 | 47.73 |
| 2026 | Bỏ cả hai nhóm | 6 | 2070.83 | 2.5274 | 8.44 | 1.93 |

Chọn ba ngày đóng góp nhiều nhất cho RC11 Entry so với RC10 Pause và ba ngày đóng góp nhiều nhất cho Soft so với RC11 Entry. Khi loại cả hai nhóm, ngày trùng chỉ tính một lần. [Danh sách ngày](ExcludedDays.csv).

### Ảnh hưởng của thoát sớm E04 BUY khi đã lọc spread

| Năm | Số lần thoát sớm của Soft | Net các lệnh này USD | Thời gian giữ từng lệnh (giây) |
| --- | --- | --- | --- |
| 2025 | 0 | 0.00 | — |
| 2026 | 2 | -7.24 | 180, 180 |

Net các lệnh đã thoát sớm chưa cho biết hiệu quả của quy tắc. Bảng dưới đối chiếu trực tiếp Full với Filter ở cùng ngưỡng. Hai cấu hình chỉ khác việc bật thoát sớm. [Sổ vị thế](Positions.csv).

| Năm | Δ net Full − Filter | Tháng tốt hơn | Tháng kém hơn | Δ net bỏ tháng tốt nhất | Δ net P5 | Δ net P95 |
| --- | --- | --- | --- | --- | --- | --- |
| 2026 | 9.01 | 6 | 3 | -4.67 | -10.15 | 33.51 |
| 2025 | -1.60 | 0 | 2 | -1.60 | -4.71 | 0.00 |

So sánh hai cấu hình chạy riêng. P5 và P95 tính từ 10.000 mẫu ghép cặp theo khối 20 ngày có lệnh. Khoảng chứa 0 cho thấy dấu của chênh lệch có thể thay đổi theo mẫu. [Xem cả khối 5 ngày](BrakeImpact.csv).

### Tách giai đoạn

| Theo ngày mở lệnh liên tục | Lệnh RC12 | Net RC11 | Net RC12 | PF RC11 | PF RC12 |
| --- | --- | --- | --- | --- | --- |
| JanNov | 2246 | 1890.94 | 1943.63 | 2.4859 | 2.5784 |
| Dec01_07 | 98 | 128.65 | 129.05 | 2.6472 | 2.6475 |
| Dec08_15 | 89 | 59.82 | 60.17 | 1.7303 | 1.7324 |
| Dec16_17 | 14 | 2.99 | 2.82 | 1.1259 | 1.1176 |
| ToDec07 | 2344 | 2019.59 | 2072.68 | 2.4952 | 2.5825 |
| ToDec15 | 2433 | 2079.41 | 2132.85 | 2.4515 | 2.5323 |

- Chênh lệch net so với RC11 trong hai ngày 16–17/12 là -0.17 USD. Đến hết 15/12, chênh lệch là 53.44 USD, riêng tháng 1–11 là 52.69 USD.
- RC12 có 12/12 tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất 2.4101 khi bỏ 2026-04. [Xem từng tháng](Blocks.csv).
- Trong 230 cửa sổ 20 ngày có lệnh, RC12 có 226 cửa sổ lãi so với 223 của RC11. Net cao hơn trong 170 cửa sổ và thấp hơn trong 59. Kỳ tệ nhất đạt -12.29 USD so với -19.15 USD. Các cửa sổ chồng lấn nhau.
- Soft nới ngưỡng của Full và đạt PF liên tục 2.5083. Wide siết điều kiện vào và giữ lệnh và đạt PF 2.4735. Cả hai được đánh giá cùng kỳ phát triển. Chưa có forward độc lập.

## Kiểm tra cố định từ 09/02 đến 05/03/2026

| Cấu hình | Net kỳ cố định | PF kỳ cố định | E04 BUY | PB23+E04 SELL | Phần còn lại | Net 20 ngày thấp nhất | Bắt đầu | Kết thúc |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Soft | -14.21 | 0.9139 | 14.25 | -2.16 | -26.30 | -12.29 | 2026-07-03 | 2026-08-05 |
| Full | -14.88 | 0.9098 | 13.36 | -2.39 | -25.85 | -12.29 | 2026-07-03 | 2026-08-05 |
| Filter | -14.88 | 0.9098 | 13.36 | -2.39 | -25.85 | -12.22 | 2026-07-03 | 2026-08-05 |
| Wide | -17.30 | 0.8950 | 13.36 | -2.39 | -28.27 | -15.12 | 2026-07-03 | 2026-08-05 |
| Cost | -20.39 | 0.8787 | 13.36 | -7.16 | -26.59 | -11.41 | 2026-07-03 | 2026-08-05 |
| Sell | -13.99 | 0.9152 | 14.25 | -2.39 | -25.85 | -19.81 | 2026-05-21 | 2026-06-17 |
| Brake | -16.89 | 0.8996 | 14.25 | -7.16 | -23.98 | -19.19 | 2026-05-21 | 2026-06-17 |
| RC11 Entry | -16.89 | 0.8996 | 14.25 | -7.16 | -23.98 | -19.15 | 2026-05-21 | 2026-06-17 |

Giai đoạn tháng 2–3 được giữ từ nghiên cứu trước để đối chiếu cùng ngày. [Phân bổ lỗ](FixedStress.csv) · [Đối chiếu điểm vào theo setup](EntryChanges.csv)

## Kiểm tra trên đúng hai kỳ yếu nhất của Entry

| Từ | Đến | Net Entry | Net Soft | Δ net | PF Entry | PF Soft |
| --- | --- | --- | --- | --- | --- | --- |
| 2025-02-12 | 2025-03-10 | -57.29 | -38.24 | 19.05 | 0.7079 | 0.7864 |
| 2026-05-21 | 2026-06-17 | -19.15 | 11.56 | 30.71 | 0.8514 | 1.1103 |

Giữ cố định ngày mở lệnh theo báo cáo RC11 của từng năm để tránh so sánh các khoảng khác nhau. [Mọi cấu hình](EntryWindows.csv).

## Cửa sổ 20 ngày có lệnh tệ nhất

Trong giai đoạn 2026-07-03 đến 2026-08-05, Soft có 67 lệnh, PF 0.7721, net -12.29 USD. Entry trên đúng các ngày đó đạt -11.55 USD. Nhóm lỗ nhiều nhất là E07 BUY. Nhóm giảm net nhiều nhất so với Entry là PB23+E04 SELL, chênh lệch -0.50 USD.

| Tín hiệu | Lệnh RC11 | Lệnh RC12 | Net RC11 | Net RC12 | Δ net |
| --- | --- | --- | --- | --- | --- |
| E07 BUY | 1 | 1 | -16.30 | -16.37 | -0.07 |
| E02 SELL | 2 | 2 | -13.06 | -13.06 | 0.00 |
| E04 BUY | 6 | 6 | -7.21 | -7.56 | -0.35 |
| PB23+PB200 BUY | 6 | 6 | -2.91 | -2.91 | 0.00 |
| PB23+E03 BUY | 1 | 1 | -1.49 | -1.49 | 0.00 |
| PB200+E06 BUY | 3 | 3 | 0.16 | 0.16 | 0.00 |

Bảng hiển thị sáu nhóm có net thấp nhất. Các nhóm tín hiệu trùng được tách riêng theo chiều. Xem [toàn bộ cửa sổ yếu](StressSummary.csv) và [phân tích từng nhóm](StressDetails.csv).

## Độ nhạy với các ngày giao dịch

| Năm | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất |
| --- | --- | --- | --- | --- |
| 2026 | 53.27 | 21.94 | 8.63 | -0.25 |
| 2025 | 22.55 | 13.41 | 1.46 | -7.98 |

| Ngày mở lệnh | Net Entry | Net Soft | Δ net | Nhóm thay đổi nhiều nhất | Δ net nhóm |
| --- | --- | --- | --- | --- | --- |
| 2026-06-10 | -36.54 | -5.21 | 31.33 | E04 BUY | 24.20 |
| 2026-03-10 | 30.18 | 36.91 | 6.73 | E04 BUY | 6.73 |
| 2026-03-20 | -10.91 | -4.33 | 6.58 | E04 BUY | 6.58 |
| 2025-03-03 | -9.80 | -0.66 | 9.14 | PB23+E04 SELL | 9.14 |
| 2025-03-04 | -10.10 | -4.09 | 6.01 | E04 BUY | 5.24 |
| 2025-07-22 | -17.21 | -11.27 | 5.94 | PB23+E04 SELL | 5.94 |

Ba ngày được chọn theo chênh lệch tốt nhất từng năm. Nếu bỏ ba ngày mà chênh lệch âm thì phần cải thiện phụ thuộc nhiều vào những ngày này. Nhóm có biến động lớn nhất tính theo trị tuyệt đối. [Cả ba ngày tốt nhất và ba ngày kém nhất](DailyDrivers.csv).

| Cấu hình | Tháng đóng góp tốt nhất | Δ net tháng này | Δ net bỏ tháng này | Số tháng tốt hơn | Số tháng kém hơn |
| --- | --- | --- | --- | --- | --- |
| Soft | 2026-06 | 33.47 | 19.80 | 9 | 3 |
| Full | 2026-06 | 32.73 | 9.45 | 7 | 5 |
| Filter | 2026-06 | 32.71 | 0.46 | 6 | 6 |
| Wide | 2026-06 | 25.90 | -26.51 | 3 | 5 |
| Cost | 2026-06 | 33.21 | -7.88 | 4 | 7 |
| Sell | 2026-01 | 4.18 | 1.82 | 7 | 5 |
| Brake | 2026-03 | 13.55 | -5.26 | 7 | 2 |

Đo mức tăng net so với RC11 theo tháng mở lệnh. Cột bỏ tháng cho biết chênh lệch còn lại nếu loại cùng tháng ở cả hai cấu hình. [Chi tiết](MonthlyDelta.csv).

| Cấu hình | Δ net | Bỏ ngày tốt nhất | Bỏ 3 ngày tốt nhất | Bỏ 5 ngày tốt nhất | Ngày tốt hơn | Ngày kém hơn |
| --- | --- | --- | --- | --- | --- | --- |
| Brake | 8.29 | 1.56 | -5.19 | -5.46 | 53 | 17 |
| Cost | 25.33 | -6.00 | -8.40 | -9.16 | 63 | 37 |
| Filter | 33.17 | 1.84 | -9.53 | -14.87 | 76 | 52 |
| Full | 42.18 | 10.85 | -2.47 | -13.84 | 92 | 58 |
| Sell | 6.00 | 0.30 | -8.78 | -9.04 | 42 | 36 |
| Soft | 53.27 | 21.94 | 8.63 | -0.25 | 103 | 43 |
| Wide | -0.61 | -31.90 | -44.30 | -55.52 | 10 | 52 |

Các cột bỏ ngày đo phần chênh lệch net còn lại sau khi loại những ngày đóng góp nhiều nhất cho mức cải thiện. Ngày được xếp theo chênh lệch giữa hai cấu hình.

| Cấu hình | Số ngày/khối | PF P5 | PF P50 | PF P95 | Δ net P5 | Δ net P95 | Mẫu có net tốt hơn RC11 (%) | Mẫu đạt PF 2,50 (%) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Brake | 5 | 2.0059 | 2.4492 | 3.0436 | -9.61 | 27.67 | 80.32 | 43.57 |
| Brake | 20 | 2.0305 | 2.4451 | 3.0648 | -10.81 | 32.74 | 74.7 | 43.36 |
| Cost | 5 | 2.0416 | 2.4734 | 3.0639 | -12.35 | 86.63 | 68.3 | 46.57 |
| Cost | 20 | 2.0692 | 2.4743 | 3.0857 | -13.42 | 88.73 | 67.29 | 46.69 |
| Filter | 5 | 2.0563 | 2.4930 | 3.0857 | -8.73 | 92.26 | 84.2 | 49.15 |
| Filter | 20 | 2.0805 | 2.4925 | 3.1204 | -6.25 | 93.60 | 85.23 | 49.2 |
| Full | 5 | 2.0643 | 2.5082 | 3.1079 | -6.17 | 104.00 | 90.69 | 51.04 |
| Full | 20 | 2.0884 | 2.5079 | 3.1429 | -6.24 | 101.61 | 90.85 | 51.05 |
| Sell | 5 | 2.0114 | 2.4549 | 3.0486 | -7.25 | 21.31 | 73.22 | 44.01 |
| Sell | 20 | 2.0325 | 2.4489 | 3.0824 | -3.09 | 16.63 | 84.45 | 43.99 |
| Soft | 5 | 2.0706 | 2.5138 | 3.1150 | 10.17 | 112.34 | 99.57 | 51.91 |
| Soft | 20 | 2.0938 | 2.5151 | 3.1525 | 9.63 | 110.76 | 99.6 | 52.05 |
| RC11 | 5 | 1.9997 | 2.4364 | 3.0266 | 0.00 | 0.00 | — | 41.83 |
| RC11 | 20 | 2.0222 | 2.4314 | 3.0491 | 0.00 | 0.00 | — | 41.66 |
| Wide | 5 | 2.0405 | 2.4789 | 3.0726 | -52.38 | 59.87 | 46.09 | 47.36 |
| Wide | 20 | 2.0663 | 2.4793 | 3.0976 | -51.26 | 55.29 | 46.71 | 47.02 |

Mỗi hàng dùng 10.000 mẫu ghép cặp theo khối ngày mở lệnh. Các phân vị mô tả độ nhạy trên dữ liệu từng dùng để chọn quy tắc. Không suy ra xác suất thắng trong tương lai. [Cách tính](README.md) · [Dữ liệu](Resampling.csv)

## Tách lệnh nhiều tín hiệu thành COMBINED

| Setup | Lệnh | Net RC11 | Net RC12 | PF RC11 | PF RC12 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 711 | 287.06 | 291.83 | 2.0721 | 2.0824 |
| PB200 | 62 | 36.65 | 37.94 | 3.4385 | 3.5243 |
| E01 | 432 | 174.97 | 177.21 | 2.8008 | 2.8209 |
| E02 | 167 | 110.52 | 109.00 | 2.3559 | 2.3040 |
| E03 | 8 | -0.32 | -0.37 | 0.9194 | 0.9080 |
| E04 | 240 | 195.21 | 232.33 | 3.1416 | 5.2945 |
| E05 | 0 | 0.00 | 0.00 | — | — |
| E06 | 0 | 0.00 | 0.00 | — | — |
| E07 | 29 | 197.95 | 198.70 | 2.8137 | 2.8181 |
| SWEEP | 166 | 790.11 | 792.58 | 2.5782 | 2.5736 |
| COMBINED | 632 | 290.25 | 296.45 | 2.0007 | 2.0616 |

E05 và E06 chỉ xuất hiện cùng các tín hiệu khác. Đánh giá riêng E03 thuần vì kết quả có thể khác khi tính cả lệnh nhiều tín hiệu.

## Bao gồm tín hiệu trùng

| Setup | Lệnh | Net RC11 | Net RC12 | PF RC11 | PF RC12 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 1032 | 428.13 | 438.66 | 2.0330 | 2.0818 |
| PB200 | 311 | 140.78 | 141.69 | 2.1282 | 2.1303 |
| E01 | 689 | 295.03 | 297.71 | 2.3218 | 2.3326 |
| E02 | 167 | 110.52 | 109.00 | 2.3559 | 2.3040 |
| E03 | 11 | 6.29 | 6.24 | 2.1520 | 2.1325 |
| E04 | 640 | 387.88 | 431.58 | 2.3724 | 2.8427 |
| E05 | 4 | 4.44 | 4.44 | — | — |
| E06 | 60 | 30.07 | 30.10 | 3.5418 | 3.5444 |
| E07 | 29 | 197.95 | 198.70 | 2.8137 | 2.8181 |
| SWEEP | 166 | 790.11 | 792.58 | 2.5782 | 2.5736 |

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. Cần thận trọng với E05 vì mẫu nhỏ. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
