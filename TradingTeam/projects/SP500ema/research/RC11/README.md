# SP500ema 1.092 · RC11

[Kết quả](../../tests/RC11/Results.md) · [Báo cáo tương tác](../../tests/RC11/Report.html) · [Kỳ kiểm chứng](../../tests/RC11/Forward.md)

## Giả thuyết và cấu hình

Chỉ chạy Strategy Tester. Đối chứng Trace chạy lại RC10 Pause 1.091 với ghi nhật ký chi tiết. So khớp 5.408 bản ghi vị thế qua sáu kỳ theo mã, thời điểm mở, tín hiệu, chiều và net. Hai kỳ ngắn chồng lên kỳ liên tục, vì vậy số bản ghi này có lặp. Gate 1.090 lấy từ kết quả RC10 đã lưu.

Giữ InpRC2Rules = 89824259, InpRC7Rules = 7, InpRC8Rules = 3, InpRC9Rules = 7 và InpRC10Rules = 33. Các quy tắc dưới đây xét đúng tổ hợp tín hiệu có thể giao dịch, trước khi gửi yêu cầu. Dùng Ask tại thời điểm quyết định, EMA từ nến đã đóng, ATR từ nến trước đó. Không dùng giá khớp sau độ trễ để chọn lệnh.

| Cấu hình | InpRC11Rules | Điều kiện |
|---|---:|---|
| Late | 1 | Bỏ E01 BUY thuần khi Ask − EMA23 ≥ 0,80 ATR |
| Heat | 2 | Bỏ PB23+E04 BUY khi ATR/Ask ≥ 0,00060 và EMA200 tăng dưới 0,20 ATR trong 4 nến |
| Cap | 4 | Giới hạn SL E02 SELL thuần ở 8 ATR, giữ khoảng cách tính khối lượng ban đầu |
| Entry | 3 | Late và Heat |
| Joint | 7 | Entry và Cap |
| Soft | 15 | Joint với ngưỡng 0,85 ATR, 0,00065, 0,18 ATR và SL 9 ATR |
| Wide | 23 | Joint với ngưỡng 0,75 ATR, 0,00055, 0,22 ATR và SL 7 ATR |
| EntrySoft | 11 | Ngưỡng của Soft, giữ SL của Pause |
| EntryWide | 19 | Ngưỡng của Wide, giữ SL của Pause |

Hai biến thể cuối được thêm sau khi so sánh Joint với Entry trên dữ liệu 2026. Tất cả là nghiên cứu trên dữ liệu đã quan sát. Nhiều lần chọn ngưỡng trên cùng lịch sử có thể làm kết quả lạc quan.

## Đánh giá

- US500m M1, vốn 10.000 USD, đòn bẩy 1/100, 200 ms cố định, tối đa 10 vị thế độc lập. Mỗi lượt khởi động riêng. Ngày kết thúc trong Periods.csv là cận trên loại trừ. Dữ liệu tick thực có từ 01/01/2026. Năm 2024 và 2025 dùng tick mô phỏng từ M1. Nửa đầu 2024 có rất ít lệnh.
- Sàng lọc 2026 yêu cầu giữ ít nhất 95% của 2.480 lệnh, net vượt 2.043,74 USD, DD equity dưới 0,75%, tổng lỗ của lệnh mất từ 10 USD dưới 877,12 USD. Loại tháng 9 theo ngày mở thì net và PF đều phải tăng so với Pause. PF từng setup tính cả tín hiệu trùng phải từ 1,50 nếu xác định được. Setup thiếu lệnh lỗ được ghi riêng ở cột blank. Không suy ra đã đạt khi PF trống.
- Kỳ 2025 cần PF ≥ 1,3061 và net > 596,87 USD. Nửa cuối 2024 cần net dương. Kỳ chạy riêng 08–15/12/2026 cần PF ≥ 1,50. Báo cáo thêm 16–17/12 và 09/02–05/03 để thấy các kỳ yếu.
- Mục tiêu cao hơn là qua sàng lọc, PF 2026 ≥ 2,50 và net > 2.100 USD. Xếp theo PF 2026 trong nhóm đạt mục tiêu, rồi đến nhóm qua sàng lọc. Nếu cả hai trống, chỉ hiển thị cấu hình có PF cao nhất để phân tích.
- Tính PF bằng tổng lãi chia trị tuyệt đối tổng lỗ từ net từng vị thế. Ghép lệnh theo phút mở, đúng tổ hợp và chiều. Net của lệnh bị bỏ, lệnh mới và thay đổi trên lệnh giữ lại phải khớp toàn bộ chênh lệch.
- Dùng hợp các ngày có lệnh của mọi cấu hình. So sánh cửa sổ trượt 20 ngày và lấy mẫu lại 10.000 lần theo khối 5 hoặc 20 ngày liên tiếp, nối vòng cuối chuỗi, cùng chỉ số ngày giữa hai cấu hình, seed 9217. Phân vị 5 và 95 mô tả độ nhạy của lịch sử. Các cửa sổ trùng nhau. Việc lấy mẫu lại không loại bỏ thiên lệch chọn tham số.

## Tái lập trong dự án

Chạy từ thư mục SP500ema với công cụ MT5 của dự án và Node.js 24. Cần có dữ liệu RC10, tệp thực thi 1.090 và 1.091 cùng lịch sử tương ứng. Run.ps1 chỉ chạy các lượt còn thiếu trên Strategy Tester của terminal demo và cần giao diện khả dụng. Dùng bộ log riêng nếu chạy lại toàn bộ.

```powershell
./build/Build-Research.ps1 -Version 1.092 -Cases 427 -ExpertSource research/RC11/SP500ema.mq5 -ExecutionSource research/RC11/SP500emaExecution.mqh
./research/RC11/Matrix.ps1 -Matrix RC11-Base -Rules @{Trace=0}
./research/RC11/Matrix.ps1 -Matrix RC11-Rules
./research/RC11/Matrix.ps1 -Matrix RC11-Sensitivity -Rules ([ordered]@{EntrySoft=11;EntryWide=19})
./research/RC11/Run.ps1 -Matrix RC11-Base -Version 1.091
./research/RC11/Run.ps1 -Matrix RC11-Rules
./research/RC11/Run.ps1 -Matrix RC11-Sensitivity
```

Truyền đường dẫn nhật ký Tester dạng UTF-16LE theo thứ tự thời gian vào audit.mjs. RC11_START là vị trí byte bắt đầu trong tệp đầu tiên, mặc định 0. Các lệnh tiếp theo dùng dữ liệu đã giải mã.

```powershell
node research/RC11/audit.mjs $journal
foreach ($step in 'windows','contribution','blocks','compare','robustness','stress','results','report') {
    node "research/RC11/$step.mjs"
    if ($LASTEXITCODE -ne 0) { throw $step }
}
./research/RC11/Package.ps1
```
