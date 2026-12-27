# Kiểm chứng RC11 trên dữ liệu mới

**Chưa chạy forward.** Đã chuẩn bị tệp cấu hình cho kỳ 19/12/2026 đến hết 15/01/2027 theo giờ máy chủ, cận trên loại trừ 16/01/2027. Không có lịch tự chạy. Chỉ dùng Strategy Tester.

[Danh sách và SHA-256](Forward/Plan.csv) ghi phiên bản, cấu hình, preset và EA. Giữ nguyên hai đối chứng Pause và Gate của RC10. So sánh Entry với Pause trước, sau đó kiểm tra độ nhạy bằng EntrySoft và EntryWide. Nếu cấu hình dẫn đầu khác ba biến thể này, bổ sung vào cùng kỳ và ghi rõ vai trò thăm dò.

1. Trước khi chạy, kiểm tra mã SHA-256 của mỗi tệp, lịch sử tick và các ngày nghỉ. Dùng US500m M1, 200 ms, vốn 10.000 USD và tối đa 10 vị thế độc lập. Mỗi lần thử bắt đầu với tài khoản Tester trống.
2. Báo cáo net, PF, DD equity, số lệnh, số ngày hợp lệ, lệnh/ngày và tổng lỗ ở nhóm mất từ 10 USD. So sánh riêng E01 BUY thuần và PB23+E04 BUY. Tách thay đổi do lệnh bị bỏ, lệnh mới và các lệnh vẫn xuất hiện cùng phút, cùng chiều và cùng tín hiệu.
3. Nếu các bộ lọc ít tác động, ghi rõ số mẫu và chênh lệch từng lệnh. Kiểm tra xem mức tăng net còn dương khi bỏ ngày đóng góp lớn nhất hay không. Không dùng PF của một kỳ nghỉ ngắn để kết luận cho cả năm.
4. Lưu kết quả đầu tiên trước khi chỉnh tham số. Giữ kỳ này tách khỏi số liệu phát triển. Chưa có quyết định chuyển cấu hình sang demo hoặc tài khoản thật.
