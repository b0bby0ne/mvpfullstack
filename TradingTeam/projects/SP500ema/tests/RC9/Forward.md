# Kỳ kiểm chứng RC9

**Đã chuẩn bị tệp cấu hình, chưa có kết quả forward.** Kỳ dự kiến từ 19/12/2026 đến hết 15/01/2027 theo giờ máy chủ. Dùng cận trên loại trừ 16/01/2027. Thời gian trùng kế hoạch RC8 để giữ nguyên hai đối chứng và có thể so sánh cùng lịch. Không tự động chạy hoặc triển khai lên biểu đồ.

[Danh sách và SHA-256](Forward/Plan.csv) gồm RC8 Duo và Broad đã chốt ở vòng trước cùng RC9 Pair và Stack. Trace dùng ghi nhật ký chi tiết trong vòng nghiên cứu. Khi chạy trên mẫu mới dùng nguyên bản Duo đã chốt từ RC8.

## Cách đánh giá sau khi có đủ dữ liệu

1. Xác minh SHA-256 và lịch sử tick. Dùng cùng US500m M1, 200 ms, vốn mô phỏng 10.000 USD, tối đa 10 vị thế độc lập, lượt chạy riêng cho từng cấu hình. Giữ nguyên quy tắc suốt kỳ kiểm chứng.
2. Ghi net, PF, drawdown equity, số vị thế đóng, lệnh/ngày, các khoản lỗ từ 10 USD và ngày không phát sinh giao dịch. Kiểm tra lịch nghỉ lễ và mức độ đầy đủ của dữ liệu trước khi diễn giải.
3. Đối chiếu Pair và Stack với Duo và Broad. Tách riêng PB23 SELL, E07 BUY, SELL trùng E01 và E04, E04 SELL thuần, E03 thuần và các lệnh khác. Xem phần thay đổi của bộ lọc thứ ba bằng chênh lệch giữa Stack và Pair.
4. Báo cả mức PF 1,50 và mục tiêu nghiên cứu 2,20. Kiểm tra chênh lệch net khi bỏ ngày cải thiện nhất. Tránh suy rộng PF của nhóm có quá ít lệnh hoặc không có lệnh lỗ. Không dùng mục tiêu net dài hạn 1.900 USD làm chuẩn cho kỳ bốn tuần.
5. Lưu kết quả trước mọi chỉnh sửa. Nếu dùng dữ liệu này để phát triển quy tắc mới, dành kỳ mới cho bước kiểm chứng tiếp theo.
