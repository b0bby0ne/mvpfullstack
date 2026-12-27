# SP500ema v1.086 · RC6

[Kết quả](../../tests/RC6/Results.md) · [Báo cáo theo setup](../../tests/RC6/Report.html)

RC6 chỉ khởi tạo trong MT5 Strategy Tester. Chọn đúng phiên bản EX5 ghi ở tên preset. Các lượt dùng US500m M1, tài khoản hedging 10.000 USD, đòn bẩy 1:100, độ trễ 200 ms, tối đa 10 vị thế độc lập. Mọi preset đều tắt giao dịch demo.

## Quy tắc

Trace là bản RC5 JointWide 1.085 chạy lại, InpRC2Rules bằng 5938179 và bật ghi diễn biến từng lệnh. Các cấu hình khác giữ tham số của JointWide và thêm cờ vào InpRC2Rules. Chỉ áp dụng cho BUY có đúng hai tín hiệu được nêu. Không can thiệp lệnh SELL, lệnh thuần hay lệnh trùng từ ba tín hiệu trở lên.

| Tên | Cờ cộng thêm | Nhóm | Điều kiện |
|---|---:|---|---|
| Chase | 8388608 | PB23 + PB200 | Bỏ qua nếu Ask từ EMA200 cộng 1 ATR trở lên |
| Stall | 16777216 | PB23 + PB200 | Ở nến M1 mới khi đã giữ lệnh từ 300 đến dưới 360 giây, đóng nếu Bid thấp hơn giá khớp ít nhất 1 ATR và khoảng tăng thuận lợi lớn nhất chưa tới 0,75 ATR |
| Lock | 33554432 | PB23 + PB200 | Dời SL về hòa vốn khi mức tăng đạt 0,75 ATR hiện hành và sàn cho phép. Giữ mức bảo vệ tốt hơn đã có |
| Guard | 67108864 | PB23 + E04 | Giới hạn SL ở 12 ATR. Giữ cơ sở tính khối lượng theo rủi ro 14 ATR của JointWide |
| Slope | 134217728 | PB23 + E04 | Chỉ mua nếu EMA200 tăng ít nhất 0,03 ATR trong bốn nến |
| StallGuard | 83886080 | Hai nhóm | Stall và Guard |
| StallSlope | 150994944 | Hai nhóm | Stall và Slope |
| Trio | 218103808 | Hai nhóm | Stall, Guard và Slope |

Chase, Stall, Guard và Slope dùng ATR của nến trước nến tín hiệu. Giá Ask dùng để lọc trước khi gửi lệnh. Stall theo dõi thời gian khớp, giá mở và biến động thuận lợi riêng trên từng ticket. Tác động lên trạng thái rủi ro và số vị thế có thể làm các giao dịch tiếp theo khác nhau. Không cộng trực tiếp mức cải thiện của các thử nghiệm riêng.

## Chọn cấu hình

Chọn PF kỳ chính cao nhất trong các cấu hình vượt đủ tiêu chí. Các ngưỡng so sánh nằm trong compare.mjs. Nếu không có phương án đạt, báo cáo đánh dấu chưa đạt và chỉ xét ứng viên có PF tăng, vẫn giữ điều kiện RC5. Lưu kết quả trong Selection.json trước khi chạy khoảng kiểm tra bổ sung.

- Sàng lọc lịch sử trong Screen.csv yêu cầu net dương và drawdown không cao hơn RC1 trong nửa cuối 2024, năm 2025 và kỳ chính 01/01–07/12/2026. PF 2025 phải từ 1,1222 và PF kỳ chính từ 1,50.
- Cột rc5 giữ sàng lọc lịch sử, PF kỳ chính trên 1,80, PF PB23 gộp từ 1,50, net SWEEP trên 577,24 USD. Tuần 08–15/12 cần PF từ 1,50 và net dương cho toàn EA, E01 thuần, E02 thuần và nhóm tín hiệu trùng.
- Cột goal yêu cầu thêm PF kỳ chính từ 1,90 và net trên 1.660,55 USD, PF năm 2025 trên 1,1461, PF nhóm BUY trùng PB23 và PB200 từ 1,50 với net dương. Các setup gộp có PF tính được phải đạt ít nhất 1,50 trong kỳ chính.
- Hai giai đoạn 2026 đến hết 15/12 đều đã tham gia nghiên cứu. Tuần 08–15/12 không phát sinh hai tổ hợp BUY chịu tác động trực tiếp. Không dùng tuần này làm bằng chứng riêng cho quy tắc mới. Năm 2024–2025 dùng tick mô phỏng từ M1. Năm 2026 dùng chế độ dựa trên tick thật.

## Đọc báo cáo

Runs.csv và Deltas.csv hiển thị từng lượt và thay đổi so với RC5. Sources.csv ghi mốc kết thúc loại trừ theo giờ máy chủ. ExactSignals.csv tách đúng từng tổ hợp và chiều. Trong Lanes.csv, exclusive ghi nhóm thuần và nhóm COMBINED gồm các tín hiệu trùng. Các hàng contains tính mọi lệnh mang tín hiệu đó nên không cộng trực tiếp. PF trống khi không có lỗ gộp.

Paths.csv cùng Excursions.csv ghi diễn biến lệnh của Trace. Positions.csv, Matching.csv và Contribution.csv đối chiếu giao dịch theo phút mở, chiều, tổ hợp tín hiệu và net. Các phép loại tháng, ngày hoặc nhóm tín hiệu trong Blocks.csv, Stability.csv và Sensitivity.csv giữ nguyên các lệnh khác trên sổ. Windows.csv trượt từng ngày trên danh sách ngày có ít nhất một cấu hình mở lệnh. WindowSummary.csv tổng hợp từng khoảng 20 ngày có lệnh, các khoảng chồng lấn nên không phải các phép thử độc lập.

## Tái lập trong dự án

1. Biên dịch bằng `./build/Build-Research.ps1 -Version 1.086 -Cases 292 -ExpertSource research/RC6/SP500ema.mq5 -ExecutionSource research/RC6/SP500emaExecution.mqh`. Header mới nằm ở src/SP500emaRC6.mqh.
2. Dùng các tệp RC6-Base.csv, RC6-Rules.csv, RC6-Mix.csv trong build. Khi Strategy Tester của terminal demo đích rảnh, chạy `./research/RC6/Run.ps1 -Matrix RC6-Base -Version 1.085` rồi lần lượt hai ma trận còn lại với 1.086. Bộ chạy bỏ qua lượt đã có log.
3. Chạy `node research/RC6/audit.mjs <Journal1> <Journal2>` với nhật ký UTF-16LE và INI, log của từng lượt trong build. Dùng Node 24 chạy lần lượt windows.mjs, compare.mjs, contribution.mjs, blocks.mjs, results.mjs, report.mjs, check.mjs trong research/RC6. Lưu Selection.json trước khi kiểm tra dữ liệu mới.
4. Holdout.ps1 so sánh riêng cấu hình đã chọn với JointWide cho 16–17/12. Khi đọc nhật ký phần này đặt biến môi trường RC6_HOLDOUT bằng 1 cho audit.mjs để tách khỏi sàng lọc. Đóng gói và kiểm tra SHA-256 bằng Package.ps1.
5. Để kiểm tra chạy liên tục, dùng lại hai cấu hình cố định của bước 4 trong Full6-Check.csv với mốc 2026.01.01 đến trước 2026.12.18. Đặt RC6_HOLDOUT bằng 2 khi đọc nhật ký hai lượt này. Chạy lại results.mjs và report.mjs rồi dùng Package.ps1 để đóng gói sau khi có cả hai kỳ bổ sung. Xóa biến môi trường RC6_HOLDOUT khi tái lập phần sàng lọc.
