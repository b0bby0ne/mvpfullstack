# SP500ema 1.095 · RC14 · US500m M1

**Chỉ dùng trong Strategy Tester.** Late được chọn để kiểm tra riêng. Chưa có cấu hình đạt đủ các điều kiện. Giữ nguyên bản demo. [Bảng tương tác](Report.html) · [Đối chiếu lịch khớp](Replay.md) · [Kiểm chứng sau khi khóa](Day/Review.md) · [Kế hoạch](Forward.md)

**Kỳ giữ riêng 19–23/12** · Late có 22/29 lệnh thắng, net **-58,12 USD**, PF **0,2432**. Tổng lãi 18,68 USD và tổng lỗ 76,80 USD. Xem [từng lệnh thua](Day/Review.md).

Độ trễ mô phỏng 200 ms, vốn 10.000 USD, tối đa 10 vị thế độc lập. RC13 trong các bảng là Blend chạy lại cùng phiên. Trong năm 2026, phiên 24/12 không khớp lệnh vào thứ Sáu. Bản lưu ngày 19/12 có 443 lệnh thứ Sáu. Không so sánh trực tiếp mức PF giữa hai phiên.

## So sánh cùng phiên

| Cấu hình | Kỳ | Lệnh | Lệnh/ngày | Thắng % | Net USD | PF | DD % | Δ net USD |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| RC13 | 2026.01.01 | 1885 | 6,26 | 90,45 | 1.725,21 | 2,8186 | 0,6588 | 0,00 |
| Late | 2026.01.01 | 1863 | 6,19 | 90,61 | 1.740,76 | 2,8690 | 0,6594 | +15,55 |
| RC13 | 2025.01.01 | 1840 | 5,90 | 87,17 | 518,21 | 1,3579 | 0,7102 | 0,00 |
| Late | 2025.01.01 | 1832 | 5,87 | 87,12 | 519,28 | 1,3586 | 0,7102 | +1,07 |
| RC13 | 2026.12.08 | 57 | 8,14 | 84,21 | 6,17 | 1,1045 | 0,4745 | 0,00 |
| Late | 2026.12.08 | 56 | 8,00 | 83,93 | 6,09 | 1,1031 | 0,4745 | -0,08 |
| RC13 | 2026.12.16 | 8 | 4,00 | 100,00 | 22,15 | — | 0,2523 | 0,00 |
| Late | 2026.12.16 | 8 | 4,00 | 100,00 | 22,15 | — | 0,2523 | 0,00 |
| RC13 | 2024.07.01 | 267 | 1,69 | 85,77 | 110,63 | 1,8185 | 0,4978 | 0,00 |
| Late | 2024.07.01 | 267 | 1,69 | 85,77 | 110,63 | 1,8185 | 0,4978 | 0,00 |
| RC13 | 2024.01.01 | 2 | 0,01 | 100,00 | 5,50 | — | 0,1831 | 0,00 |
| Late | 2024.01.01 | 2 | 0,01 | 100,00 | 5,50 | — | 0,1831 | 0,00 |

Kỳ 2026 kết thúc hết 17/12. Hai lượt 08–15/12 và 16–17/12 khởi động lại EA và trùng kỳ năm. Không cộng các lượt. Chỉ 2026 dùng chế độ tick thực. Năm 2024–2025 dùng tick mô phỏng từ M1. Dấu — chỉ PF chưa xác định.

## Tám cấu hình mới, xếp theo PF năm 2026

| Tên | Lệnh | Net 2026 | Δ net | PF 2026 | Net 2025 | PF 2025 | PF 08–15/12 | Chưa đạt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Late | 1863 | 1.740,76 | +15,55 | 2,8690 | 519,28 | 1,3586 | 1,1031 | Dec08 |
| Mix | 1875 | 1.540,21 | -185,00 | 2,8287 | 525,67 | 1,3813 | 1,5734 | noSep, net |
| Sweep | 1892 | 1.618,64 | -106,57 | 2,8248 | 537,82 | 1,3820 | 1,5867 | noSep, net |
| Pair | 1867 | 1.645,90 | -79,31 | 2,8239 | 505,49 | 1,3562 | 1,0958 | noSep, net, 2025, Dec08 |
| Shield | 1896 | 1.684,55 | -40,66 | 2,8174 | 512,66 | 1,3559 | 1,1045 | noSep, net, 2025, Dec08, PF |
| Lock | 1876 | 1.679,46 | -45,75 | 2,8093 | 512,75 | 1,3595 | 1,0954 | noSep, net, 2025, Dec08, PF |
| Tight | 1868 | 1.496,33 | -228,88 | 2,7804 | 483,16 | 1,3452 | 1,5253 | noSep, net, 2025, PF |
| Mild | 1877 | 1.523,01 | -202,20 | 2,7163 | 524,70 | 1,3805 | 1,0447 | noSep, net, Dec08, PF |

Mục tiêu nghiên cứu tiếp theo là PF ≥ 2,80 và net vượt 2.192,11 USD, đồng thời vượt qua [bộ tiêu chí](README.md). Lịch giao dịch thay đổi khiến mốc net tuyệt đối chỉ còn giá trị tham chiếu. Control tắt các quy tắc mới, được kiểm tra khớp từng vị thế với RC13.

## Kiểm tra độ bền của Late

So với RC13 chạy lại, chênh lệch net là +15,55 USD. Riêng tháng 9 đóng góp +14,28 USD. Bỏ tháng 9 còn +1,27 USD. Bỏ ba ngày có mức cải thiện cao nhất trong năm còn -2,93 USD. Với 0,05 USD chi phí bổ sung mỗi lệnh, PF năm 2026 còn 2,7522. [Đóng góp theo tháng](MonthlyDelta.csv) · [Đóng góp theo ngày](DailyDrivers.csv)

| Năm | Δ net | Δ bỏ 3 ngày tốt nhất | PF thêm 0,05 USD/lệnh | Δ net P5 đến P95 | Net 20 ngày yếu nhất | Nhóm yếu nhất |
|---|---:|---:|---:|---:|---:|---:|
| 2026 | +15,55 | -2,93 | 2,7522 | -2,99 đến +40,58 | -18,72 | E07 BUY |
| 2025 | +1,07 | -2,73 | 1,2930 | -3,53 đến +6,62 | -24,74 | E04 BUY |

Loại ba ngày đóng góp nhiều nhất vào phần tăng net ở cả hai sổ lệnh. Lấy mẫu ghép cặp 10.000 lần theo khối 20 ngày có lệnh. Phân vị mô tả độ nhạy trên lịch sử đã dùng. Giả định chi phí chỉ trừ thêm trên sổ lệnh, giữ nguyên khối lượng và giá khớp.

## Setup 2026 · Late

| Tín hiệu | Lệnh | Net RC13 | Net RC14 | Δ net | PF RC13 | PF RC14 |
|---|---:|---:|---:|---:|---:|---:|
| PB23 | 576 | 252,02 | 253,13 | +1,11 | 2,3306 | 2,3356 |
| PB200 | 54 | 47,69 | 47,69 | 0,00 | 67,2361 | 67,2361 |
| E01 | 295 | 146,31 | 160,03 | +13,72 | 3,1945 | 4,2914 |
| E01 SELL | 200 | 87,43 | 101,15 | +13,72 | 2,4940 | 3,4994 |
| E02 | 130 | 114,76 | 114,74 | -0,02 | 3,9223 | 3,9033 |
| E03 | 3 | 1,49 | 1,49 | 0,00 | 10,3125 | 10,3125 |
| E04 | 195 | 143,12 | 143,12 | 0,00 | 3,0775 | 3,0775 |
| E04 BUY | 89 | 116,93 | 116,93 | 0,00 | 6,7206 | 6,7206 |
| E05 | 0 | 0,00 | 0,00 | 0,00 | — | — |
| E06 | 0 | 0,00 | 0,00 | 0,00 | — | — |
| E07 | 17 | 140,01 | 140,01 | 0,00 | 4,0894 | 4,0894 |
| SWEEP | 122 | 666,36 | 667,10 | +0,74 | 3,1044 | 3,1040 |
| SWEEP SELL | 80 | 442,95 | 443,26 | +0,31 | 2,5087 | 2,5078 |
| COMBINED | 471 | 213,45 | 213,45 | 0,00 | 1,9634 | 1,9634 |

## Setup 2025 · Late

| Tín hiệu | Lệnh | Net RC13 | Net RC14 | Δ net | PF RC13 | PF RC14 |
|---|---:|---:|---:|---:|---:|---:|
| PB23 | 280 | 15,07 | 16,96 | +1,89 | 1,0687 | 1,0774 |
| PB200 | 96 | -14,79 | -14,79 | 0,00 | 0,8388 | 0,8388 |
| E01 | 249 | 44,55 | 39,88 | -4,67 | 1,3932 | 1,3520 |
| E01 SELL | 123 | 15,70 | 11,03 | -4,67 | 1,2509 | 1,1763 |
| E02 | 94 | 21,62 | 21,62 | 0,00 | 1,2166 | 1,2166 |
| E03 | 1 | 0,20 | 0,20 | 0,00 | — | — |
| E04 | 297 | 84,46 | 84,11 | -0,35 | 1,3521 | 1,3506 |
| E04 BUY | 99 | -3,02 | -3,02 | 0,00 | 0,9728 | 0,9728 |
| E05 | 0 | 0,00 | 0,00 | 0,00 | — | — |
| E06 | 0 | 0,00 | 0,00 | 0,00 | — | — |
| E07 | 27 | 59,55 | 59,55 | 0,00 | 1,4381 | 1,4381 |
| SWEEP | 30 | 55,20 | 59,34 | +4,14 | 1,4239 | 1,4557 |
| SWEEP SELL | 26 | 39,15 | 43,28 | +4,13 | 1,3006 | 1,3324 |
| COMBINED | 758 | 252,35 | 252,41 | +0,06 | 1,6040 | 1,6042 |

COMBINED gom các lệnh trùng nhiều tín hiệu. Các dòng BUY và SELL là phần chi tiết đã nằm trong tổng setup. [Chi tiết lệnh thay đổi](EntryChanges.csv) · [Toàn bộ tín hiệu](Lanes.csv) · [Các kỳ](Periods.csv) · [Kiểm thử](Validation.txt)
