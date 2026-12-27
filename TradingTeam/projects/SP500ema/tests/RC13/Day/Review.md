# Kiểm chứng riêng ngày 18/12/2026

Đã lưu [lựa chọn](Locked.json) trước hai lượt Strategy Tester. Ngày này nằm sau kỳ phát triển kết thúc 17/12 và trước kỳ forward dự kiến 19/12. Khởi động lại trên US500m M1 với 10.000 USD, độ trễ 200 ms và cùng preset. MT5 báo một ngày hợp lệ cho mỗi lượt ở chế độ tick thực.

| Cấu hình | Lệnh | Thắng | Thua | Net USD | PF | DD % | Đỉnh vị thế |
| --- | --- | --- | --- | --- | --- | --- | --- |
| RC13 Blend | 10 | 8 | 2 | -3.05 | 0.5950 | 0.0803 | 3 |
| RC12 Soft | 10 | 8 | 2 | -3.05 | 0.5950 | 0.0803 | 3 |

Hai sổ lệnh khớp theo thời gian mở, chiều, tổ hợp và net. Ngày này chưa phân biệt được hai cấu hình. Một ngày chưa đủ để kết luận về độ ổn định. Không tính chung với kỳ phát triển. Dấu — biểu thị không có lỗ để tính PF.

## Vị thế của ứng viên

| Giờ máy chủ | Setup | Chiều | Net USD |
| --- | --- | --- | --- |
| 01:02:00 | E02 | SELL | 0.91 |
| 02:09:00 | PB23 | SELL | 1.31 |
| 02:34:00 | PB23 | SELL | 1.03 |
| 02:35:00 | PB23 | SELL | 0.23 |
| 10:00:00 | PB23 | BUY | 0.64 |
| 10:01:00 | PB23 | BUY | 0.16 |
| 10:43:00 | PB23 | BUY | 0.14 |
| 10:48:00 | PB23 | BUY | 0.06 |
| 13:36:00 | E01 | SELL | -3.45 |
| 13:49:00 | E01 | SELL | -4.08 |

[Chi tiết vị thế](Positions.csv) · [Nguồn dữ liệu](Sources.csv) · [Kết quả chính](../Results.md)
