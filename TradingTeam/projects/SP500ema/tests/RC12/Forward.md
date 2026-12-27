# Kiểm chứng RC12

**Đã chuẩn bị cấu hình. Chưa có kết quả forward và chưa đặt lịch chạy.** Kỳ kiểm chứng dự kiến từ 19/12/2026 đến hết 15/01/2027 theo máy chủ. Cận trên loại trừ 16/01/2027. Chỉ dùng Strategy Tester.

[Danh sách cấu hình và SHA-256](Forward/Plan.csv) bao gồm hai đối chứng RC11 Entry và EntrySoft cùng các cấu hình RC12. Giữ nguyên tệp đã lưu và so khớp mã băm trước khi chạy.

1. Kiểm tra đủ tick, số ngày hợp lệ và các ngày nghỉ. Khởi động riêng mỗi lượt trên US500m M1 với vốn 10.000 USD, 200 ms, tối đa 10 vị thế độc lập.
2. So sánh ứng viên trong [Selection.json](Selection.json) với Entry. Báo cáo net, PF, drawdown equity, số lệnh, lệnh/ngày, tổng lỗ của nhóm mất từ 10 USD và số lần thoát sớm. Ghi rõ số lệnh thắng, thua và hòa khi mẫu nhỏ.
3. Đối chiếu Full với Filter để đo riêng ảnh hưởng của thoát sớm ở ngưỡng chuẩn. Kiểm tra từng E04 BUY thuần và PB23+E04 SELL qua phút mở, chiều và đúng tổ hợp. Phân biệt lệnh mới, lệnh bị bỏ và lệnh giữ lại. Nếu không gặp tình huống kích hoạt, ghi nhận thiếu bằng chứng.
4. Tính lại chênh lệch sau khi bỏ ngày tăng mạnh nhất. Kiểm tra thêm chi phí giả định 0,01 USD và 0,05 USD cho mỗi vị thế đóng. Không cộng mẫu ngoài kỳ vào backtest phát triển.
5. Lưu lần chạy đầu đầy đủ trước khi chỉnh quy tắc. Tránh kết luận từ ít giao dịch hoặc riêng kỳ nghỉ lễ. Không dùng gói Tester để giao dịch demo hoặc thật.
