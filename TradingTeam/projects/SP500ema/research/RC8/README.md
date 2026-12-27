# SP500ema 1.088 · RC8

[So sánh cấu hình](../../tests/RC8/Results.md) · [Báo cáo tương tác](../../tests/RC8/Report.html) · [Lựa chọn và preset](../../tests/RC8/Selection.json)

Bản nghiên cứu chỉ chạy trong MT5 Strategy Tester. Giữ cấu hình Trio của RC7, gồm InpRC2Rules bằng 89824259 và InpRC7Rules bằng 7. Giữ trailing stop và tối đa 10 vị thế quản lý độc lập. Mã 1.088 từ chối khởi chạy ngoài Tester và từ chối bật demo.

## Thiết lập

Dùng US500m M1, Every tick based on real ticks, độ trễ cố định 200 ms, 10.000 USD và đòn bẩy 1/100. Trong thư mục Tester, nạp SP500ema-1.088.ex5 và preset trùng tên cấu hình trong Selection.json. Đối chứng Trace dùng 1.087 và bật ghi diễn biến từng vị thế. Các ngày kết thúc trong Periods.csv là cận trên loại trừ theo máy chủ.

RC7 ghi nhận 32 trong 33 khoản lỗ từ 10 USD của SWEEP thuộc chiều SELL trên kỳ liên tục. Các thay đổi chỉ áp dụng cho lệnh SELL mang duy nhất tín hiệu SWEEP. Mọi ngưỡng vào lệnh dùng báo giá tại thời điểm quyết định, EMA của nến vừa đóng và ATR trước nến tín hiệu. Việc phân tích thăm dò có dùng giá khớp lịch sử. Số liệu chính thức của vòng nghiên cứu lấy từ từng lượt chạy lại MT5 với độ trễ.

| Cấu hình | InpRC8Rules | Quy tắc |
| --- | --- | --- |
| Trend | 1 | Bỏ qua khi spread từ 0,15 ATR, Bid thấp hơn EMA200 từ 3 ATR và mức giảm EMA200 trong 4 nến dưới 0,25 ATR. Cần đồng thời đủ cả ba điều kiện. |
| Near | 2 | Bỏ qua khi khoảng cách tuyệt đối giữa EMA200 và EMA23 dưới 2 ATR và Bid dưới EMA23. |
| Guard | 4 | Tại lần đánh giá đầu nến M1 trong khoảng từ 180 đến dưới 240 giây kể từ lúc khớp, đóng riêng vị thế nếu Ask cao hơn giá mở từ nửa khoảng cách tới SL ban đầu. |
| Duo | 3 | Trend và Near. |
| Shield | 7 | Trend, Near và Guard. |
| Soft | 11 | Duo với ít tín hiệu bị loại hơn theo các ngưỡng 0,175 / 3,25 / 0,225 / 1,8 ATR. |
| Broad | 19 | Duo với vùng loại rộng hơn theo các ngưỡng 0,125 / 2,75 / 0,275 / 2,2 ATR. |

## Chọn ứng viên

Ưu tiên PF cao nhất trên kỳ liên tục 01/01–17/12/2026 trong nhóm thỏa mãn các điều kiện sau.

- PF từ 2,00, net vượt RC7, giữ tối thiểu 98% số lệnh RC7 và giảm tổng lỗ của các vị thế mất từ 10 USD. Trần drawdown equity của vòng nghiên cứu là 1,3035%.
- PF đo được theo setup tính cả lệnh có nhiều tín hiệu phải từ 1,50. Báo riêng các trường hợp chưa có lỗ để tính PF và các nhóm tín hiệu đơn.
- Net dương ở nửa cuối 2024 và năm 2025. PF 2025 từ 1,1841 và PF riêng 08–15/12/2026 từ 1,50.

Nhật ký Tester ghi lịch sử tick thực bắt đầu 01/01/2026. Hai năm trước đó sử dụng tick mô phỏng từ M1. Hai kỳ tháng 12 chạy riêng khởi động lại EA và có dữ liệu trùng kỳ liên tục. Không cộng gộp kết quả. Dữ liệu đến hết 17/12 đã được quan sát khi phát triển. Đánh giá forward cần giữ nguyên preset trên dữ liệu mới.

## Kiểm tra độ ổn định

- Trong Lanes.csv, exclusive tách tín hiệu trùng vào COMBINED, còn contains đếm lệnh trong từng setup liên quan. ExactSignals.csv tách từng tổ hợp theo chiều. TailLoss.csv thống kê ngưỡng lỗ 10 USD.
- Slices.csv tách nửa năm, giai đoạn trước tháng 12, SWEEP SELL và phần còn lại. Concentration.csv bỏ các ngày có chênh lệch net tốt nhất. MonthlyDelta.csv đo đóng góp từng tháng so với RC7. Blocks.csv mô phỏng bỏ từng tháng hoặc ngày trên sổ lệnh, giữ nguyên các giao dịch khác.
- Windows.csv dùng 20 ngày có lệnh liên tiếp, các cửa sổ chồng lấn. Resampling.csv lấy mẫu lại 10.000 lần theo khối 5 và 20 ngày có lệnh, cùng chuỗi ngày ở RC7 và RC8, có hoàn lại và nối vòng cuối kỳ. Tính tổng lãi, tổng lỗ riêng rồi mới tính PF. Mốc P5 và P95 thể hiện độ nhạy khi thay đổi mẫu. Phương pháp giữ nguyên lệnh, không mô phỏng lại quy mô vị thế và chưa điều chỉnh thiên lệch do chọn cấu hình trên cùng dữ liệu. Tỷ lệ mẫu đạt PF 2 không phải xác suất đạt mục tiêu trong tương lai.

## Tái lập trong thư mục dự án

1. Biên dịch bằng `./build/Build-Research.ps1 -Version 1.088 -Cases 337 -ExpertSource research/RC8/SP500ema.mq5 -ExecutionSource research/RC8/SP500emaExecution.mqh`. Bộ lọc nằm trong src/SP500emaRC8.mqh.
2. Sử dụng RC8-Base.csv và RC8-Rules.csv trong build. Khi Strategy Tester trên terminal demo đích đang rảnh, chạy `./research/RC8/Run.ps1 -Matrix RC8-Base -Version 1.087` và `./research/RC8/Run.ps1 -Matrix RC8-Rules`. Bộ chạy bỏ qua các lượt đã có log.
3. Với Node 24, chạy `node research/RC8/audit.mjs <journal>` trên nhật ký Tester UTF-16LE cùng các INI và log trong build và dữ liệu RC7. Chạy theo thứ tự windows.mjs, contribution.mjs, blocks.mjs, compare.mjs, robustness.mjs, results.mjs, report.mjs, check.mjs trong research/RC8.
4. Dùng `./research/RC8/Package.ps1` để đối chiếu tham số, tạo gói Tester và xác minh SHA-256 sau giải nén. PrepareForward.ps1 chỉ tạo tệp cấu hình theo [kế hoạch kiểm chứng](../../tests/RC8/Forward.md), không mở MT5.
