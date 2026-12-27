# SP500ema 1.087 · RC7 Trio

[So sánh tương tác](Report.html) · [Preset Trio](Tester/US500m-M1-1.087-Trio.set) · [Quy tắc](README.md) · [Nhật ký lựa chọn](Selection.json)

**US500m M1, từ 01/01 đến hết 17/12/2026 theo máy chủ.** Độ trễ cố định 200 ms. Giới hạn 10 vị thế độc lập, tối đa quan sát được 6. Chỉ chạy Strategy Tester.

## Kết quả liên tục

| Chỉ tiêu | RC6 StallGuard | RC7 Trio |
| --- | --- | --- |
| Net USD | 1743.93 | 1825.56 |
| PF | 1.8381 | 1.9255 |
| Số lệnh | 2674 | 2642 |
| Lệnh/ngày trên 301 ngày hợp lệ | 8.88 | 8.78 |
| Tỷ lệ thắng % | 88.22 | 88.30 |
| Drawdown equity % | 1.3035 | 1.1844 |
| Tổng lãi USD | 3824.73 | 3798.10 |
| Tổng lỗ USD | 2080.80 | 1972.54 |
| Số lệnh lỗ từ 10 USD | 75 | 69 |
| Tổng lỗ nhóm này USD | 1294.82 | 1198.18 |
| Lệnh tệ nhất USD | -24.09 | -24.18 |

Net tăng 81.63 USD. Khi đối chiếu điểm vào, 50 lệnh của RC6 có net -70.51 USD không còn xuất hiện. Có 18 lệnh mới với net 2.94 USD. 2624 lệnh ghép được tăng tổng cộng 8.18 USD. [Chi tiết ghép lệnh](Matching.csv).

## Sàng lọc

| Cấu hình | Lệnh 2026 | Net 2026 | PF 2026 | DD % | PF 2025 | PF 08–15/12 | PF 16–17/12 | Đạt bộ tiêu chí |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Trio | 2642 | 1825.56 | 1.9255 | 1.1844 | 1.1841 | 1.6905 | 1.1185 | Đạt |
| Pair | 2654 | 1813.05 | 1.9113 | 1.1839 | 1.1789 | 1.6903 | 0.6859 | Đạt |
| Soft | 2652 | 1813.03 | 1.9112 | 1.1832 | 1.1805 | 1.6905 | 0.6859 | Đạt |
| Cost | 2669 | 1805.98 | 1.8948 | 1.3035 | 1.1679 | 1.6903 | 0.4249 | — |
| Depth | 2659 | 1750.35 | 1.8528 | 1.1839 | 1.1790 | 1.5254 | 0.4943 | — |
| Range | 2662 | 1756.52 | 1.8512 | 1.3044 | 1.1764 | 1.5256 | 0.4299 | — |
| RC6 | 2674 | 1743.93 | 1.8381 | 1.3035 | 1.1680 | 1.5254 | 0.3460 | — |
| Lock | 2680 | 1475.92 | 1.7506 | 1.6117 | 1.2010 | 1.1805 | 0.3126 | — |

Chọn PF liên tục cao nhất trong nhóm đạt điều kiện ở [Screen.csv](Screen.csv). Hai cột cuối tháng 12 là các lượt chạy riêng. Không cộng số liệu đó vào kỳ liên tục. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

| Kỳ chạy | Lệnh | Net RC6 | Net RC7 | PF RC6 | PF RC7 | DD RC7 % |
| --- | --- | --- | --- | --- | --- | --- |
| Dec16 | 12 | -41.51 | 2.34 | 0.3460 | 1.1185 | 0.2814 |
| Dec08 | 96 | 55.98 | 66.40 | 1.5254 | 1.6905 | 0.6103 |
| H124 | 4 | 5.70 | 5.70 | 571.0000 | 571.0000 | 0.1831 |
| H224 | 391 | 85.44 | 83.32 | 1.3380 | 1.3297 | 0.5565 |
| Y25 | 2566 | 370.88 | 400.31 | 1.1680 | 1.1841 | 1.5983 |
| Y26 | 2642 | 1743.93 | 1825.56 | 1.8381 | 1.9255 | 1.1844 |

## Độ ổn định

| Theo ngày mở lệnh liên tục | Lệnh RC7 | Net RC6 | Net RC7 | PF RC6 | PF RC7 |
| --- | --- | --- | --- | --- | --- |
| JanNov | 2432 | 1622.95 | 1637.87 | 1.9106 | 1.9416 |
| Dec01_07 | 99 | 101.02 | 110.66 | 1.9700 | 2.1668 |
| Dec08_15 | 98 | 63.11 | 74.47 | 1.5019 | 1.6477 |
| Dec16_17 | 13 | -43.15 | 2.56 | 0.3712 | 1.1100 |
| ToDec07 | 2531 | 1723.97 | 1748.53 | 1.9139 | 1.9532 |
| ToDec15 | 2629 | 1787.08 | 1823.00 | 1.8881 | 1.9352 |

- Hai ngày 16–17/12 đã dùng để tìm bộ lọc, đóng góp 45.71 USD, tương đương 56.00% phần tăng net. Đến hết 15/12, net cải thiện 35.92 USD. Tháng 1–11 tăng 14.92 USD.
- RC7 có 12/12 tháng net dương, tháng 12 mới tính đến 17/12. Bỏ từng tháng trong bảng lệnh cho PF thấp nhất 1.8486 khi bỏ 2026-04. [Xem từng tháng](Blocks.csv).
- Trong 235 cửa sổ 20 ngày có lệnh, RC7 có 223 cửa sổ lãi so với 226 của RC6. Net cao hơn trong 98 cửa sổ và thấp hơn trong 132. Kỳ tệ nhất đạt -29.78 USD so với -29.23 USD. Các cửa sổ chồng lấn nhau.
- Nếu nới đồng thời ba ngưỡng theo Soft, net chạy riêng 16–17/12 còn -10.11 USD. Cần giữ nguyên preset để kiểm tra trên dữ liệu mới sau 17/12. Chưa có forward độc lập.

## Tách lệnh nhiều tín hiệu thành COMBINED

| Setup | Lệnh | Net RC6 | Net RC7 | PF RC6 | PF RC7 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 777 | 222.13 | 236.60 | 1.6134 | 1.6881 |
| PB200 | 54 | 26.66 | 29.47 | 2.7738 | 3.0185 |
| E01 | 444 | 147.45 | 150.93 | 2.1998 | 2.2280 |
| E02 | 161 | 108.69 | 108.24 | 2.0466 | 2.4897 |
| E03 | 8 | -0.33 | -0.33 | 0.9158 | 0.9158 |
| E04 | 275 | 183.86 | 184.07 | 2.5020 | 2.5078 |
| E05 | 0 | 0.00 | 0.00 | — | — |
| E06 | 0 | 0.00 | 0.00 | — | — |
| E07 | 37 | 147.99 | 147.87 | 1.8844 | 1.8839 |
| SWEEP | 207 | 634.56 | 698.53 | 1.7356 | 1.8745 |
| COMBINED | 679 | 272.92 | 270.18 | 1.8513 | 1.8276 |

E03 đứng riêng vẫn âm với 8 lệnh. E05 và E06 chỉ xuất hiện cùng các tín hiệu khác.

## Bao gồm tín hiệu trùng

| Setup | Lệnh | Net RC6 | Net RC7 | PF RC6 | PF RC7 |
| --- | --- | --- | --- | --- | --- |
| PB23 | 1129 | 346.51 | 355.59 | 1.6432 | 1.6756 |
| PB200 | 302 | 140.15 | 137.62 | 2.2558 | 2.1756 |
| E01 | 717 | 268.06 | 273.58 | 2.0725 | 2.0945 |
| E02 | 161 | 108.69 | 108.24 | 2.0466 | 2.4897 |
| E03 | 11 | 6.13 | 6.13 | 2.1394 | 2.1394 |
| E04 | 722 | 349.11 | 351.93 | 1.9777 | 1.9865 |
| E05 | 4 | 4.40 | 4.40 | — | — |
| E06 | 60 | 27.95 | 28.55 | 3.3626 | 3.4134 |
| E07 | 37 | 147.99 | 147.87 | 1.8844 | 1.8839 |
| SWEEP | 207 | 634.56 | 698.53 | 1.7356 | 1.8745 |

Mỗi lệnh có thể xuất hiện nhiều lần ở bảng này. PF để trống khi chưa có lỗ hoặc chưa có lệnh. E05 chỉ có 4 lệnh thắng. [Chi tiết theo chiều](Lanes.csv) · [Chi tiết lỗ lớn](TailLoss.csv).
