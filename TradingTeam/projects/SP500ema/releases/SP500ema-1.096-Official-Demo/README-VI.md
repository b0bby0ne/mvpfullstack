# SP500ema Official Demo 1.096

Phiên bản chính thức dành riêng cho tài khoản demo. EA sử dụng RC14 Late trên US500m M1. EA từ chối giao dịch trên tài khoản tiền thật. Không gắn thêm bản thứ hai. Bản này dùng magic 5023200 cùng dòng EA cũ. Không chạy RC1 đồng thời trên cùng tài khoản.

## Trạng thái khởi chạy 24/12/2026

MT5 đã nạp EA vào profile SP500ema-Official-1.096 trên Exness-MT5Trial7, Demo Hedge USD. Tại 20:48:01 giờ Việt Nam, Experts ghi mode=DEMO, entries=1, history=1, protected=1, own=0. Chưa có lệnh tại thời điểm đó. Xem [nhật ký khởi chạy](Startup.txt) và [kiểm tra phát hành](Validation.txt). Đây là ảnh chụp trạng thái ban đầu. Theo dõi trạng thái hiện tại qua Experts và History.

## Điều kiện hoạt động

- Giữ EMA23 và EMA200 khung M1, bộ lọc Late của E01 SELL và trailing riêng từng ticket. Tối đa 10 vị thế độc lập. Ngân sách rủi ro cơ sở 0,25% equity. Ngừng vào mới theo ngưỡng lỗ ghi nhận trong ngày 1%. EA áp dụng các hệ số rủi ro theo preset. Các ngưỡng không bảo đảm mức lỗ tối đa.
- Tạm dừng lệnh mới khi equity toàn tài khoản giảm 3% từ đỉnh EA ghi nhận. Theo dõi cả tác động của EA khác và thay đổi số dư. Kiểm tra trạng thái mỗi 5 phút qua heartbeat. Trường entries=1 cho phép xét tín hiệu. Vẫn áp dụng lọc spread, rủi ro, giờ giao dịch và khối lượng.
- Lệnh khớp theo tốc độ kết nối demo. Độ trễ giả lập 200 ms dùng trong Tester. [Chạy lại](Replay.txt) cho thấy 29 vị thế khớp RC14 Late ở kỳ 19–23/12/2026, net −58,12 USD và PF 0,2432. Phân biệt với hiệu suất demo từ 24/12.
- Sổ lệnh nằm ở MQL5/Files/SP500ema-1096-deals.csv. Dùng Get-DemoForward.ps1 trên máy này để xem các vị thế đã đóng hết. Dòng ALL tính mỗi vị thế một lần. Đối chiếu với History nếu có phí ngoài giao dịch hoặc đóng thủ công.

## Tạm dừng và khởi động lại

1. Để chặn lệnh mới, nhấn F3 trong đúng terminal demo, đặt biến `SP500ema.1096.<login>.pause` thành 1. Xác nhận entries=0. Giữ EA hoạt động để quản lý vị thế hiện có. Kiểm tra SL và TP từng ticket trước khi tháo EA. Không xóa biến trạng thái.
2. Trước khi cho vào mới, xác minh tài khoản, kết nối, trạng thái các vị thế và nguyên nhân tạm dừng. Chỉ đặt pause về 0 sau khi đã xử lý nguyên nhân. Nếu equity vẫn dưới ngưỡng bảo vệ, EA tiếp tục chặn lệnh mới.
3. Khi đóng MT5, EA dừng quản lý trailing. Sau khi terminal đã đóng, chạy Start-Demo.ps1 với tham số -DemoLogin và số tài khoản demo đã triển khai. Cần giữ nguyên tệp EX5 đã cài và bản Demo.set cạnh script. Việc mở MT5 thông thường có thể dùng profile cũ. Xem [hướng dẫn khởi động MT5](https://www.metatrader5.com/en/terminal/help/start_advanced/start).
4. Kiểm tra nhật ký mới có đúng phiên bản, DEMO_HEDGE, rules=8, history=1 và protected=1. Khi có vị thế sau khi khởi động lại, đối chiếu từng ticket với sổ máy chủ. Không kỳ vọng dữ liệu nội bộ về đường đi giá được phục hồi toàn bộ.
5. Demo.set trong gói tắt giao dịch mặc định. Start-Demo.ps1 tạo preset riêng gắn với tài khoản đã chọn trên máy đã triển khai và chỉ mở đúng terminal D:\Demo SMMA. Gói EX5 nằm trong MQL5/Experts/SP500ema. Không có cấu hình tự khởi động cùng Windows.
