# SP500ema 1.081 Demo RC1

Ứng viên kiểm thử cho US500m M1 trên Exness-MT5Trial7, tài khoản Demo Hedge USD. Khóa giao dịch trên tài khoản thật. EA trên terminal đích đã được khởi chạy. Không gắn thêm một bản nữa.

## Trạng thái và kiểm tra

- Mở thẻ Experts trên MT5. Kiểm tra đúng tên SP500ema-1.081, mode=DEMO. Heartbeat dự kiến mỗi 5 phút. `entries=1` cho biết điều kiện vận hành cho phép đánh giá lệnh mới. Tín hiệu, spread, khối lượng, ký quỹ và hạn mức trong ngày vẫn có thể chặn lệnh.
- `own` đếm vị thế đang mở của EA. `protected=1` là kiểm tra danh mục và SL/TP, cũng đúng khi không có vị thế. `history=1` xác nhận đã đọc sổ. `ping_us` là ping MT5 ghi nhận, tính bằng micro giây. Độ trễ 200 ms chỉ dùng trong Tester.
- Sổ demo ở `MQL5/Files/SP500ema-1081-deals.csv`. Chạy `./Get-DemoForward.ps1 -Ledger "<đường dẫn sổ>"` bằng PowerShell để tổng hợp. Báo cáo chỉ tính vị thế đóng hết, trừ chi phí được ghi trong các deal cùng magic. Đối chiếu với History nếu có thao tác thủ công, thay đổi magic hoặc phí hạch toán riêng. PF để trống khi chưa có lỗ gộp. Dòng ALL đếm mỗi vị thế một lần. Các dòng setup có thể trùng. DaysWithCloses chỉ đếm ngày có lệnh đóng.
- Magic 5023200. Tối đa 10 vị thế độc lập, trailing theo ticket. Dùng mức ngân sách rủi ro gốc 0,25% equity và ngưỡng ngừng vào mới theo kết quả đã ghi nhận trong ngày 1% như preset. Hệ số khối lượng và trượt giá ảnh hưởng kết quả. Không coi các ngưỡng này là bảo đảm giới hạn lỗ.
- RC1 tự khóa lệnh mới khi equity toàn tài khoản giảm ít nhất 3% từ đỉnh được ghi bởi EA khi kiểm tra định kỳ. Biến động từ EA khác và thay đổi số dư cũng có ảnh hưởng. Xem ROLLBACK.md khi cần dừng.

## Cài lại nếu cần

1. Kiểm tra SHA256SUMS.txt. Dùng đúng EX5 trong MQL5/Experts/SP500ema. Chỉ cài lại khi đã kiểm tra phiên bản đang chạy và trạng thái vị thế.
2. Chọn biểu đồ US500m M1 không có EA, nạp presets/US500m-M1-Demo.set. Bản chia sẻ mặc định quan sát và không chứa số tài khoản. Để tái lập phiên demo, điền đúng InpDemoLogin và đặt InpEnableDemo=true trên tài khoản demo được chỉ định. Giữ InpTradeInTester=false. Kiểm tra server và quyền Algo Trading của EA.
3. Xác nhận mode=DEMO và đối chiếu danh mục. Không thay đổi tài khoản trong khi còn lệnh. Giữ terminal và kết nối mạng hoạt động để EA quản lý trailing.
4. Muốn tái kiểm thử lịch sử, dùng presets/US500m-M1-Tester.set trên Strategy Tester, tick thật, 200 ms, vốn mô phỏng 10.000 USD và đòn bẩy 1:100. Ngày cuối trong CSV là mốc loại trừ.

## Nghiệm thu

Đo ít nhất 20 phiên và 200 vị thế đã đóng. Xét PF toàn EA từ 1,50, net dương sau phí, drawdown trong hạn mức và từng setup theo kế hoạch. Theo dõi riêng E01, E02, E04 và PB23. Cần tiếp tục kiểm tra thực tế khôi phục, rớt mạng, lỗi khớp, lệnh đồng thời và hoạt động cùng EA khác. Đổi chiến lược hoặc preset thì tách kỳ đánh giá mới. Bản RC chưa được nghiệm thu Official Live.
