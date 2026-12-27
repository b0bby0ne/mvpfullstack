# Kỳ kiểm chứng RC13

**Chưa có kết quả cho kỳ 19/12/2026 đến hết 15/01/2027 theo máy chủ.** Cận trên loại trừ là ngày 16/01/2027. Các tệp trong [kế hoạch và mã SHA-256](Forward/Plan.csv) chỉ dành cho Strategy Tester. Không đặt lịch và không bật giao dịch tài khoản.

[Kiểm tra ngày 18/12](Day/Review.md) được lưu riêng sau khi chốt thông số. Giữ kết quả này ngoài kỳ phát triển và kỳ kiểm chứng dài hơn.

1. Xác minh SHA-256 của EA, preset và cấu hình. Kiểm tra lịch sử tick và ngày nghỉ. Khởi động độc lập từng lượt với US500m M1, 10.000 USD, 200 ms, tối đa 10 vị thế.
2. So sánh ứng viên trong [Selection.json](Selection.json) với RC12 Soft. Dùng Core và Blend để đo riêng thay đổi từ bộ lọc SWEEP SELL. RC12 Full là đối chứng phụ. Không đổi ngưỡng sau khi bắt đầu.
3. Báo cáo net, PF, DD equity, số lệnh, lệnh mỗi ngày hợp lệ, tổng lỗ từ các vị thế mất ít nhất 10 USD. Đối chiếu E04 BUY thuần, E03 thuần, PB23 SELL và SWEEP SELL theo phút mở, chiều và đúng tổ hợp. Khi ít mẫu, báo số lần kích hoạt và kết quả từng lệnh.
4. Tính chênh lệch net sau khi bỏ ngày đóng góp lớn nhất và khi tăng chi phí giả định 0,05 USD mỗi vị thế. Phân tích riêng phần chênh lệch thuộc SWEEP SELL. Đây là điểm yếu cần theo dõi vì kết quả phát triển tập trung vào các tháng cuối năm.
5. Lưu toàn bộ kết quả đầu tiên trước khi điều chỉnh. Không tự động đưa ứng viên vào giao dịch demo hoặc thật.
