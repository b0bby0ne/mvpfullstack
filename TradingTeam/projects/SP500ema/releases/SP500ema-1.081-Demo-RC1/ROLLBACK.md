# Tạm dừng và khôi phục

1. Trong MT5 nhấn F3, tìm biến `SP500ema.1081.<login>.pause` của đúng tài khoản demo. Đặt bằng 1 để chặn mở mới riêng SP500ema. Không xóa biến. Nếu chưa có biến, kiểm tra lại tên EA, tài khoản và nhật ký khởi động.
2. Xác nhận heartbeat có entries=0. Kiểm tra lệnh chờ, từng ticket, SL và TP của SP500ema (US500m, magic 5023200, chú thích SP500ema 1.081). Giữ EA hoạt động để quản lý lệnh. Tránh tắt Algo Trading toàn terminal.
3. Nếu mất kết nối, kiểm tra trạng thái giao dịch ở máy chủ khi kết nối lại. Đối chiếu lịch sử và sổ CSV trước khi cho vào mới. Lưu nhật ký nếu có sai lệch. Không thay EX5 hoặc tháo EA khi chưa giải quyết các vị thế hoặc bàn giao quản lý.
4. Sau khi hết vị thế và lệnh chờ, có thể tháo riêng EA khỏi biểu đồ. v1.080 chỉ dùng trong Tester, không thể quản lý lệnh demo. Không xóa dữ liệu trạng thái khi vẫn còn vị thế.
5. Chỉ mở lại sau khi xác định nguyên nhân tạm dừng, kiểm tra rủi ro và xác nhận không có xung đột. Đặt biến pause về 0 và kiểm tra InpPauseEntries=false. Nếu equity vẫn giảm từ 3% so với đỉnh hoặc có lệnh thiếu bảo vệ, EA sẽ tiếp tục chặn lệnh mới.
