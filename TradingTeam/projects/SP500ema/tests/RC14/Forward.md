# Kế hoạch kiểm chứng RC14

[Danh sách cấu hình đã khóa](Forward/Plan.csv) · [Tiêu chí](README.md) · [Ngày đã kiểm tra](Day/Review.md)

- Cấu hình cho giai đoạn 25/12/2026 đến hết 15/01/2027 theo giờ máy chủ. Chưa có kết quả hoặc lịch chạy tự động. Chỉ dùng trong Tester khi có đủ dữ liệu.
- Trước khi kết luận, chạy lại RC13 Blend, Control và cấu hình đã chọn trên kỳ đến hết 17/12 khi có phiên thứ Sáu bình thường. Kiểm tra số lệnh theo thứ, lỗi Market closed, số lệnh bị bỏ và thay đổi khối lượng. So sánh với [sổ đối chiếu](Weekday.csv). Nếu Control khác Trace, dừng xếp hạng và đối soát.
- Giữ 200 ms, US500m M1, 10 vị thế và preset đã khóa. Dùng cùng lịch và cùng dữ liệu cho mọi cấu hình. Đếm riêng E01 SELL, E04 BUY, SWEEP SELL và tổ hợp. Không gộp các kỳ trùng ngày.
- Theo dõi net, PF, số lệnh, DD, lệnh lỗ từ 10 USD, độ nhạy với 0,05 USD/lệnh, chênh lệch sau khi bỏ ba ngày đóng góp lớn nhất. Nếu mẫu quá ít hoặc sổ lệnh trùng, kéo dài thời gian quan sát trước khi thay đổi bản demo.

## Giả thuyết cho vòng sau

Kỳ 19–23/12 có bảy lệnh thua ở PB23 SELL, E02 SELL và SWEEP SELL. Không lệnh thua nào đi thuận được 1 ATR. Ba PB23 SELL mở ngày 23/12 khi đã có tín hiệu cùng chiều gần nhau, lỗ gộp 21,36 USD. Kiểm tra riêng giới hạn rủi ro khi chồng lệnh cùng setup và thoát sớm khi giá đi ngược mà chưa có nhịp thuận. Giữ quản lý độc lập theo từng vé. Đo cả lợi nhuận bị bỏ lỡ trên các lệnh phục hồi. Dùng kỳ 19–23/12 làm dữ liệu chẩn đoán cho vòng sau, dành kỳ mới để kiểm chứng.
