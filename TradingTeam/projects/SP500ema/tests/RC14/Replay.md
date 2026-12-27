# Đối chiếu RC13 Blend giữa hai phiên MT5

Cùng bản 1.094 và cùng tham số giao dịch. Trace bật nhật ký đường đi của giá. Control là 1.095 tắt quy tắc mới. Hai bản này phải khớp từng lệnh trong sáu kỳ chạy cùng phiên ngày 24/12. Bản lưu từ 19/12 có lịch khớp khác.

Từ đầu năm đến hết 17/12/2026, số lệnh mở vào thứ Sáu thay đổi từ 443 xuống 0. Tester ghi 601 yêu cầu market bị từ chối vào thứ Sáu do Market closed. Một tín hiệu có thể phát sinh nhiều yêu cầu. Việc sửa dừng lỗ cũng có thể bị từ chối. Chưa xác minh nguyên nhân thay đổi lịch.

| Ngày máy chủ | Lệnh lưu | Lệnh chạy lại | Trùng | Net lưu | Net chạy lại | Yêu cầu bị từ chối |
|---|---:|---:|---:|---:|---:|---:|
| CN | 20 | 20 | 20 | 15.26 | 14.95 | 28 |
| T2 | 511 | 511 | 502 | 479.13 | 467.61 | 8 |
| T3 | 448 | 443 | 438 | 481.36 | 468.54 | 11 |
| T4 | 445 | 442 | 441 | 380.51 | 373.38 | 9 |
| T5 | 543 | 469 | 463 | 368.95 | 400.73 | 90 |
| T6 | 443 | 0 | 0 | 466.90 | 0.00 | 601 |
| T7 | 0 | 0 | 0 | 0.00 | 0.00 | 0 |

Khớp theo phút mở, chiều và tổ hợp. Đối chiếu [theo ngày trong tuần](Weekday.csv), [theo lệnh](ReplayDifferences.csv) và [yêu cầu bị từ chối](ClosedSession.csv). Các kỳ tháng 12 trùng một phần kỳ năm.

## Kiểm tra độ nhạy của Late

Ước tính tĩnh từ giá khớp và EMA23 của nhật ký Trace. Lần chạy thực dùng bid lúc phát tín hiệu. Với bản lưu 19/12, ghép lệnh Blend với bối cảnh của RC12 Soft theo phút, chiều và tổ hợp. Chỉ tính các dòng ghép được. Cột net cho biết tổng lãi lỗ của các lệnh có khả năng bị loại. Giá trị âm có lợi cho giả thuyết lọc. Phép tính này bỏ qua các lệnh thay thế, thời gian chờ và thay đổi khối lượng.

| Năm | Nguồn | ATR | Khớp / E01 SELL | Lệnh lọc | Net nhóm lọc | Riêng T6 |
|---|---|---:|---:|---:|---:|---:|
| 2025 | current | 0.65 | 131 / 131 | 10 | 4.55 | 0.00 |
| 2025 | current | 0.75 | 131 / 131 | 6 | 3.46 | 0.00 |
| 2025 | current | 0.85 | 131 / 131 | 3 | 2.13 | 0.00 |
| 2025 | archive | 0.65 | 151 / 151 | 11 | 4.95 | 0.37 |
| 2025 | archive | 0.75 | 151 / 151 | 7 | 3.86 | 0.37 |
| 2025 | archive | 0.85 | 151 / 151 | 4 | 2.53 | 0.37 |
| 2026 | current | 0.65 | 221 / 221 | 28 | -10.56 | 0.00 |
| 2026 | current | 0.75 | 221 / 221 | 19 | -10.33 | 0.00 |
| 2026 | current | 0.85 | 221 / 221 | 17 | -9.71 | 0.00 |
| 2026 | archive | 0.65 | 301 / 304 | 37 | -13.46 | 5.41 |
| 2026 | archive | 0.75 | 301 / 304 | 28 | -3.51 | 5.41 |
| 2026 | archive | 0.85 | 301 / 304 | 22 | -5.52 | 2.79 |

Cần chạy lại khi lịch giao dịch trở về bình thường. Không dùng chênh lệch giữa hai phiên để đánh giá cải thiện của RC14.
