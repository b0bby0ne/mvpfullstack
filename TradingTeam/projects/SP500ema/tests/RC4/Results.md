# SP500ema 1.084 · Kết quả RC4

**Mid** đạt PF 1,8098 trong kỳ chính và 1,5386 trong tuần 08–15/12/2026. So với RC3 ConfirmTaper, thay đổi net lần lượt là -40,49 USD và 38,25 USD. Cả hai kỳ đã tham gia tinh chỉnh. Giữ bản này trong Strategy Tester.

[So sánh tương tác](./Report.html) · [Quy tắc](./README.md) · [Kết quả 70 lượt](./Runs.csv) · [Sàng lọc](./Screen.csv) · [Theo setup](./Lanes.csv)

Mid thoát sớm khi lệnh BUY trùng E01 và E04 thất bại, yêu cầu E02 SELL phá EMA23 ít nhất 0,25 ATR, giới hạn SL E01 SELL ở 12 ATR với khối lượng tính theo 14 ATR và thu khoảng trailing SWEEP SELL về 1,25 ATR.

Kỳ chính có thêm 6 lệnh và drawdown giảm từ 1,6088% xuống 1,4098%. Riêng SWEEP giảm 63,00 USD trong kỳ chính, đồng thời tăng 16,45 USD trong tuần chẩn đoán. Mid vẫn dưới ngưỡng PF 1,1222 năm 2025. Nên ưu tiên kiểm tra PB23 khi tín hiệu trùng và giữ nguyên cấu hình Mid để đo trên dữ liệu mới.

## So sánh các cấu hình

Kỳ chính từ 01/01 đến hết 07/12/2026. Trace là RC3 ConfirmTaper. Số liệu RC1 lấy từ đợt phát lại cùng điều kiện 200 ms. Tiền tính bằng USD.

| Cấu hình | PF 2025 | Lệnh kỳ chính | PF kỳ chính | Net kỳ chính | DD kỳ chính % | Lệnh 08–15/12 | PF 08–15/12 | Net 08–15/12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| RC1 | 1,1222 | 3.063 | 1,7905 | 1.761,22 | 1,6825 | 122 | 0,6442 | −71,11 |
| Trace | 1,1157 | 2.551 | 1,8239 | 1.622,02 | 1,6088 | 98 | 1,1497 | 19,14 |
| Fail | 1,1143 | 2.556 | 1,8356 | 1.636,57 | 1,6105 | 98 | 1,2976 | 33,73 |
| Shallow | 1,1151 | 2.545 | 1,8306 | 1.629,09 | 1,5411 | 97 | 1,2088 | 25,40 |
| Mid | 1,1136 | 2.557 | 1,8098 | 1.581,53 | 1,4098 | 98 | 1,5386 | 57,39 |
| PairTrail | 1,1016 | 2.550 | 1,7980 | 1.552,13 | 1,3401 | 98 | 1,6359 | 68,22 |
| Cap | 1,0997 | 2.558 | 1,7955 | 1.553,16 | 1,3325 | 98 | 1,6470 | 68,94 |
| Core | 1,1158 | 2.560 | 1,7833 | 1.565,64 | 1,5481 | 98 | 1,4274 | 44,20 |
| Reject | 1,1267 | 2.560 | 1,7806 | 1.514,33 | 1,3978 | 101 | 0,7950 | -30,55 |
| LateLock | 1,1452 | 2.563 | 1,7708 | 1.391,10 | 1,7968 | 99 | 0,8132 | -22,71 |
| Balance | 1,0884 | 2.504 | 1,7657 | 1.494,80 | 1,3146 | 94 | 1,6189 | 66,40 |
| Fade | 1,1185 | 2.565 | 1,7653 | 1.543,83 | 1,6156 | 98 | 1,1860 | 23,07 |
| Trail | 1,1045 | 2.557 | 1,7407 | 1.475,80 | 1,3478 | 98 | 1,6966 | 72,07 |
| Lock | 1,1589 | 2.577 | 1,6790 | 1.161,39 | 2,0035 | 100 | 0,8719 | -13,11 |
| Wick | 1,1124 | 2.593 | 1,6166 | 1.275,26 | 1,5862 | 101 | 1,4969 | 54,19 |

| Tiêu chí | Cấu hình đạt |
|---|---:|
| PF kỳ chính > 1,80 và tuần ≥ 1,50, net tuần dương cho tổng và ba nhóm mục tiêu | Mid |
| Sàng lọc lịch sử gồm PF 2025 và drawdown so với RC1 | Reject |
| Đạt đồng thời hai tiêu chí trên | Không có |

## Mid qua năm giai đoạn

| Kỳ | Lệnh | Lệnh/ngày | Thắng % | PF | Net | DD % | Đỉnh vị thế |
|---|---:|---:|---:|---:|---:|---:|---:|
| Nửa đầu 2024 | 5 | 0,03 | 60,00 | 0,3804 | -9,30 | 0,2291 | 1 |
| Nửa cuối 2024 | 397 | 2,51 | 85,64 | 1,3037 | 80,42 | 0,5991 | 4 |
| 2025 | 2576 | 8,26 | 86,72 | 1,1136 | 260,65 | 1,8560 | 6 |
| Kỳ chính 2026 | 2557 | 8,76 | 89,09 | 1,8098 | 1.581,53 | 1,4098 | 6 |
| 08–15/12/2026 | 98 | 14,00 | 83,67 | 1,5386 | 57,39 | 0,5963 | 3 |

Journal ghi nhận tick thật từ 01/01/2026. Các kỳ 2024–2025 dùng tick mô phỏng từ M1. Số lệnh/ngày chia theo số ngày hợp lệ của EA, gồm cả ngày không có lệnh. Nửa đầu năm 2024 có rất ít lệnh.

## Phân rã theo setup

| Nhóm | Lệnh kỳ chính | Net kỳ chính | PF kỳ chính | Lệnh 08–15/12 | Net tuần RC3 | Net tuần RC4 | PF tuần RC4 |
|---|---:|---:|---:|---:|---:|---:|---:|
| PB23 | 768 | 207,08 | 1,5626 | 44 | 7,41 | 7,81 | 1,4997 |
| PB200 | 52 | 26,14 | 2,7904 | 0 | 0,00 | 0,00 | — |
| E01 | 404 | 138,10 | 2,2213 | 23 | -0,21 | 0,51 | 1,0806 |
| E02 | 181 | 117,96 | 2,3779 | 3 | -4,58 | 1,62 | — |
| E03 | 7 | 2,18 | 2,5461 | 1 | -2,14 | -2,14 | 0,0000 |
| E04 | 266 | 192,48 | 2,8001 | 0 | 0,00 | 0,00 | — |
| E05 | 0 | 0,00 | — | 0 | 0,00 | 0,00 | — |
| E06 | 0 | 0,00 | — | 0 | 0,00 | 0,00 | — |
| E07 | 37 | 111,87 | 1,6719 | 0 | 0,00 | 0,00 | — |
| SWEEP | 177 | 577,24 | 1,8156 | 25 | 32,56 | 49,01 | 1,6069 |
| Tín hiệu trùng | 665 | 208,48 | 1,5358 | 2 | -13,90 | 0,58 | 1,3432 |

Mỗi vị thế chỉ tính một lần. Dấu gạch ngang nghĩa là không có lỗ gộp để tính PF. Nhóm tín hiệu trùng có thể gồm nhiều setup. Khi tính mỗi tín hiệu cả phần trùng, các nhóm kỳ chính có PF dưới 1,50 gồm PB23 (1,4461).

## Kiểm tra độ nhạy

Kỳ chính có 12/12 tháng có lệnh đạt net dương. Khi lần lượt bỏ từng tháng, PF thấp nhất còn 1,7260. Tháng 12 chỉ gồm bảy ngày đầu.

Trong tuần 08–15/12, bỏ ngày mở lệnh tốt nhất còn 30,37 USD. Khi lần lượt bỏ từng ngày, PF thấp nhất còn 1,3027. Nếu bỏ các lệnh có SWEEP khỏi sổ thì net còn 8,38 USD. Đây là phép tách sổ, không mô phỏng lại các lệnh phát sinh tiếp theo.

## Phạm vi xác nhận

Đã đối chiếu 78.836 vị thế tính cả chạy lại. Toàn bộ 5.625 vị thế Trace khớp dữ liệu RC3. Biên dịch sạch, 250/250 kiểm thử đạt. US500m M1, trễ 200 ms, tối đa 10 vị thế độc lập. [Bằng chứng biên dịch](./Validation.txt) · [Độ nhạy](./Stability.csv) · [Kết quả từng tháng và ngày](./Blocks.csv).

Chưa có forward demo cho RC4. Cần cố định cấu hình trước khi đo trên dữ liệu mới. Theo kế hoạch từ RC3, đánh giá khi có ít nhất 20 phiên và 200 vị thế đã đóng, xem riêng PF, net và drawdown từng nhóm.
