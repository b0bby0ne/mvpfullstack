# SP500ema 1.089 · RC9

[Kết quả và giới hạn](../../tests/RC9/Results.md) · [So sánh tương tác](../../tests/RC9/Report.html) · [Cấu hình đã chọn](../../tests/RC9/Selection.json) · [Kỳ kiểm chứng mới](../../tests/RC9/Forward.md)

## Thiết lập MT5

EA nghiên cứu chỉ chạy trong Strategy Tester. Biên dịch 1.089 từ mã nguồn RC9, dùng cấu hình nền Duo với InpRC2Rules bằng 89824259, InpRC7Rules bằng 7 và InpRC8Rules bằng 3. Giữ các quy tắc thoát, trailing stop và giới hạn 10 vị thế quản lý riêng. Bật giao dịch demo sẽ khiến bản nghiên cứu từ chối khởi chạy.

Dùng US500m M1, Every tick based on real ticks, độ trễ cố định 200 ms, vốn mô phỏng 10.000 USD và đòn bẩy 1/100. Trong thư mục Tester, dùng tệp SP500ema-1.089.ex5 cùng preset tương ứng trong Selection.json. Các ngày kết thúc trong Periods.csv là cận trên loại trừ theo giờ máy chủ.

48 lượt chạy gồm 7 biến thể mới và 1 đối chứng, mỗi cấu hình chạy trên 6 kỳ. Trace là Duo 1.088 bật thêm nhật ký vị thế. Đã kiểm tra từng lệnh bằng giờ mở, ID, tổ hợp setup, chiều và net so với sổ Duo đã lưu. Chỉ số Broad lấy từ vòng RC8, có đối chiếu lại số lệnh, net và PF với sổ lệnh của Broad. Không cộng Broad vào số lượt chạy mới.

## Thay đổi tại điểm vào

Mỗi bộ lọc áp dụng cho đúng tổ hợp tín hiệu và chiều trong bảng. Báo giá lấy trước khi gửi lệnh. EMA23 và EMA200 lấy từ nến vừa đóng, ATR lấy từ nến trước nến tín hiệu. Mức giảm đo bằng EMA200 cách 4 nến trừ EMA200 hiện tại. Khoảng cách hai đường trong các quy tắc SELL là EMA200 trừ EMA23, có xét dấu.

| Cấu hình | InpRC9Rules | Khi nào bỏ qua tín hiệu |
| --- | --- | --- |
| Drift | 1 | PB23 SELL thuần khi đồng thời có khoảng cách hai đường từ 1 ATR, spread từ 0,20 ATR và EMA200 giảm dưới 0,10 ATR. |
| Room | 2 | E07 BUY thuần khi EMA200 giảm dưới 0,14 ATR. Điều kiện này kiểm tra đà giảm trước tín hiệu đảo chiều. |
| Stretch | 4 | SELL trùng đúng E01 và E04 khi khoảng cách hai đường từ 6 ATR. |
| Pair | 3 | Kết hợp Drift và Room. |
| Stack | 7 | Kết hợp Drift, Room và Stretch. |
| Soft | 11 | Pair với các ngưỡng tương ứng 1,25 / 0,225 / 0,09 / 0,13 ATR. |
| Wide | 19 | Pair với các ngưỡng tương ứng 0,75 / 0,175 / 0,11 / 0,15 ATR. |

Soft và Wide kiểm tra độ nhạy của Pair. Hai biến thể này không kiểm tra thay đổi ngưỡng 6 ATR của Stretch. Các giả thuyết được chọn sau khi xem dữ liệu đến hết 17/12/2026. Việc sàng lọc không chứng minh hiệu quả trên dữ liệu mới.

## Tiêu chí của vòng nghiên cứu

Chọn cấu hình có PF liên tục cao nhất trong nhóm đạt các điều kiện bên dưới. Mốc giữ lại 95% số lệnh và các điều kiện phụ là lựa chọn nghiên cứu của vòng RC9.

- PF từ 2,20, net trên 1.900 USD, drawdown equity dưới 1% và ít nhất 95% số lệnh của Duo từ 01/01 đến hết 17/12/2026.
- Bỏ các lệnh mở tháng 9 khỏi cả hai sổ, sau đó yêu cầu net và PF đều cao hơn Duo. Ngoài ra tổng số USD mất từ những lệnh lỗ ít nhất 10 USD trên toàn kỳ phải giảm.
- PF đo được của từng setup tính cả lệnh mang nhiều tín hiệu phải từ 1,50. Báo riêng setup thiếu lỗ để tính PF, setup thuần và tổ hợp theo chiều. Không suy rộng tiêu chí này cho mọi tổ hợp.
- Net dương nửa cuối 2024 và năm 2025. PF 2025 từ 1,2100 và PF chạy riêng 08–15/12/2026 từ 1,50. Kỳ 16–17/12 dùng để chẩn đoán.

Lịch sử tick thực ghi trong nhật ký bắt đầu ngày 01/01/2026. MT5 mô phỏng tick từ M1 cho 2024 và 2025. Nửa đầu 2024 chỉ có 4 lệnh. Hai lần khởi động riêng tháng 12 trùng ngày với kỳ liên tục. Chênh lệch số lệnh giữa các lần chạy có thể xuất hiện cả ngoài nhóm lọc do trạng thái và vị thế trước đó thay đổi.

## Đọc dữ liệu

- Benchmark.csv so sánh với Duo và Broad. Screen.csv cho biết điều kiện bị trượt. Slices.csv tách hai nửa năm, kỳ bỏ tháng 9 hoặc 12, ba nhóm lọc và phần còn lại. Các phép bỏ tháng giữ nguyên những lệnh khác. StretchImpact.csv so Stack với Pair để đánh giá phần đóng góp của bộ lọc thứ ba.
- Lanes.csv dùng exclusive để tách tín hiệu thuần và COMBINED để gom lệnh nhiều tín hiệu. Các hàng contains đếm mọi lệnh có setup đang xét nên không cộng trực tiếp. ExactSignals.csv tách chi tiết từng tổ hợp và chiều. TailLoss.csv ghi các lệnh lỗ từ 10 USD theo nhóm.
- Matching.csv ghép theo phút mở, tổ hợp và chiều. MonthlyDelta.csv phân tích mức tăng net theo tháng. Concentration.csv bỏ các ngày có chênh lệch net tốt nhất. StressDetails.csv so từng nhóm với Duo trên chính cửa sổ 20 ngày có lệnh yếu nhất của mỗi cấu hình. Các cửa sổ chồng lấn.
- Resampling.csv lấy mẫu lại 10.000 lần theo khối 5 và 20 ngày có lệnh, cùng chuỗi ngày ở Duo và ứng viên, có hoàn lại và nối vòng cuối kỳ. Tính tổng lãi và lỗ riêng rồi mới tính PF. Mốc P5 và P95 cho biết độ nhạy theo mẫu. Phép tính giữ nguyên các vị thế và chưa điều chỉnh thiên lệch chọn cấu hình trên cùng dữ liệu. Tỷ lệ mẫu đạt PF 2,20 không phải xác suất đạt mục tiêu trong tương lai.

## Tái lập trong dự án

1. Biên dịch bằng `./build/Build-Research.ps1 -Version 1.089 -Cases 361 -ExpertSource research/RC9/SP500ema.mq5 -ExecutionSource research/RC9/SP500emaExecution.mqh`. Bộ lọc nằm trong src/SP500emaRC9.mqh.
2. Dùng RC9-Base.csv và RC9-Rules.csv trong build. Khi Tester trên terminal demo đích rảnh, chạy `./research/RC9/Run.ps1 -Matrix RC9-Base -Version 1.088` rồi `./research/RC9/Run.ps1 -Matrix RC9-Rules`. Bỏ qua lượt đã có log.
3. Dùng Node 24 chạy `node research/RC9/audit.mjs <journal>` trên nhật ký Tester UTF-16LE, kèm INI và log trong build cùng dữ liệu RC8. Chạy lần lượt windows.mjs, contribution.mjs, blocks.mjs, compare.mjs, robustness.mjs, stress.mjs, results.mjs, report.mjs và check.mjs trong research/RC9.
4. Dùng `./research/RC9/Package.ps1` để kiểm tra tham số, tạo tệp kiểm chứng, đóng gói và xác minh SHA-256 sau giải nén. PrepareForward.ps1 chỉ ghi cấu hình cục bộ.
