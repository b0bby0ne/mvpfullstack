# SP500ema 1.082 · Thử nghiệm trong Strategy Tester

Giữ bản 1.081 ở biểu đồ demo. Bản 1.082 trong thư mục này từ chối khởi tạo ngoài Strategy Tester và từ chối InpEnableDemo. Không dùng bản nghiên cứu để thay thế EA quản lý lệnh. Nguồn dùng chung nằm trong src, gồm SP500emaRC2.mqh. Hai tệp chính thay thế khi biên dịch là SP500ema.mq5 và SP500emaExecution.mqh trong thư mục này.

## Ma trận thử nghiệm

| Tên | InpRC2Rules | Thay đổi so với đối chứng |
|---|---:|---|
| Trace | 0 | Bật InpTesterIndependentLogPaths để ghi hành trình lệnh |
| A1 | 1 | E01 SELL thuần đòi hỏi đóng dưới đáy nến liền trước |
| A2 | 0 | E01 SELL kiểm tra trì trệ sau 2 phút, giữ bộ lọc giờ |
| B1 | 2 | E02 SELL thuần chờ nến kế tiếp đóng dưới EMA23, bỏ nếu có tín hiệu khác, khoảng trống thời gian hoặc không còn qua bộ lọc |
| B2 | 4 | E02 SELL thuần đang lỗ và nến đóng trên EMA23 trong 180 giây sau khi mở |
| C1 | 0 | PB23 SELL kiểm tra trì trệ tất cả giờ, giữ thời gian 2 phút và các ngưỡng R |
| C2 | 8 | PB23 SELL thuần đang lỗ và có hai lần đóng liên tiếp trên EMA23 sau khi mở |
| BEpb | 16 | PB23 SELL dời SL về giá khớp khi giá Ask đi thuận 0,50 ATR trailing |
| BEe02 | 32 | Cùng điều kiện cho E02 SELL |
| BEe01 | 64 | Cùng điều kiện cho E01 SELL |
| A1B1 | 3 | Ghép A1 và B1, đối chiếu với hai phương án riêng |

A2 và C1 chạy ngay trên EX5 đối chứng 1.081 bằng hai tham số sẵn có. Khi dùng Matrix.ps1 trên 1.082, thêm StallE01 hoặc StallPB trong tên phương án tương ứng. Cộng giá trị các cờ khi ghép các nhóm khác nhau. Hòa vốn tại giá mở có thể còn trượt giá hoặc phí. Cả ba phương án hòa vốn dùng ATR trailing hiện tại, chu kỳ 12, giữ kiểm tra stop/freeze level, bước giá và không nới SL.

## Tái lập từ thư mục dự án

1. Chạy `./build/Build-Research.ps1 -Version 1.082 -Cases 217 -ExpertSource research/RC2/SP500ema.mq5 -ExecutionSource research/RC2/SP500emaExecution.mqh`. Lưu checksum EX5 theo lần build. Kiểm tra đúng file tại MT5 trước khi chạy.
2. Dùng `./research/RC2/Matrix.ps1` để tạo RC2-Rules từ build/RC-Replay.csv. Dùng `./research/RC2/Matrix.ps1 -Matrix RC2-Protect -Rules ([ordered]@{BEpb=16;BEe02=32;BEe01=64})` cho vòng hòa vốn. Xem bản sao ma trận trong tests/RC2.
3. Trên đúng terminal Exness-MT5Trial7 Demo Hedge có Strategy Tester đang rảnh, chạy lần lượt `./research/RC2/Run.ps1 -Matrix RC2-Rules` và `./research/RC2/Run.ps1 -Matrix RC2-Protect`. Với RC2-Stall truyền thêm `-Version 1.081`. Script sử dụng UI, cần giữ nguyên tiêu điểm trong lúc nạp tệp. Tên phương án đã có kết quả sẽ được bỏ qua. Tạo ma trận tên mới khi thay quy tắc.
4. Truyền đường dẫn Journal của Tester chứa đủ các lượt đã chạy cho `node research/RC2/audit.mjs <journal>`. Lưu các tệp INI, log từng lượt và Journal của phiên cùng nhau. Chạy `node research/RC2/compare.mjs` để tính bảng sàng lọc. Dùng Node 24, không cần thư viện bổ sung.

## Đọc kết quả trong tests/RC2

Tạo báo cáo ngoại tuyến bằng `node research/RC2/report.mjs`, kiểm tra các bộ lọc bằng `node research/RC2/check.mjs`. Để kiểm tra đối chứng từ Journal, cần cả năm lượt RC1 ban đầu và các tệp build/RC-Replay-*.log tương ứng.

- Runs, Deltas, Screen ghi kết quả toàn EA, thay đổi so với Trace và lý do chưa đạt. Screen chỉ sàng lọc trên các kỳ đã xem. PASS trên Trace cho biết đối chứng khớp với chính nó.
- Quarters gán lệnh theo quý mở vị thế, sử dụng net cuối cùng. Kỳ 2026.01.01 dừng hết 07/12. Không gộp quý 4 kỳ chính và kỳ chẩn đoán 08–15/12. So sánh 10 quý từ nửa cuối 2024 đến kỳ chính 2026.
- Lanes gồm exclusive (mỗi lệnh thuộc một nhóm thuần hoặc COMBINED) và contains (một lệnh có thể góp vào nhiều setup). Positions ghi từng vị thế Tester, không chứa giao dịch demo.
- Paths và Excursions chỉ dùng đối chứng. mfe/mae/move theo các mốc 1, 2, 3, 5 tính bằng R ban đầu, lấy tick đầu tiên quan sát được trong phút tương ứng. Ô trống nếu lệnh đã đóng hoặc không có tick ở mốc đó. MFE và MAE phản ánh các tick quan sát khi vị thế còn mở, có thể không bao gồm tick khớp SL/TP. Cột mfeATR dùng ATR tín hiệu kỳ 14 tại lúc ra quyết định, khác với ATR trailing. Timestamps là giờ máy chủ theo chuỗi thời gian MT5. Giá khớp, SL, lot, độ dốc EMA200 qua 4 nến và khoảng cách tới EMA dùng để chẩn đoán. Không đưa thông tin sau thời điểm vào lệnh vào bộ lọc.
- PF = tổng net dương / trị tuyệt đối tổng net âm của từng vị thế. Ô trống khi không có lỗ. DD là drawdown equity do Tester ghi nhận. Lãi/lỗ tính theo USD.
