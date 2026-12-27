# SP500ema 1.087 · RC7

[Bảng kết quả](../../tests/RC7/Results.md) · [So sánh theo setup](../../tests/RC7/Report.html) · [Cấu hình đã chọn](../../tests/RC7/Selection.json)

Bản nghiên cứu dành riêng cho MT5 Strategy Tester, US500m M1, chế độ Every tick based on real ticks, độ trễ cố định 200 ms, 10.000 USD và đòn bẩy 1/100. Nạp SP500ema-1.087.ex5 và US500m-M1-1.087-Trio.set trong thư mục Tester. Giữ giới hạn 10 vị thế độc lập và trailing stop của RC6. Không đổi cấu hình giao dịch demo.

## Giả thuyết và ngưỡng

Trace chạy lại StallGuard 1.086 với InpRC2Rules bằng 89824259, bật ghi diễn biến từng lệnh. RC7 giữ bộ tham số cũ và bổ sung InpRC7Rules. Các bộ lọc chỉ áp dụng khi tín hiệu khớp đúng một setup. Kiểm tra theo báo giá khi quyết định, trước độ trễ khớp lệnh. Khoảng cách dùng EMA23 đã đóng và ATR của chiến lược.

| Cấu hình | Mã | Quy tắc |
| --- | --- | --- |
| Cost | 1 | Bỏ SWEEP BUY khi spread ≥ 0,25 ATR và Ask cao hơn EMA23 từ 0,50 ATR. |
| Depth | 2 | Bỏ E02 SELL khi Bid thấp hơn EMA23 từ 2 ATR. |
| Range | 4 | Bỏ PB23 SELL khi ATR/Bid ≥ 0,0004 và Bid thấp hơn EMA23 từ 0,75 ATR. |
| Lock | 8 | SWEEP SELL kích hoạt hòa vốn ở tối đa 1,25 ATR. |
| Pair | 3 | Cost và Depth. |
| Trio | 7 | Cost, Depth và Range. |
| Soft | 23 | Nới năm ngưỡng của Trio theo thứ tự thành 0,27 và 0,60 ATR, 2,25 ATR, 0,000425 và 0,85 ATR. |

## Cách đánh giá

Ưu tiên PF từ 1,90 trên lượt liên tục 01/01–17/12/2026. Yêu cầu net cao hơn RC6, tổng tiền lỗ của lệnh mất từ 10 USD giảm và drawdown equity tối đa 1,4225%. Với các setup tính cả tín hiệu trùng, PF đo được phải đạt 1,50. PF chưa xác định được ghi riêng. Các điều kiện bổ sung gồm net dương nửa cuối 2024 và năm 2025, PF 2025 từ 1,1461 và PF kỳ riêng 08–15/12/2026 từ 1,50. Xếp các cấu hình đạt điều kiện theo PF liên tục.

Các mốc trong Periods.csv theo giờ máy chủ, ngày kết thúc được loại trừ. Nhật ký ghi lịch sử tick thực từ 01/01/2026. MT5 sinh tick từ M1 cho năm 2024 và 2025. Hai lượt riêng tháng 12 khởi động lại trạng thái. Kết quả của chúng có thể khác khi cắt sổ liên tục theo ngày mở lệnh. Dữ liệu 16–17/12 đã được quan sát khi thiết kế quy tắc. Chỉ dùng dữ liệu phát sinh sau ngày 17/12/2026 để đánh giá forward độc lập với bộ tham số đã lưu.

Trong Lanes.csv, exclusive tách các lệnh trùng vào COMBINED. contains tính một lệnh cho mọi tín hiệu nó mang. ExactSignals.csv tách từng tổ hợp và chiều. TailLoss.csv tách ba nhóm thuần và nhóm còn lại. Windows.csv dùng 20 ngày có lệnh liên tiếp trên tập ngày mở lệnh của các cấu hình. Các phép bỏ ngày hoặc tháng giữ nguyên sổ lệnh còn lại.

## Tái lập từ thư mục dự án

1. Chạy `./build/Build-Research.ps1 -Version 1.087 -Cases 314 -ExpertSource research/RC7/SP500ema.mq5 -ExecutionSource research/RC7/SP500emaExecution.mqh`. Bộ lọc nằm ở src/SP500emaRC7.mqh.
2. Dùng RC7-Base.csv, RC7-Rules.csv, RC7-Mix.csv trong build. Trên terminal demo đích với Strategy Tester rảnh, chạy `./research/RC7/Run.ps1 -Matrix RC7-Base -Version 1.086` rồi lần lượt RC7-Rules và RC7-Mix với phiên bản 1.087. Bộ chạy bỏ qua lượt đã có log.
3. Dùng Node 24 chạy `node research/RC7/audit.mjs <journal>` với nhật ký Tester UTF-16LE, INI và log trong build cùng dữ liệu RC6. Chạy lần lượt windows.mjs, contribution.mjs, blocks.mjs, compare.mjs, results.mjs, report.mjs và check.mjs trong research/RC7.
4. Chạy `./research/RC7/Package.ps1` để kiểm tra tham số, đóng gói, giải nén và đối chiếu SHA-256.
