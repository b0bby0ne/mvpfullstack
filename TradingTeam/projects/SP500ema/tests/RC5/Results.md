# SP500ema 1.085 · Kết quả RC5

**JointWide** có PF kỳ chính cao nhất trong các cấu hình đạt tiêu chí RC5. PF đạt 1,8734 từ 01/01 đến hết 07/12/2026 và 1,5254 trong tuần 08–15/12/2026. Cả hai kỳ đã tham gia tinh chỉnh. Bản này chỉ chạy trong Strategy Tester.

[So sánh tương tác](./Report.html) · [Quy tắc và ngưỡng](./README.md) · [Preset JointWide](./Tester/US500m-M1-1.085-JointWide.set) · [Kết quả 40 lượt](./Runs.csv) · [Sàng lọc](./Screen.csv)

## Thay đổi so với RC4 Mid

| Chỉ tiêu | Mid kỳ chính | JointWide kỳ chính | Thay đổi | Mid 08–15/12 | JointWide 08–15/12 |
|---|---:|---:|---:|---:|---:|
| Lệnh | 2.557 | 2.531 | -26 | 98 | 98 |
| Lệnh/ngày | 8,76 | 8,67 | -0,09 | 14,00 | 14,00 |
| Tỷ lệ thắng % | 89,09 | 88,98 | -0,11 | 83,67 | 83,67 |
| Profit factor | 1,8098 | 1,8734 | +0,0636 | 1,5386 | 1,5254 |
| Net USD | 1.581,53 | 1.660,55 | +79,02 | 57,39 | 55,98 |
| Drawdown equity % | 1,4098 | 1,4225 | +0,0127 | 0,5963 | 0,6103 |
| Đỉnh vị thế | 6 | 6 | 0 | 3 | 3 |

Chênh lệch tỷ lệ thắng và drawdown tính theo điểm phần trăm. Lệnh/ngày dùng số ngày hợp lệ của EA, kể cả ngày không có lệnh. Kỳ chính có 292 ngày hợp lệ. Tuần 08–15/12 có 7 ngày hợp lệ.

## So sánh cấu hình

Trace là RC4 Mid chạy lại. Các cột PB23 và SWEEP lấy từ kỳ chính. Giá trị tiền tính bằng USD.

| Tên | PF 2025 | PF kỳ chính | Net kỳ chính | PF PB23 gộp | Net SWEEP | PF 08–15/12 | Net 08–15/12 | Đạt RC5 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| JointWide | 1,1461 | 1,8734 | 1.660,55 | 1,5732 | 593,86 | 1,5254 | 55,98 | Có |
| JointFlex | 1,1454 | 1,8688 | 1.651,80 | 1,5726 | 585,51 | 1,5122 | 54,58 | Có |
| Joint | 1,1462 | 1,8609 | 1.635,65 | 1,5717 | 569,85 | 1,5386 | 57,39 | Không |
| Room | 1,1310 | 1,8427 | 1.615,01 | 1,5164 | 579,43 | 1,5386 | 57,39 | Có |
| Heat | 1,1384 | 1,8328 | 1.608,13 | 1,5024 | 568,73 | 1,5386 | 57,39 | Không |
| Wide | 1,1135 | 1,8209 | 1.604,54 | 1,4453 | 600,39 | 1,5254 | 55,98 | Không |
| Flex | 1,1129 | 1,8177 | 1.597,32 | 1,4473 | 592,07 | 1,5122 | 54,58 | Không |
| Trace | 1,1136 | 1,8098 | 1.581,53 | 1,4461 | 577,24 | 1,5386 | 57,39 | Không |

RC5 yêu cầu vượt qua sàng lọc lịch sử, giữ các mốc RC4, đưa PF PB23 gồm cả lệnh trùng lên ít nhất 1,50 và tăng net SWEEP so với Mid. So với mức SWEEP 640,24 USD của RC3, chênh lệch của JointWide là -46,38 USD.

## Kiểm tra lịch sử trước 2026

| Kỳ | Lệnh | Net Mid | Net JointWide | PF Mid | PF JointWide | DD JointWide % |
|---|---:|---:|---:|---:|---:|---:|
| Nửa đầu 2024 | 4 | -9,30 | 5,70 | 0,3804 | 571,0000 | 0,1831 |
| Nửa cuối 2024 | 389 | 80,42 | 79,21 | 1,3037 | 1,3062 | 0,6236 |
| 2025 | 2546 | 260,65 | 325,54 | 1,1136 | 1,1461 | 1,7738 |

Journal ghi nhận tick thật từ 01/01/2026. Các kỳ 2024–2025 dùng tick mô phỏng từ nến M1. Nửa đầu 2024 chỉ có 4–5 lệnh. PF 571 ở các lượt có 4 lệnh xuất phát từ tổng lỗ 0,01 USD, không đủ mẫu để kết luận.

## Kết quả theo setup trong kỳ chính

| Setup | Lệnh gộp | Net Mid | Net JointWide | PF Mid | PF JointWide | PF lệnh thuần |
|---|---:|---:|---:|---:|---:|---:|
| PB23 | 1073 | 274,94 | 311,49 | 1,4461 | 1,5732 | 1,6397 |
| PB200 | 294 | 93,04 | 121,02 | 1,5327 | 1,9041 | 2,7712 |
| E01 | 677 | 250,95 | 264,69 | 2,0524 | 2,1116 | 2,3055 |
| E02 | 183 | 117,96 | 129,89 | 2,3779 | 2,6038 | 2,6038 |
| E03 | 10 | 7,44 | 7,49 | 3,5923 | 3,6098 | 2,5461 |
| E04 | 708 | 340,97 | 340,83 | 1,9837 | 1,9530 | 2,5931 |
| E05 | 4 | 4,36 | 4,40 | — | — | — |
| E06 | 58 | 27,38 | 28,08 | 3,6531 | 3,7026 | — |
| E07 | 37 | 111,87 | 117,34 | 1,6719 | 1,7019 | 1,7019 |
| SWEEP | 178 | 577,24 | 593,86 | 1,8156 | 1,8220 | 1,8220 |

Mỗi dòng gộp tính tất cả các vị thế mang tín hiệu đó. Tránh cộng trực tiếp các dòng vì có vị thế trùng tín hiệu. Dấu gạch ngang nghĩa là không có lỗ gộp để tính PF. Xem [từng tổ hợp và chiều](./ExactSignals.csv) hoặc [nhóm thuần và nhóm gộp](./Lanes.csv).

| Tổ hợp | Lệnh Mid | Lệnh JointWide | Net Mid | Net JointWide | PF JointWide |
|---|---:|---:|---:|---:|---:|
| PB23+PB200 BUY | 97 | 81 | -12,59 | 9,62 | 1,1497 |
| PB23+PB200 SELL | 25 | 28 | 11,87 | 14,43 | 3,4375 |
| PB23 SELL | 632 | 594 | 156,88 | 164,64 | 1,6122 |
| SWEEP SELL | 135 | 136 | 418,73 | 433,93 | 1,6586 |
| SWEEP BUY | 42 | 42 | 158,51 | 159,93 | 3,5142 |

## Độ ổn định

| Cấu hình | Khoảng 20 ngày | Net dương | PF ≥ 1,50 | Net thấp nhất | Ngày bắt đầu | Ngày kết thúc |
|---|---:|---:|---:|---:|---:|---:|
| Trace | 229 | 222 | 151 | -24,80 | 2026-09-15 | 2026-10-13 |
| JointWide | 229 | 222 | 163 | -26,19 | 2026-09-15 | 2026-10-13 |

Dùng cùng mốc thời gian cho mọi cấu hình. Các khoảng trượt 20 ngày có lệnh chồng lấn nhau. Kỳ chính có 12/12 tháng có lệnh đạt net dương. Lần lượt bỏ từng tháng, PF thấp nhất còn 1,7916. Tháng 12 kỳ chính chỉ gồm bảy ngày đầu.

Tuần 08–15/12 còn 28,96 USD khi loại ngày mở lệnh tốt nhất. Lần lượt bỏ từng ngày, PF thấp nhất còn 1,2886. Nếu loại giao dịch mang tín hiệu SWEEP khỏi sổ thì net còn 8,36 USD. Đây là phép đo độ nhạy trên các giao dịch đã khớp.

## Phạm vi xác nhận

US500m M1, trễ 200 ms, giới hạn 10 vị thế độc lập. Đã đối chiếu 44.800 vị thế tính cả chạy lại và khớp 5.633 vị thế Trace với RC4 Mid. Biên dịch sạch, đạt 268/268 kiểm thử. [Bằng chứng](./Validation.txt) · [Khoảng 20 ngày](./WindowSummary.csv) · [Phân tích độ nhạy](./Stability.csv).

Chưa có forward demo RC5. Cần giữ cố định preset trước khi đánh giá trên dữ liệu mới. Theo kế hoạch trước đó, xem lại sau ít nhất 20 phiên và 200 lệnh đã đóng.
