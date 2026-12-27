# Kiểm tra sau khi khóa cấu hình Late

Ngày 18/12 đã được xem trước khi thiết kế quy tắc. Kỳ 19–23/12 được giữ riêng đến sau khi [khóa lựa chọn](Locked.json). Đây là kiểm tra trên lịch sử bằng Strategy Tester, 200 ms. Mỗi kỳ khởi động độc lập. Thời gian theo máy chủ.

| Kỳ | Bản | Lệnh | Thắng | Net USD | PF | DD % |
|---|---|---:|---:|---:|---:|---:|
| 18/12 | RC13 Blend | 0 | 0 | 0.00 | — | 0.0000 |
| 18/12 | Late | 0 | 0 | 0.00 | — | 0.0000 |
| 19–23/12 | RC13 Blend | 29 | 22 | -58.12 | 0.2432 | 0.6325 |
| 19–23/12 | Late | 29 | 22 | -58.12 | 0.2432 | 0.6325 |

Ngày 18/12 không khớp lệnh ở cả hai bản. Không thể kết luận hai lệnh E01 SELL thua trước đây đã được xử lý.

Chênh lệch net 19–23/12 là 0.00 USD. Hai sổ lệnh trùng nhau. Kỳ này chưa phân biệt được hai cấu hình. Dấu — chỉ PF chưa xác định do không có lỗ hoặc không có lệnh.

[Kết quả](Runs.csv) · [Nguồn](Sources.csv) · [Vị thế](Positions.csv) · [Kỳ tiếp theo](../Forward.md)

## Từng tín hiệu trong kỳ giữ riêng

| Setup | Lệnh | Thắng | Thua | Lãi gộp | Lỗ gộp | Net USD | PF |
|---|---:|---:|---:|---:|---:|---:|---:|
| PB23 BUY | 6 | 6 | 0 | 2.60 | 0.00 | 2.60 | — |
| PB23 SELL | 13 | 9 | 4 | 12.77 | 34.50 | -21.73 | 0.3701 |
| E01 SELL | 4 | 4 | 0 | 0.98 | 0.00 | 0.98 | — |
| E02 SELL | 4 | 2 | 2 | 0.52 | 22.33 | -21.81 | 0.0233 |
| SWEEP SELL | 2 | 1 | 1 | 1.81 | 19.97 | -18.16 | 0.0906 |

Tổng lãi 18.68 USD, tổng lỗ 76.80 USD. Lãi trung bình 0.85 USD mỗi lệnh thắng, lỗ trung bình 10.97 USD mỗi lệnh thua.

## Các lệnh thua trùng nhau ở hai bản

| Mở theo giờ máy chủ | Setup | Net USD | Mức đi thuận tối đa / ATR | Số vị thế khi mở |
|---|---|---:|---:|---:|
| 2026-12-21 02:00:00 | PB23 SELL | -13.14 | 0.000 | 1 |
| 2026-12-21 14:03:00 | E02 SELL | -14.88 | 0.057 | 1 |
| 2026-12-21 19:41:00 | E02 SELL | -7.45 | 0.463 | 1 |
| 2026-12-22 15:13:00 | SWEEP SELL | -19.97 | 0.729 | 1 |
| 2026-12-23 02:39:00 | PB23 SELL | -12.74 | 0.439 | 1 |
| 2026-12-23 02:41:00 | PB23 SELL | -5.66 | 0.238 | 2 |
| 2026-12-23 03:33:00 | PB23 SELL | -2.96 | 0.563 | 3 |

Mức đi thuận tính từ dữ liệu Trace. Cả 7 trong 7 lệnh thua đi thuận dưới 1 ATR trước khi đóng. [Đường đi của từng vị thế](Paths.csv).
