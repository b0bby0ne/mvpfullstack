# SP500ema 1.094 · RC13

[Kết quả](../../tests/RC13/Results.md) · [So sánh](../../tests/RC13/Report.html) · [Ngày giữ riêng](../../tests/RC13/Day/Review.md) · [Kỳ kiểm chứng](../../tests/RC13/Forward.md)

## Phạm vi

RC13 kế thừa RC12 Soft. Không thay đổi cơ chế tính khối lượng, giới hạn 10 vị thế hay trailing stop độc lập. Chỉ chạy trong Strategy Tester trên US500m M1, vốn 10.000 USD, đòn bẩy 1/100, độ trễ cố định 200 ms. Mỗi lần thử khởi động riêng. Dữ liệu 2026 dùng chế độ tick thực. Trước 01/01/2026 MT5 sinh tick từ M1. Nửa đầu 2024 có rất ít giao dịch.

Trace là bản 1.093 Soft có thêm ghi nhật ký. Kiểm tra sáu kỳ đầu với sổ lệnh đã lưu của RC12. Khi terminal khởi động lại, chạy lại cùng sáu kỳ trên cùng phiên với RC13, so khớp đầu vào, mã lệnh, ngày giờ, tín hiệu, chiều và ghi chênh lệch net. Dùng đối chứng mới cho bảng xếp hạng. Full lấy từ dữ liệu RC12 đã lưu. Xem [đối chiếu](../../tests/RC13/Replay.md).

## Quy tắc

Giữ các giá trị InpRC2Rules = 89824259, InpRC7Rules = 7, InpRC8Rules = 3, InpRC9Rules = 7, InpRC10Rules = 33, InpRC11Rules = 3, InpRC12Rules = 15. InpRC13Rules mặc định 0. Chỉ tác động lên tín hiệu thuần sau lọc, giữ nguyên quy tắc cũ cho các tổ hợp.

| Tên | InpRC13Rules | Mục đích |
|---|---:|---|
| Snap | 1 | Thoát sớm E04 BUY nếu đột ngột đảo chiều sau một phút |
| Band | 2 | Lọc E03 khi spread lớn và giá đã vượt EMA23 theo chiều vào lệnh |
| Pull | 8 | Lọc PB23 SELL khi giá đi xa EMA23 mà EMA200 giảm chậm |
| Sweep | 4 | Tránh SWEEP SELL dưới EMA23 khi biến động cao |
| Core | 11 | Snap, Band, Pull |
| Blend | 15 | Core và Sweep |
| Ease | 31 | Bốn quy tắc, ít can thiệp hơn |
| Firm | 47 | Bốn quy tắc, can thiệp nhiều hơn |

| Ngưỡng | Ease | Chuẩn | Firm |
|---|---:|---:|---:|
| Snap, giá mở cao hơn EMA23 từ mức này theo ATR | 2,75 | 2,50 | 2,25 |
| Snap, khoảng lỗ tối thiểu theo ATR | 1,50 | 1,25 | 1,00 |
| Band, spread tối thiểu theo ATR | 0,15 | 0,125 | 0,10 |
| Pull, EMA23 trừ Bid tối thiểu theo ATR | 1,00 | 0,75 | 0,50 |
| Pull, EMA200 giảm dưới mức này trong 4 nến theo ATR | 0,08 | 0,10 | 0,12 |
| Sweep, ATR chia Bid tối thiểu | 0,0009 | 0,0008 | 0,0007 |

Band dùng Ask cho BUY và Bid cho SELL. Các bộ lọc vào lệnh chỉ dùng báo giá trước khi gửi yêu cầu và các nến đã đóng. ATR lấy từ nến trước nến tín hiệu. Snap xét theo ticket khi sang nến M1, tuổi lệnh từ 60 tới dưới 120 giây và mức đi thuận lớn nhất dưới 1 ATR. Yêu cầu hai nến liền nhau, đúng nến mở lệnh và EMA23 của nến tín hiệu. Không chờ dữ liệu tương lai để xác định điểm vào.

## Xếp hạng và kiểm chứng

- Yêu cầu net 2026 cao hơn đối chứng, giữ ít nhất 95% số lệnh, DD equity dưới 0,75% và giảm tổng lỗ ở nhóm mất từ 10 USD. Bỏ tháng 9 theo ngày mở, net và PF đều phải tăng. Từng setup tính cả tín hiệu trùng cần PF từ 1,50 nếu xác định được. PF trống khi thiếu lệnh lỗ. Các setup ít lệnh cần xem riêng số mẫu.
- Yêu cầu net 2025 cao hơn, PF 2025 không thấp hơn đối chứng. Nửa cuối 2024 net dương. Kỳ chạy riêng 08–15/12 có PF từ 1,50. Không cộng hai lượt tháng 12 vào kỳ liên tục vì chồng lấn.
- Chọn PF 2026 cao nhất trong nhóm qua sàng lọc đồng thời đạt PF ≥ 2,60 và net > 2.135,67 USD, sau đó đến nhóm qua sàng lọc. Nếu cả hai trống chỉ hiển thị cấu hình dẫn đầu để nghiên cứu.
- Giữ ngày 18/12 ngoài xếp hạng. Lưu bản chọn trước khi chạy thêm hai lượt riêng trên ngày này. Kỳ dài hơn từ 19/12 mới có kế hoạch. Bộ quy tắc hình thành sau khi xem dữ liệu các năm 2025 và 2026 đến 17/12 nên kết quả có thể lạc quan.
- PF lấy tổng lãi chia trị tuyệt đối tổng lỗ theo net từng vị thế. Ghép theo phút mở, chiều và đúng tổ hợp. Chi phí bổ sung 0,01 đến 0,10 USD trừ trên từng vị thế đóng, giữ nguyên giao dịch rồi tính lại PF. Đây là phép thử giả định.
- So sánh theo ngày mở. Dùng hợp các ngày có lệnh, cửa sổ trượt 20 ngày, 10.000 mẫu ghép cặp theo khối 5 hoặc 20 ngày, nối vòng, seed 9417. Lệnh/ngày dùng số ngày hợp lệ do Tester báo. So riêng tháng 1–10, tháng 11–12 và loại các ngày đóng góp lớn. Những phép tính này dùng lại sổ giao dịch. Các cửa sổ chồng lấn, không độc lập.

## Tái lập trong dự án

Chạy từ thư mục SP500ema với Node.js 24, công cụ MT5 của dự án và các báo cáo RC11, RC12. Cần bản 1.093 và 1.094 trong thư mục Experts của Tester. Run.ps1 bỏ qua các lượt đã có log. Dùng bộ log mới khi tái lập từ đầu. Các cận trên trong Periods.csv đều loại trừ.

```powershell
./build/Build-Research.ps1 -Version 1.094 -Cases 508 -ExpertSource research/RC13/SP500ema.mq5 -ExecutionSource research/RC13/SP500emaExecution.mqh
./research/RC13/Matrix.ps1 -Matrix RC13-Base -Rules @{Trace=0}
./research/RC13/Matrix.ps1
./research/RC13/Run.ps1 -Matrix RC13-Base -Version 1.093
./research/RC13/Run.ps1 -Matrix RC13-Rules
./research/RC13/Replay.ps1
```

Truyền nhật ký UTF-16LE theo thứ tự thời gian. RC13_START là vị trí byte trong nhật ký đầu tiên, mặc định 0. Chế độ mặc định kiểm tra với bản lưu, --replay dùng đối chứng chạy lại, --day chỉ đọc ngày giữ riêng.

```powershell
node research/RC13/audit.mjs @journals
node research/RC13/audit.mjs --replay @journals
foreach ($step in 'windows','contribution','blocks','compare','robustness','stress','sensitivity','results','report') {
    node "research/RC13/$step.mjs"
    if ($LASTEXITCODE -ne 0) { throw $step }
}
./research/RC13/Day.ps1
node research/RC13/audit.mjs --day @journals
node research/RC13/review.mjs
./research/RC13/Package.ps1
```
