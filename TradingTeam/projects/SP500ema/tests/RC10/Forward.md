# Kiểm chứng RC10 trên kỳ mới

**Trạng thái dự kiến.** Chưa có kết quả forward hoặc lịch tự chạy. Giữ nguyên kế hoạch so sánh cùng kỳ với RC9, từ ngày 19/12/2026 đến hết 15/01/2027 theo giờ máy chủ. Cận trên loại trừ là 16/01/2027.

[Danh sách và mã SHA-256](Forward/Plan.csv) ghi từng EA, preset và tệp cấu hình. Hai đối chứng Stack và Pair được sao chép nguyên trạng từ gói RC9. Gate và Pause kiểm tra riêng hiệu quả bộ lọc E04 SELL và 30 phút chờ sau một lệnh E07 BUY đóng hết với net âm.

1. Kiểm tra đủ lịch sử tick và lịch nghỉ lễ trước khi diễn giải. Mỗi cấu hình khởi động riêng với US500m M1, 200 ms, 10.000 USD và tối đa 10 vị thế. Giữ nguyên preset.
2. Đối chiếu net, PF, drawdown equity, lệnh/ngày, số lệnh đóng và tổng tiền mất do lệnh lỗ từ 10 USD. So sánh Stack với Gate, sau đó Gate với Pause. Lưu số lần chặn tín hiệu E07 và thời gian từ lần đóng lỗ gần nhất.
3. Nếu không có tín hiệu bị chặn, kết quả không cung cấp bằng chứng mới cho quy tắc chờ. Khi số lần phát sinh thấp, báo riêng từng lần và tránh kết luận từ PF của mẫu nhỏ. Không cộng số liệu này vào kết quả chọn cấu hình.
4. Lưu lần kiểm chứng đầu tiên trước khi sử dụng dữ liệu mới để thay đổi quy tắc. Đây là kiểm tra ngoài mẫu theo thời gian trên Tester. Không tự động giao dịch demo hoặc thật.
