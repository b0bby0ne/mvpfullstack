# SP500ema — Kiểm thử nhanh mục tiêu PF 1,50

Kỳ chính là 01/01–07/12/2026, gồm 292 ngày giao dịch trên `US500m M1`, tick thật, độ trễ cố định `200 ms` và tối đa 10 vị thế độc lập. Preset đang nạp trước vòng này đạt 6.919 lệnh, PF `1,2126`, net `+1.493,19 USD`. Preset nghiên cứu trước vòng có mọi nhóm dương đạt 6.855 lệnh, PF `1,2543`, net `+1.648,50 USD`.

Preset PF `1,2543` có lãi gộp `8.130,23 USD` và lỗ gộp `6.481,73 USD`. Để đạt PF `1,50` với mức lãi gộp này, cần giảm tổng lỗ `1.061,58 USD`.

## Sàng lọc 01/10–07/12/2026

| Điều chỉnh | Số lệnh | PF | Net (USD) |
| --- | ---: | ---: | ---: |
| Đối chứng nghiên cứu | 2.327 | 1,3101 | +845,20 |
| Thân nến SWEEP tối thiểu 0,25 ATR | 2.181 | 1,3295 | +689,64 |
| Giảm lot ưu tiên của PB23, E01 và E04 còn 10% | 2.776 | 1,2652 | +736,18 |
| SL SWEEP Sell theo đỉnh nến quét, đệm 0,25 ATR | 2.535 | 1,1210 | +341,12 |
| Dùng setup dự phòng khi SWEEP bị chặn theo giờ | 2.399 | 1,3164 | +870,74 |
| Bỏ SWEEP Buy trong giờ 00–03 máy chủ và xét setup dự phòng | 2.274 | 1,3637 | +913,78 |

Nhánh dự phòng mới chỉ được xét khi spread tuyệt đối nằm dưới ngưỡng hiện có và không có hướng SWEEP nào thỏa điều kiện giờ. Lượt xác nhận cũng thử thêm E02 Sell khi nến đầu ở trên cả hai EMA, nến kế đóng giữa hai EMA và nến cuối giảm mạnh qua EMA200. Các ngưỡng này dùng nến đã đóng. Hai cấu hình chỉ dùng nhóm tín hiệu chính được chạy chẩn đoán để đo tác động lên tần suất.

## Xác nhận trên 292 ngày

| Cấu hình | Lệnh | PF | Net (USD) |
| --- | ---: | ---: | ---: |
| Chặn SWEEP Buy đầu phiên và giảm các giờ SWEEP Sell có PF thấp | 6.759 | 1,2959 | +1.623,88 |
| Chặn SWEEP Buy đầu phiên, dùng nhánh dự phòng | 6.862 | 1,2827 | +1.767,77 |
| Giữ các giờ SWEEP của preset nghiên cứu, dùng dự phòng khi SWEEP bị chặn theo giờ | 6.959 | 1,2486 | +1.622,44 |
| Thêm E02 Sell qua vùng giữa hai EMA, thân nến xác nhận tối thiểu 0,60 ATR | 6.890 | 1,2723 | +1.713,58 |
| Bổ sung E07 vào nhánh dự phòng khi đã chặn SWEEP Buy đầu phiên | 6.930 | 1,2466 | +1.618,42 |
| Cùng điều chỉnh giờ Buy và thêm E07 trực tiếp trên preset đang nạp | 6.939 | 1,2086 | +1.476,03 |
| Chẩn đoán chỉ bật SWEEP, E02, E07 | 1.602 | 1,2548 | +1.172,81 |
| Chẩn đoán thêm PB23 vào nhóm trên | 6.591 | 1,2002 | +1.131,68 |

Phương án chỉ lọc lấy SWEEP, E02 và E07 còn 5,49 lệnh/ngày. Trên mẫu này, tập trung vào ba setup không đưa PF lên 1,50 và giảm tần suất xuống dưới 10 lệnh/ngày.

## Đối chiếu kỳ riêng và preset

| Cấu hình | Net 07–12/2025 | Net 01–14/12/2026 | Net 14/12/2026 |
| --- | ---: | ---: | ---: |
| Preset v1.065 đang nạp | −143,39 USD | +175,93 USD | +15,22 USD |
| Dự phòng khi SWEEP bị chặn theo giờ, 6.959 lệnh kỳ chính | −225,94 USD | +133,57 USD | −12,00 USD |
| Bổ sung E07 sau khi chặn SWEEP Buy đầu phiên, 6.930 lệnh kỳ chính | −225,30 USD | +119,90 USD | −21,82 USD |

Preset `1,2959` đạt 23,15 lệnh/ngày, win rate `83,21%`, drawdown equity `1,59%` và đỉnh `8/10` vị thế đồng thời. Tổng số lệnh thấp hơn preset đang nạp 160 lệnh. Preset `1,2486` tăng 40 lệnh và giữ net dương cho mọi nhóm có lệnh trên kỳ chính. Kết quả của nó thấp hơn preset v1.065 ở kỳ riêng năm 2025 và phiên 14/12. Vòng này giữ v1.065 trong Strategy Tester. Mốc PF `1,50` vẫn chưa đạt.

Đã đối chiếu 47 lượt với Journal và kiểm tra 216 đầu vào của mỗi preset xuất từ lượt chạy 292 ngày tương ứng. Build v1.068 biên dịch với 0 lỗi, 0 cảnh báo và qua 182/182 ca kiểm thử tín hiệu.

[Preset PF cao nhất](./SP500ema-PF-150-Fast-Highest.set) · [Preset PF cao nhất giữ số lệnh](./SP500ema-PF-150-Fast-Research.set) · [Các lượt chạy](./PF_150_Fast_Runs.csv) · [Số liệu theo setup](./PF_150_Fast_Lanes.csv)
