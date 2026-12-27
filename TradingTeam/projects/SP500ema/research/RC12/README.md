# SP500ema 1.093 · RC12

[Kết quả](../../tests/RC12/Results.md) · [Báo cáo tương tác](../../tests/RC12/Report.html) · [Kiểm chứng](../../tests/RC12/Forward.md)

## Mục tiêu và dữ liệu

Kiểm tra khả năng cải thiện E04 BUY thuần và đúng tổ hợp PB23+E04 SELL. Trong RC11 cả hai đều âm năm 2025 và dương năm 2026. Dùng 1.092 Entry làm đối chứng chính, chạy lại với ghi nhật ký chi tiết dưới tên Trace. Đối chiếu 5.340 bản ghi qua sáu lượt bằng mã, ngày giờ, tổ hợp, chiều và net. Hai kỳ tháng 12 chồng lấn kỳ liên tục. Không cộng các kỳ này vào kết quả năm.

US500m M1, vốn Tester 10.000 USD, đòn bẩy 1/100, độ trễ cố định 200 ms, tối đa 10 vị thế độc lập. Không thay đổi khối lượng theo quy tắc mới. Giữ trailing stop và quản lý riêng từng ticket. Mỗi lượt khởi động lại EA. Năm 2026 dùng chế độ tick thực đến hết 17/12 theo máy chủ. Trước 01/01/2026, MT5 sinh tick từ M1. Nửa đầu 2024 chỉ có 4 lệnh.

## Quy tắc

Giữ InpRC2Rules = 89824259, InpRC7Rules = 7, InpRC8Rules = 3, InpRC9Rules = 7, InpRC10Rules = 33 và InpRC11Rules = 3. Đầu vào mới InpRC12Rules mặc định 0. Chỉ áp dụng trên đúng tổ hợp có thể giao dịch sau các bước lọc cũ.

| Tên | Giá trị | Thay đổi |
|---|---:|---|
| Brake | 1 | Thoát sớm khi E04 BUY đi ngược mạnh sau 3 phút |
| Sell | 2 | Loại PB23+E04 SELL khi spread cao và EMA200 giảm chậm |
| Cost | 4 | Loại E04 BUY khi spread cao và EMA200 tăng chậm |
| Filter | 6 | Sell và Cost |
| Full | 7 | Filter và Brake |
| Soft | 15 | Giữ ba quy tắc, ít can thiệp hơn |
| Wide | 23 | Giữ ba quy tắc, can thiệp nhiều hơn |

| Tham số theo ATR | Soft | Chuẩn | Wide |
|---|---:|---:|---:|
| Spread E04 BUY tối thiểu để loại | 0,35 | 0,34 | 0,33 |
| Spread PB23+E04 SELL tối thiểu để loại | 0,225 | 0,20 | 0,175 |
| Mức dịch chuyển EMA200 tối thiểu để giữ lệnh | 0,10 | 0,125 | 0,15 |
| Khoảng lỗ tối thiểu để thoát sớm | 3,5 | 3,0 | 2,5 |

- Kiểm tra Ask trừ Bid trước yêu cầu, ATR của nến trước nến tín hiệu và độ dịch chuyển EMA200 qua 4 nến đã đóng, đổi dấu đối với SELL. Chỉ loại khi đồng thời spread bằng hoặc vượt ngưỡng và mức dịch chuyển theo chiều vào lệnh dưới ngưỡng.
- Khi sang nến M1 mới, chỉ xét vị thế E04 BUY đã giữ từ 180 đến dưới 240 giây. Thoát theo ticket nếu khoảng cách giá mở tới Bid đạt ngưỡng lỗ và mức đi thuận lớn nhất từ lúc mở dưới 1,25 ATR tín hiệu. Không hồi tố nếu không có tick trong khoảng kiểm tra.
- Hành vi được kiểm thử riêng ở các biên thời gian, giá, chiều và tổ hợp. Số lệnh đóng bằng Brake được đối chiếu theo nhật ký máy chủ. Cột brakeSeconds lấy thời điểm ghi nhận đóng trừ thời gian mở, có thể khác thời điểm ra quyết định do độ trễ.

## Lựa chọn và độ nhạy

Sàng lọc 2026 yêu cầu giữ ít nhất 95% của 2.460 lệnh, net trên 2.082,40 USD, drawdown equity dưới 0,75%, tổng lỗ của lệnh mất từ 10 USD dưới 848,86 USD. Bỏ tháng 9 theo ngày mở, PF và net cùng vượt Entry. Từng setup tính cả tín hiệu trùng cần PF ≥ 1,50 nếu xác định được. Cột blank ghi các setup không xác định được PF. Cần kiểm tra thêm nhóm tín hiệu thuần và từng chiều trước khi kết luận cho từng setup.

Năm 2025 yêu cầu PF ≥ 1,3277 và net trên 625,96 USD. Nửa cuối 2024 cần net dương. Kỳ chạy riêng 08–15/12/2026 cần PF ≥ 1,50. Kỳ 16–17/12 và giai đoạn 09/02–05/03 dùng để nhận biết điểm yếu. Mục tiêu của vòng là qua sàng lọc, PF 2026 ≥ 2,50 và net trên 2.100 USD. Chọn PF cao nhất trong nhóm đạt mục tiêu, kế đến nhóm qua sàng lọc. Nếu cả hai nhóm trống, chỉ phân tích cấu hình có PF cao nhất.

Tính PF từ tổng lãi và trị tuyệt đối tổng lỗ theo net từng vị thế, làm tròn tiền đến cent. Ghép theo phút mở, đúng chiều và tổ hợp. Khác biệt giữa hai lượt gồm thay đổi trên lệnh giữ lại, lệnh biến mất và lệnh mới. Không quy toàn bộ chênh lệch cho số lệnh bị lọc.

1. Dùng hợp các ngày có lệnh, cửa sổ trượt 20 ngày và 10.000 mẫu ghép cặp theo khối 5 hoặc 20 ngày, lấy mẫu nối vòng, seed 9317. Đếm lệnh/ngày theo số ngày hợp lệ do Tester báo. Hai mẫu ngày khác nhau.
2. Loại ở cả ba sổ những ngày đóng góp nhiều nhất cho chênh lệch giữa RC11 và RC10, giữa RC12 và RC11, rồi hợp hai nhóm. Không chạy lại EA khi loại ngày. Đo thêm độ nhạy với chi phí tăng giả định trên mỗi vị thế đóng, giữ nguyên giá khớp và khối lượng.
3. Đối chiếu các kỳ yếu nhất trên cùng ngày. EntrySoft và Pause lấy từ báo cáo đã lưu của RC11 và RC10. Các cửa sổ chồng lấn và các phép thử độ nhạy không phải forward độc lập. Tham số được phát triển trên chính hai năm này nên kết quả có thể lạc quan.

## Tái lập trong dự án

Cần Node.js 24, các báo cáo RC10 và RC11, dữ liệu MT5 tương ứng và bộ công cụ Tester của dự án. Chạy từ thư mục SP500ema. Chỉ chạy bản nghiên cứu trong Strategy Tester. Run.ps1 bỏ qua các lượt đã có kết quả. Dùng bộ log riêng nếu cần chạy lại toàn bộ.

```powershell
./build/Build-Research.ps1 -Version 1.093 -Cases 465 -ExpertSource research/RC12/SP500ema.mq5 -ExecutionSource research/RC12/SP500emaExecution.mqh
./research/RC12/Matrix.ps1 -Matrix RC12-Base -Rules @{Trace=0}
./research/RC12/Matrix.ps1 -Matrix RC12-Rules
./research/RC12/Run.ps1 -Matrix RC12-Base -Version 1.092
./research/RC12/Run.ps1 -Matrix RC12-Rules
```

Trước khi chạy cần có hai bản EA trong thư mục Experts của terminal Tester. Dùng nhật ký Tester UTF-16LE cùng lúc với bộ log ở build. Biến RC12_START tùy chọn chỉ vị trí byte bắt đầu trong nhật ký đầu tiên. Mỗi dòng Periods.csv dùng cận trên loại trừ.

```powershell
node research/RC12/audit.mjs $journal
foreach ($step in 'windows','contribution','blocks','compare','robustness','stress','sensitivity','results','report') {
    node "research/RC12/$step.mjs"
    if ($LASTEXITCODE -ne 0) { throw $step }
}
./research/RC12/Package.ps1
```
