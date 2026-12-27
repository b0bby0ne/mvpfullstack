# Biên bản khởi chạy Demo RC1

- EX5 và kiểm thử tín hiệu biên dịch 0 lỗi, 0 cảnh báo. 182 ca ban đầu và 17 ca bổ sung đạt. Các ca mới kiểm tra điều kiện phần mềm bằng dữ liệu giả lập.
- Hai bản chạy độc lập trên năm kỳ Tester. 6.512 vị thế có cùng dữ liệu Journal được so sánh, gồm mã vị thế, thời điểm mở, chiều và net. Số lần trailing tổng hợp theo từng kỳ khớp. Xem Demo_RC1_Positions.csv và Demo_RC1_Replay.csv.
- Kỳ ngoài mẫu gần nhất 08–15/12/2026 có 122 lệnh, PF 0,6442 và net −71,11 USD. Nửa đầu 2024 có 7 lệnh, PF 0,3784 và net −9,33 USD. Không suy rộng kết quả kỳ tinh chỉnh sang demo.
- MT5 báo Demo Account, Hedge. Đối chiếu lại 245 tham số chỉ định khi lưu Inputs từ MT5. Tám tham số khác giữ mặc định. EX5 trên terminal có SHA-256 khớp bản phát hành. Terminal đạt giới hạn 99 biểu đồ nên dùng một biểu đồ Tester US500m M1 có sẵn, đã kiểm tra không có EA gắn trên đó.
- Nhật ký đầu phiên xác nhận mode=DEMO, 10 setup, own=0, protected=1, history=1, entries=1. Ping ghi nhận lúc đó 46,141 ms. Chưa có giao dịch tại lần ghi nhận này. Không gửi lệnh thử cưỡng bức.
- Chưa xác nhận trên broker các tình huống khớp một phần, từ chối, trượt giá, khởi động lại khi có vị thế, giao dịch đồng thời với EA khác và giới hạn vị thế thứ 11. Đỉnh quan sát trong Tester là 6. Chưa đủ mẫu để nghiệm thu hiệu quả demo. Không có quyền giao dịch thật trong mã RC1.
