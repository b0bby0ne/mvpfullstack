# SP500ema RC14 · 1.095

[So sánh kết quả](../../tests/RC14/Results.md) · [Bảng tương tác](../../tests/RC14/Report.html) · [Lịch khớp lệnh](../../tests/RC14/Replay.md) · [Kiểm chứng](../../tests/RC14/Day/Review.md)

Chỉ dùng trong MT5 Strategy Tester. US500m M1, Model 4, độ trễ cố định 200 ms, 10.000 USD, đòn bẩy 1/100, tối đa 10 vị thế độc lập. Giữ cài đặt RC13 Blend. Các lệnh trùng nhiều tín hiệu giữ cách xử lý cũ. Không thay đổi bản demo.

## Thử nghiệm

| Tên | InpRC14Rules | Điều kiện |
|---|---:|---|
| Trace | — | RC13 Blend 1.094 ghi nhật ký chi tiết |
| Control | 0 | RC14 1.095 tắt toàn bộ quy tắc mới |
| Lock | 1 | E01 SELL dời SL về giá mở khi có lợi 0,65 ATR |
| Shield | 2 | E04 BUY dời SL về giá mở khi có lợi 0,75 ATR |
| Sweep | 4 | SWEEP SELL dời SL về giá mở khi có lợi 1,05 ATR |
| Late | 8 | Bỏ E01 SELL nếu EMA23 trừ bid ≥ 0,75 ATR và EMA200 thay đổi trong 4 nến > −0,10 ATR |
| Pair | 11 | Lock, Shield và Late |
| Mix | 15 | Cả bốn quy tắc |
| Mild | 31 | Mix tăng ba ngưỡng dời SL và ngưỡng khoảng cách EMA23 lên 0,10 ATR |
| Tight | 47 | Mix giảm bốn ngưỡng 0,10 ATR |

Dùng ATR của tín hiệu riêng từng vị thế cho ba ngưỡng dời SL. Giữ ngưỡng cũ nếu kích hoạt sớm hơn, kiểm tra khoảng cách tối thiểu của sàn và giữ mức trailing chặt hơn. Trượt giá hoặc chi phí vẫn có thể gây lỗ. Late dùng ATR nến vừa đóng và EMA tại thời điểm xét tín hiệu.

## Đánh giá

So sánh với Trace chạy trong cùng phiên. Ép Control khớp từng lệnh với Trace. So sánh riêng với sổ lưu RC13 theo kỳ, phút mở, chiều và tổ hợp. Lịch giao dịch trong Tester ngày 24/12 gây nhiều lần từ chối vì thị trường đóng, đặc biệt thứ Sáu. Do đó không nâng cấp bản demo trong vòng này.

[Screen.csv](../../tests/RC14/Screen.csv) ghi lý do từng bản chưa đạt. Tiêu chí gồm net và PF 2026 tăng cả khi bỏ tháng 9 (noSep), giữ ≥ 95% số lệnh (volume), DD equity dưới 0,75%, net 2025 tăng và PF 2025 không giảm, nửa cuối 2024 dương, kỳ 08–15/12 dương và PF ≥ 1,50 nếu có lỗ (Dec08), tổng lỗ từ các lệnh mất ít nhất 10 USD giảm (largeLoss), mọi setup có PF xác định đạt 1,50 khi tính cả tổ hợp (setups). Setup thiếu dữ liệu ghi riêng ở cột blank. Mục tiêu bổ sung là PF ≥ 2,80 và net > 2.192,11 USD. Ngưỡng net lấy từ RC13 cũ nên chỉ dùng làm mốc tham khảo khi lịch khớp khác.

Xếp hạng theo PF năm 2026 trong nhóm đạt mục tiêu, tiếp đến nhóm qua sàng lọc, rồi nhóm có net 2026 cao hơn Trace, cuối cùng là cả tám cấu hình. Hai nhóm sau chỉ dùng chẩn đoán. Khóa lựa chọn trước khi mở kỳ 19–23/12. Ngày 18/12 đã tham gia phát triển.

## Tái lập trong thư mục dự án

1. Dùng Matrix.ps1 cho RC14-Rules và cho RC14-Base với tham số Rules bằng bảng có khóa Trace và giá trị 0. Tạo RC14-Control tương tự với Control bằng 0. Biên dịch bằng build/Build-Research.ps1 với Version 1.095, Cases 535, ExpertSource và ExecutionSource trỏ đến hai tệp tương ứng trong research/RC14.
2. Chạy Run.ps1 trên ba ma trận trong Strategy Tester đã chọn. Base dùng Version 1.094. Control và Rules dùng 1.095. Mỗi lượt mới cần thư mục build riêng hoặc lưu trữ kết quả cũ vì Run.ps1 bỏ qua lượt đã ghi. Giữ tệp INI và nhật ký Tester UTF-16LE.
3. Dùng Node 24 chạy audit.mjs với đường dẫn nhật ký rồi chạy windows, contribution, blocks, compare, robustness, stress, sensitivity, replay, results, report, check theo thứ tự, đuôi .mjs. Phân vị từ 10.000 lần lấy mẫu khối ghép cặp, seed 9517. Kỳ ngắn tháng 12 trùng dữ liệu năm.
4. Day.ps1 khóa Selection.json. Chạy audit.mjs --day với nhật ký tương ứng, rồi Package.ps1 kiểm tra sổ lệnh, 324 tổ hợp hiển thị, preset, mã băm và tệp ZIP. [Kế hoạch kiểm tra tiếp](../../tests/RC14/Forward.md).
