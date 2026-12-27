# SP500ema v1.085 · RC5

[Kết quả](../../tests/RC5/Results.md) · [So sánh tương tác](../../tests/RC5/Report.html)

Bản nghiên cứu chỉ chạy trong MT5 Strategy Tester. Dùng EX5 và preset có cùng số phiên bản. Điều kiện thử nghiệm gồm US500m M1, độ trễ 200 ms, tài khoản hedging 10.000 USD, đòn bẩy 1:100 và tối đa 10 vị thế độc lập. Không bật giao dịch demo trong preset.

## Quy tắc

Đối chứng Trace dùng RC4 Mid v1.084, bật ghi diễn biến từng lệnh. RC5 giữ các cờ Mid (171011), thêm cờ qua tham số InpRC2Rules. Tất cả điều kiện được tính bằng dữ liệu có tại thời điểm quyết định. Các ngưỡng được chọn sau khi đã xem dữ liệu lịch sử.

| Tên | Cờ cộng thêm | Tác động |
|---|---:|---|
| Room | 524288 | Chỉ xét BUY có chính xác PB23 và PB200. Nếu EMA200 không giảm so với bốn nến trước, yêu cầu Ask cao hơn hoặc bằng EMA200 cộng 0,5 ATR |
| Heat | 1048576 | Chỉ xét SELL thuần PB23. Bỏ qua khi ATR lớn hơn 0,05% Bid |
| Flex | 2097152 | SWEEP SELL có khoảng trailing cơ sở 1,25 ATR. Cộng thêm phần tỷ lệ spread/ATR vượt 0,15, tối đa cộng 0,20 |
| Wide | 4194304 | SWEEP SELL dùng khoảng trailing 1,45 ATR nếu tỷ lệ spread/ATR từ 0,25 trở lên. Các trường hợp khác giữ 1,25 ATR |
| Joint | 1572864 | Room và Heat |
| JointFlex | 3670016 | Joint và Flex |
| JointWide | 5767168 | Joint và Wide |

Room và Heat dùng ATR của nến trước nến tín hiệu và giá đặt lệnh trước độ trễ mô phỏng. Flex và Wide dùng tỷ lệ spread chia cho ATR được ghi nhận lần đầu theo từng ticket khi cập nhật trailing. Mức kích hoạt SWEEP SELL giữ ở 1,90 ATR. Từng vị thế có mức dừng riêng. Hai chế độ Flex và Wide loại trừ nhau. Dù chỉ lọc một nhóm, các vị thế sau có thể khác thời điểm, khối lượng và lợi nhuận do giới hạn vị thế và trạng thái rủi ro của EA.

## Cách đọc

- Năm kỳ cùng dùng Model 4. Journal ghi nhận tick thật từ 01/01/2026. Các lượt 2024–2025 sử dụng tick mô phỏng từ M1. Hai kỳ 2026 dùng chế độ dựa trên tick thật. Sources.csv ghi ngày kết thúc loại trừ theo giờ máy chủ. Kỳ 08–15/12 đã tham gia tinh chỉnh nên chưa xác nhận được hiệu quả ngoài mẫu.
- Runs.csv ghi kết quả Tester. Deltas.csv so với Mid cùng kỳ. Trong Screen.csv, screen xét net dương và drawdown không cao hơn RC1 ở nửa cuối 2024, năm 2025 và kỳ chính, PF kỳ chính ≥ 1,50 và PF 2025 ≥ 1,1222. Cột rc4 yêu cầu PF kỳ chính > 1,80, PF tuần 08–15/12 ≥ 1,50 và net tuần dương cho toàn EA, E01 thuần, E02 thuần và nhóm tín hiệu trùng. Cột goal yêu cầu đạt cả hai cột trên, PF PB23 gộp ≥ 1,50 và net SWEEP vượt mức Mid 577,24 USD trong kỳ chính. Mốc khôi phục hoàn toàn SWEEP của RC3 là 640,24 USD.
- Trong Lanes.csv, exclusive tách lệnh thuần và lệnh trùng (COMBINED). Các hàng contains tính mọi lệnh mang tín hiệu đó, tránh cộng trực tiếp vì trùng vị thế. ExactSignals.csv tách riêng từng tổ hợp và chiều. PF trống khi lỗ gộp bằng 0, bao gồm cả nhóm không có lệnh.
- Positions.csv ghi lệnh từng lượt. Matching.csv ghép theo phút mở, bộ tín hiệu và chiều. Contribution.csv và Sensitivity.csv phân rã thay đổi net. Paths.csv và Excursions.csv chỉ ghi đối chứng.
- Quarters.csv, Blocks.csv và Stability.csv phân nhóm theo thời gian mở lệnh. Tháng 12 trong kỳ chính chỉ đến hết 07/12. Các phép loại từng tháng, ngày hoặc nhóm tín hiệu giữ nguyên phần còn lại trên sổ. Windows.csv trượt từng ngày trên danh sách chung những ngày có lệnh của ít nhất một cấu hình, tính net cuối cùng của các lệnh mở trong 20 ngày đó. WindowSummary.csv tóm tắt các khoảng chồng lấn. Các khoảng này không độc lập và không tương đương với 20 phiên forward.

## Tái lập từ dự án

1. Chạy `./build/Build-Research.ps1 -Version 1.085 -Cases 268 -ExpertSource research/RC5/SP500ema.mq5 -ExecutionSource research/RC5/SP500emaExecution.mqh`. Header mới nằm trong src/SP500emaRC5.mqh.
2. Dùng RC5-Base.csv, RC5-Rules.csv và RC5-Mix.csv trong build. Trên đúng terminal demo khi Strategy Tester rảnh, chạy `./research/RC5/Run.ps1 -Matrix RC5-Base -Version 1.084`, sau đó chạy từng ma trận RC5-Rules và RC5-Mix với phiên bản 1.085. Bộ chạy bỏ qua các lượt đã có log.
3. Chạy `node research/RC5/audit.mjs <Journal>` với Journal UTF-16LE và các tệp INI, log từ build. Cần dữ liệu đối chứng tests/RC4 và tests/Demo_RC1_Replay.csv. Dùng Node 24 chạy lần lượt compare.mjs, contribution.mjs, blocks.mjs, windows.mjs, report.mjs, check.mjs và results.mjs trong research/RC5. Đóng gói bằng Package.ps1.
