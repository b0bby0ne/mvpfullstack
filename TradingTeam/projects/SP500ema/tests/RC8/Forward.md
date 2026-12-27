# Kế hoạch kiểm chứng trên dữ liệu mới

**Trạng thái dự kiến.** Chưa có kết quả forward và chưa lên lịch tự chạy. Các tệp INI chỉ chứa cấu hình cho Strategy Tester. Không cài EA lên biểu đồ demo hoặc tài khoản thật.

## Kỳ kiểm tra

Chọn trước bốn tuần từ 19/12/2026 đến hết 15/01/2027 theo giờ máy chủ, cận trên loại trừ là 16/01. Bỏ ngày 18/12 đang diễn ra khi chốt cấu hình. Thời gian này bao gồm các tuần nghỉ lễ. Cần báo cả số ngày thị trường có dữ liệu, số lệnh SWEEP SELL và số ngày không có lệnh để nhận diện mẫu nhỏ.

[Danh sách và SHA-256](Forward/Plan.csv) ghi đối chứng Trace (RC7 Trio), cấu hình đạt PF cao nhất qua bộ tiêu chí và cấu hình có net cao nhất kỳ liên tục. Các tệp INI giữ nguyên cấu hình lượt liên tục, chỉ đổi hai ngày. Đây là cách kiểm tra ngoài mẫu theo thời gian bằng Tester, tách biệt với giao dịch demo.

## Khi có đủ dữ liệu

1. Đối chiếu SHA-256, kiểm tra lịch sử tick US500m, độ trễ 200 ms, M1 và 10 vị thế tối đa. Khởi động riêng từng lượt với 10.000 USD, giữ nguyên preset trong cả kỳ.
2. Đối chiếu số vị thế đóng, net, PF, drawdown equity, lệnh/ngày và tổng lỗ của lệnh mất từ 10 USD. Tách riêng SWEEP SELL, PB23, E03 thuần, lệnh nhiều tín hiệu và phần còn lại. Không cộng kỳ này vào kết quả chọn cấu hình.
3. Đánh giá mốc PF 1,50 và mục tiêu nghiên cứu 2,00. So sánh net và drawdown với RC7, kiểm tra mức cải thiện sau khi loại ngày đóng góp tốt nhất. Báo riêng trường hợp thiếu mẫu, không gán PF khi chưa có lệnh lỗ.
4. Giữ nguyên kết quả đầu tiên trước mọi sửa đổi. Nếu sử dụng kỳ này để chỉnh quy tắc, cần một kỳ mới để kiểm chứng phiên bản sau.
