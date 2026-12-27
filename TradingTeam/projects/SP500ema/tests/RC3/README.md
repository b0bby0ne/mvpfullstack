# SP500ema v1.083 · Vòng RC3

Bản nghiên cứu chỉ khởi tạo trong Strategy Tester. Không thay EX5 quản lý lệnh demo bằng bản này. Thư mục research/RC3 chứa hai tệp nguồn thay thế. Các header dùng chung nằm trong src. SP500emaRC3.mqh chứa các điều kiện mới. Để giữ tương thích với ma trận RC2, tham số cờ vẫn mang tên InpRC2Rules.

## Thiết kế

Chỉ can thiệp E01, E02 và PB23 SELL thuần. Các setup trùng, lệnh BUY và SWEEP giữ logic cũ. Thay đổi thời điểm mở hoặc đóng một vị thế có thể làm thay đổi khối lượng, giao dịch tiếp theo và số vị thế đồng thời trên toàn EA.

Giá kiểm tra là Bid tại lúc quyết định vào lệnh, trước độ trễ mô phỏng. ATR là ATR(14) của nến trước nến tín hiệu. Độ dốc EMA200 đo bằng thay đổi từ 4 nến trước đến nến tín hiệu đã đóng. Chi phí tương đối là spread chia cho ATR. Cờ và ngưỡng dưới đây là giả thuyết được chọn sau khi đã xem dữ liệu lịch sử.

| Tên | Cờ | Quy tắc |
|---|---:|---|
| Trace | 0 | Giữ nguyên logic RC1, ghi dữ liệu đường đi của lệnh |
| Depth | 128 | E02 yêu cầu EMA23 − Bid ≥ 0,50 ATR |
| Counter | 256 | Chỉ yêu cầu khoảng cách của Depth nếu EMA200 tăng hơn 0,02 ATR |
| Break | 512 | Với E01 khi EMA200 giảm hơn 0,05 ATR và EMA23 − Bid < 0,25 ATR, nến tín hiệu phải đóng dưới đáy nến trước |
| Cost | 1024 | Bỏ E01 khi EMA200 giảm hơn 0,05 ATR và spread > 0,22 ATR |
| Giveback | 2048 | PB23 từng đi thuận ít nhất 0,80 ATR theo giá Ask. Thoát nếu giá đóng vượt cả hai EMA và Ask tại đầu nến mới đang bất lợi ít nhất 2 ATR so với giá khớp. Dùng ATR cố định từ nến trước tín hiệu vào. |
| Taper | 4096 | Giảm một nửa hệ số ngân sách rủi ro cơ sở của E01 và E02 khi không qua điều kiện Cost hoặc Depth tương ứng. Số lot thực còn phụ thuộc các hệ số khác và bước lot. |
| Guard | 1152 | Depth + Cost |
| GuardExit | 3200 | Depth + Cost + Giveback |
| ConfirmExit | 3075 | A1 và B1 từ RC2 + Cost + Giveback. A1 yêu cầu phá đáy nến trước, B1 chờ thêm một lần đóng dưới EMA23. |
| ConfirmTaper | 7171 | Kiểm tra bổ sung sau 50 lượt. Giữ ConfirmExit và thêm Taper. Vì Cost đã loại nhóm E01 tương ứng, phần giảm hệ số chỉ còn ảnh hưởng các lệnh E02 SELL thuần nông. |

Không dùng giá khớp tương lai hoặc MFE sau thời điểm ra quyết định để lọc đầu vào. Mức đi thuận để kích hoạt Giveback chỉ tính đến tick đã quan sát trước khi xử lý nến mới. Nếu không xác định được ATR ban đầu thì không cho phép đóng theo Giveback. Vẫn giữ SL/TP và trailing thông thường.

## Tái lập trong thư mục dự án

1. Biên dịch bằng `./build/Build-Research.ps1 -Version 1.083 -Cases 234 -ExpertSource research/RC3/SP500ema.mq5 -ExecutionSource research/RC3/SP500emaExecution.mqh`. Kiểm tra đúng EX5 ở terminal thử nghiệm trước khi chạy.
2. Dùng `./research/RC3/Matrix.ps1` và `./research/RC3/Matrix.ps1 -Matrix RC3-Mix -Rules ([ordered]@{Guard=1152;GuardExit=3200;ConfirmExit=3075})`. Hai ma trận tạo từ build/RC-Replay.csv, bản lưu nằm trong tests/RC3. Ngoài cờ và ghi log hành trình, giữ nguyên thiết lập nghiên cứu.
3. Tạo thêm `./research/RC3/Matrix.ps1 -Matrix RC3-Check -Rules ([ordered]@{ConfirmTaper=7171})`. Chạy lần lượt `./research/RC3/Run.ps1 -Matrix RC3-Rules`, `./research/RC3/Run.ps1 -Matrix RC3-Mix` và `./research/RC3/Run.ps1 -Matrix RC3-Check` trong Strategy Tester của terminal demo đích khi cửa sổ Tester rảnh. Bộ chạy điều khiển UI và bỏ qua lượt đã có log. Đặt tên ma trận mới cho vòng mới.
4. Dùng `node research/RC3/audit.mjs <Journal>` với tệp Journal UTF-16LE của Tester có các lượt RC1 đối chứng và RC3 cùng các INI, log từ thư mục build. Có thể truyền nhiều tệp. Chạy tiếp từng tệp `compare.mjs`, `contribution.mjs`, `report.mjs`, `check.mjs` trong research/RC3 bằng Node 24. Không cần thư viện ngoài.

## Cách đọc kết quả

- Năm kỳ có độ trễ cố định 200 ms, US500m M1, 10.000 USD, đòn bẩy 1:100, tối đa 10 vị thế độc lập. Ngày cuối trong Sources.csv là mốc loại trừ. Cột source được đối chiếu với thông báo real ticks begin from trong Journal. Cả năm kỳ dùng Model 4. Hai kỳ 2026 dùng chế độ dựa trên tick thật. Các kỳ trước 01/01/2026 dùng tick tạo từ nến M1. Không khẳng định từng phút 2026 đều đủ tick.
- Runs.csv là kết quả Tester, Deltas.csv là thay đổi so với Trace. Screen.csv có hai tiêu chí riêng. Cột screen xét điều kiện lịch sử từ RC2 gồm PF kỳ chính ≥ 1,50, net ba kỳ tinh chỉnh dương, PF 2025 ≥ 1,1222 và DD không tăng ở từng kỳ tinh chỉnh. Cột goal xét ba mục tiêu vòng này gồm PF kỳ chính > 1,80, PF năm 2025 > 1,1222 và net tuần 08–15/12 dương. Đạt một cột chưa đủ để triển khai.
- Lanes.csv cung cấp nhóm thuần, nhóm gộp và chiều giao dịch. Không cộng các dòng contains vì trùng tín hiệu. PF để trống nếu không có lỗ gộp. Contribution.csv đối chiếu net nhóm thuần và nhóm COMBINED với RC1. Positions.csv chứa dữ liệu vị thế từng lượt. Paths.csv và Excursions.csv chỉ dựa trên đối chứng.
- Quarters.csv nhóm theo quý mở vị thế với net cuối cùng. So sánh 10 quý từ tháng 7/2024 đến hết 07/12/2026. Tuần chẩn đoán được tách khỏi quý 4 kỳ chính. Sensitivity.csv đo net khi loại ngày mở lệnh tốt nhất, khi loại tín hiệu SWEEP và thay đổi so với RC1 sau khi bỏ ngày cải thiện mạnh nhất. Đây là phép tách sổ để đo độ nhạy. Muốn thay chiến lược phải chạy lại Tester.
- Matching.csv ghép vị thế theo phút mở, chiều và nhóm setup đầy đủ. Thay đổi net bằng net lệnh mới trừ net lệnh không còn xuất hiện cộng chênh lệch net của lệnh ghép được. Không suy diễn giao dịch ghép được có khối lượng hay giá khớp giống hệt nhau.
- 08–15/12 đã dùng để hình thành giả thuyết, không phải kỳ xác nhận mới. Không gộp kết quả backtest và demo, không thay cấu hình chỉ dựa trên một tuần.
