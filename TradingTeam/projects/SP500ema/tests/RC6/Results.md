# SP500ema 1.086 · Kết quả RC6

**StallGuard** có PF kỳ chính cao nhất trong các cấu hình đạt tiêu chí RC6. PF đạt 1,9139 từ 01/01 đến hết 07/12/2026 và 1,5254 trong tuần 08–15/12/2026. Cả hai kỳ đã tham gia tinh chỉnh. Bản này chỉ chạy trong Strategy Tester.

[So sánh tương tác](./Report.html) · [Quy tắc và ngưỡng](./README.md) · [Preset StallGuard](./Tester/US500m-M1-1.086-StallGuard.set) · [Kết quả từng lượt](./Runs.csv) · [Sàng lọc](./Screen.csv)

## Kiểm tra sau khi cố định cấu hình

| Kỳ 2026 | Cấu hình | Lệnh | Lệnh/ngày | Thắng % | PF | Net USD | DD % |
|---|---:|---:|---:|---:|---:|---:|---:|
| 01/01–17/12 | JointWide | 2650 | 8,80 | 88,68 | 1,8026 | 1.680,86 | 1,4225 |
| 01/01–17/12 | StallGuard | 2674 | 8,88 | 88,22 | 1,8381 | 1.743,93 | 1,3035 |
| 16–17/12 | JointWide | 16 | 8,00 | 75,00 | 0,3460 | -41,51 | 0,4192 |
| 16–17/12 | StallGuard | 16 | 8,00 | 75,00 | 0,3460 | -41,51 | 0,4192 |

Kỳ liên tục chạy một lần từ đầu năm, giữ trạng thái EA qua các ngày chia kỳ và bao gồm dữ liệu đã dùng chọn tham số. Chỉ hai ngày 16–17/12 được giữ riêng đến sau khi đã lưu [cấu hình](./Selection.json). Cả hai bản đều có 16 giao dịch trùng thời điểm, chiều, tín hiệu và net. Không có giao dịch thuộc hai nhóm BUY đã sửa.

Trong hai ngày mới, 12 lệnh thắng mang về 21,96 USD còn 4 lệnh thua mất 63,47 USD. SWEEP âm 16,17 USD, E02 âm 14,43 USD, PB23 âm 11,26 USD và E01 dương 0,35 USD. Đây là backtest trên mẫu nhỏ. [Lệnh trong hai ngày](./Holdout/Positions.csv) · [Lượt chạy liên tục](./Continuous/Runs.csv).

## Thay đổi so với RC5 JointWide

| Chỉ tiêu | JointWide kỳ chính | StallGuard kỳ chính | Thay đổi | JointWide 08–15/12 | StallGuard 08–15/12 |
|---|---:|---:|---:|---:|---:|
| Lệnh | 2.531 | 2.555 | +24 | 98 | 98 |
| Lệnh/ngày | 8,67 | 8,75 | +0,08 | 14,00 | 14,00 |
| Tỷ lệ thắng % | 88,98 | 88,49 | -0,49 | 83,67 | 83,67 |
| Profit factor | 1,8734 | 1,9139 | +0,0405 | 1,5254 | 1,5254 |
| Net USD | 1.660,55 | 1.723,97 | +63,42 | 55,98 | 55,98 |
| Drawdown equity % | 1,4225 | 1,3035 | -0,1190 | 0,6103 | 0,6103 |
| Đỉnh vị thế | 6 | 6 | 0 | 3 | 3 |

Chênh lệch tỷ lệ thắng và drawdown tính theo điểm phần trăm. Lệnh/ngày dùng số ngày hợp lệ của EA, kể cả ngày không có lệnh. Kỳ chính có 292 ngày hợp lệ. Tuần 08–15/12 có 7 ngày hợp lệ.

## So sánh cấu hình

Trace là RC5 JointWide chạy lại. Hai cột lệnh trùng chỉ tính BUY có đúng PB23 và PB200 trong kỳ chính. Giá trị tiền tính bằng USD.

| Tên | PF 2025 | PF kỳ chính | Net kỳ chính | PF lệnh trùng | Net lệnh trùng | PF 08–15/12 | Net 08–15/12 | Đạt RC6 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| StallGuard | 1,1680 | 1,9139 | 1.723,97 | 1,6813 | 27,34 | 1,5254 | 55,98 | Có |
| Trio | 1,1804 | 1,9099 | 1.719,04 | 1,6803 | 27,30 | 1,5254 | 55,98 | Có |
| Stall | 1,1549 | 1,8996 | 1.696,17 | 1,6942 | 27,86 | 1,5254 | 55,98 | Không |
| StallSlope | 1,1699 | 1,8945 | 1.690,18 | 1,6942 | 27,86 | 1,5254 | 55,98 | Không |
| Guard | 1,1586 | 1,8885 | 1.689,54 | 1,1313 | 8,52 | 1,5254 | 55,98 | Không |
| Chase | 1,1487 | 1,8765 | 1.659,90 | 1,1415 | 7,87 | 1,5254 | 55,98 | Không |
| Trace | 1,1461 | 1,8734 | 1.660,55 | 1,1497 | 9,62 | 1,5254 | 55,98 | Không |
| Slope | 1,1589 | 1,8690 | 1.655,23 | 1,1497 | 9,62 | 1,5254 | 55,98 | Không |
| Lock | 1,1429 | 1,8506 | 1.620,83 | 0,8997 | -5,02 | 1,5254 | 55,98 | Không |

RC6 giữ các ngưỡng RC5 và yêu cầu PF kỳ chính ≥ 1,90, net kỳ chính trên 1.660,55 USD, PF năm 2025 trên 1,1461, PF riêng nhóm BUY trùng PB23 và PB200 ≥ 1,50 với net dương. Các nhóm gộp có PF tính được phải đạt từ 1,50.

## Kiểm tra lịch sử trước 2026

| Kỳ | Lệnh | Net JointWide | Net StallGuard | PF JointWide | PF StallGuard | DD StallGuard % |
|---|---:|---:|---:|---:|---:|---:|
| Nửa đầu 2024 | 4 | 5,70 | 5,70 | 571,0000 | 571,0000 | 0,1831 |
| Nửa cuối 2024 | 392 | 79,21 | 85,44 | 1,3062 | 1,3380 | 0,5564 |
| 2025 | 2576 | 325,54 | 370,88 | 1,1461 | 1,1680 | 1,7238 |

Journal ghi nhận tick thật từ 01/01/2026. Các kỳ 2024–2025 dùng tick mô phỏng từ nến M1. Nửa đầu 2024 chỉ có 4–5 lệnh. PF 571 ở các lượt có 4 lệnh xuất phát từ tổng lỗ 0,01 USD, không đủ mẫu để kết luận.

## Kết quả theo setup trong kỳ chính

| Setup | Lệnh gộp | Net JointWide | Net StallGuard | PF JointWide | PF StallGuard | PF lệnh thuần |
|---|---:|---:|---:|---:|---:|---:|
| PB23 | 1082 | 311,49 | 343,65 | 1,5732 | 1,6691 | 1,6506 |
| PB200 | 299 | 121,02 | 140,15 | 1,9041 | 2,2558 | 2,7738 |
| E01 | 684 | 264,69 | 269,22 | 2,1116 | 2,1281 | 2,3152 |
| E02 | 184 | 129,89 | 124,27 | 2,6038 | 2,4386 | 2,4386 |
| E03 | 10 | 7,49 | 8,64 | 3,6098 | 4,0105 | 2,5461 |
| E04 | 718 | 340,83 | 348,33 | 1,9530 | 1,9810 | 2,5020 |
| E05 | 4 | 4,40 | 4,40 | — | — | — |
| E06 | 60 | 28,08 | 27,95 | 3,7026 | 3,3626 | — |
| E07 | 37 | 117,34 | 147,99 | 1,7019 | 1,8844 | 1,8844 |
| SWEEP | 178 | 593,86 | 598,21 | 1,8220 | 1,8255 | 1,8255 |

Mỗi dòng gộp tính tất cả các vị thế mang tín hiệu đó. Tránh cộng trực tiếp các dòng vì có vị thế trùng tín hiệu. Dấu gạch ngang nghĩa là không có lỗ gộp để tính PF. Xem [từng tổ hợp và chiều](./ExactSignals.csv) hoặc [nhóm thuần và nhóm gộp](./Lanes.csv).

| Tổ hợp | Lệnh JointWide | Lệnh StallGuard | Net JointWide | Net StallGuard | PF StallGuard |
|---|---:|---:|---:|---:|---:|
| PB23+PB200 BUY | 81 | 81 | 9,62 | 27,34 | 1,6813 |
| PB23+PB200 SELL | 28 | 29 | 14,43 | 14,62 | 3,4696 |
| PB23+E04 BUY | 106 | 106 | 27,70 | 36,01 | 1,3602 |
| PB23 SELL | 594 | 599 | 164,64 | 169,48 | 1,6277 |
| SWEEP SELL | 136 | 136 | 433,93 | 437,41 | 1,6622 |
| SWEEP BUY | 42 | 42 | 159,93 | 160,80 | 3,5086 |

## Độ ổn định

| Cấu hình | Khoảng 20 ngày | Net dương | PF ≥ 1,50 | Net thấp nhất | Ngày bắt đầu | Ngày kết thúc |
|---|---:|---:|---:|---:|---:|---:|
| Trace | 228 | 221 | 161 | -26,19 | 2026-09-15 | 2026-10-13 |
| StallGuard | 228 | 219 | 165 | -29,23 | 2026-05-21 | 2026-06-17 |

Dùng cùng mốc thời gian cho mọi cấu hình. Các khoảng trượt 20 ngày có lệnh chồng lấn nhau. Kỳ chính có 12/12 tháng có lệnh đạt net dương. Lần lượt bỏ từng tháng, PF thấp nhất còn 1,8315. Tháng 12 kỳ chính chỉ gồm bảy ngày đầu.

Tuần 08–15/12 còn 28,96 USD khi loại ngày mở lệnh tốt nhất. Lần lượt bỏ từng ngày, PF thấp nhất còn 1,2886. Nếu loại giao dịch mang tín hiệu SWEEP khỏi sổ thì net còn 8,36 USD. Đây là phép đo độ nhạy trên các giao dịch đã khớp.

## Phạm vi xác nhận

US500m M1, trễ 200 ms, giới hạn 10 vị thế độc lập. Đã đối chiếu 50.295 vị thế tính cả chạy lại và khớp 5.568 vị thế Trace với RC5 JointWide. Biên dịch sạch, đạt 292/292 kiểm thử. [Bằng chứng](./Validation.txt) · [Khoảng 20 ngày](./WindowSummary.csv) · [Phân tích độ nhạy](./Stability.csv).

Chưa có forward demo RC6. Cần giữ cố định preset trước khi đánh giá trên dữ liệu mới. Theo kế hoạch trước đó, xem lại sau ít nhất 20 phiên và 200 lệnh đã đóng.
