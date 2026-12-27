# SP500ema — E03 và E06

Kỳ chính chạy trên US500m M1 từ 01/01 đến hết 07/12/2026, gồm 292 ngày giao dịch. Tester dùng tick thật, độ trễ cố định 200 ms và tối đa 10 vị thế độc lập. Kết quả mỗi setup tính mọi vị thế mang tín hiệu của setup đó, kể cả vị thế trùng tín hiệu. PF toàn EA tính mỗi vị thế đúng một lần.

| Đối chứng v1.072 | Lệnh | PF | Lãi ròng (USD) |
| --- | ---: | ---: | ---: |
| E03 | 10 | 0,2898 | −17,06 |
| E06 | 110 | 0,7853 | −26,89 |
| Toàn EA | 6.497 | 1,5358 | +2.005,07 |

Hai lệnh Buy trùng E03 và E06 tại 16h và 17h giờ máy chủ tạo toàn bộ lỗ gộp 24,02 USD của E03. E06 lỗ ròng 39,03 USD ở giờ 17h và 18,58 USD ở giờ 23h. Lượt thử stop theo ATR và thoát khi nến phá EMA200 cải thiện một số cấu hình của E03. Lượt chỉ dời stop về hòa vốn tại 0,70 ATR đưa E06 lên PF 1,4753 với 115 lệnh.

Khi tinh chỉnh theo giờ máy chủ, loại E03 ở 16h–17h và E06 ở 16h, 17h, 23h đã cho E06 PF 1,9820 trên 80 lệnh, net +36,08 USD. E03 có 7 lệnh và net +6,26 USD, với lỗ gộp bằng 0. PF toàn EA đạt 1,5717 trên 6.519 lệnh và net +2.102,89 USD. Kích thước mẫu của E03 cần được lưu ý vì PF chưa có mẫu số dương ở lượt này.

## Cấu hình v1.075 trước khi thêm thoát theo EMA200

E03 được thử thêm trên nhánh spread thấp. Tín hiệu cần đóng vượt đỉnh hoặc đáy của nến trước ít nhất 0,12 ATR, trong giờ máy chủ 12h–15h hoặc 19h–23h. Stop của lệnh có E03 được giới hạn ở 2 ATR và khối lượng vẫn tính với khoảng stop tham chiếu ban đầu. Lệnh có E06 được phép vào mọi giờ ngoài 17h và 23h. Hai setup dời stop về giá vào lệnh sau khi đi thuận 0,70 ATR.

| Kỳ chính | Lệnh | Lãi gộp (USD) | Lỗ gộp (USD) | PF | Lãi ròng (USD) |
| --- | ---: | ---: | ---: | ---: | ---: |
| E03 | 16 | 8,40 | 4,93 | 1,7039 | +3,47 |
| E06 | 102 | 59,70 | 19,18 | 3,1126 | +40,52 |
| Toàn EA | 6.556 | 5.752,07 | 3.679,22 | 1,5634 | +2.072,85 |

So với v1.072, tổng số lệnh tăng 59 và lãi ròng tăng 67,78 USD. Khi mở rộng E03 thêm các giờ 6h–11h, mẫu E03 tăng lên 25 lệnh nhưng PF giảm còn 1,1455.

## Preset đã nạp vào Strategy Tester

Preset cuối bổ sung thoát riêng cho lệnh mang tín hiệu E03 khi một nến M1 đóng qua EMA200 ít nhất 0,25 ATR về phía bất lợi và giá hiện tại cách điểm vào ít nhất 0,65 ATR theo hướng bất lợi. Quy tắc áp dụng cho cả lệnh E03 trùng setup. Lỗ gộp E03 giảm 0,84 USD trên cùng 16 lệnh. Hai biến thể siết thêm điều kiện phá nến hoặc giảm stop xuống 1,50 ATR cho PF E03 lần lượt là 1,6373 và 0,9650.

| Kỳ chính | Lệnh | Lãi gộp (USD) | Lỗ gộp (USD) | PF | Lãi ròng (USD) |
| --- | ---: | ---: | ---: | ---: | ---: |
| E03 | 16 | 8,40 | 4,09 | 2,0538 | +4,31 |
| E06 | 102 | 59,70 | 19,18 | 3,1126 | +40,52 |
| Toàn EA | 6.557 | 5.752,30 | 3.678,51 | 1,5638 | +2.073,79 |

### Kiểm tra ngoài kỳ tinh chỉnh của preset cuối

| Kỳ chạy | Setup | Lệnh | PF | Lãi ròng (USD) |
| --- | --- | ---: | ---: | ---: |
| Nửa đầu 2025 | E03 | 3 | 0,1524 | −1,78 |
| Nửa đầu 2025 | E06 | 125 | 0,8150 | −19,10 |
| Nửa đầu 2025 | Toàn EA | 3.131 | 0,9026 | −256,93 |
| Nửa cuối 2025 | E03 | 5 | 0,6370 | −0,49 |
| Nửa cuối 2025 | E06 | 64 | 2,2250 | +27,77 |
| Nửa cuối 2025 | Toàn EA | 2.294 | 0,9124 | −156,71 |
| 08–15/12/2026 | Toàn EA | 355 | 0,8526 | −43,21 |

Kỳ 08–15/12 không phát sinh lệnh E03 hoặc E06. Cả ba kỳ ngoài mẫu cho cùng kết quả trước và sau khi thêm thoát E03 theo EMA200. Tổng hợp từ Journal khớp lãi, lỗ và số lệnh của Strategy Tester. Vòng này có 25 cấu hình với kết quả trên kỳ chính. Bản v1.075 biên dịch 0 lỗi, 0 cảnh báo và qua 182 kiểm thử tín hiệu.

- [Preset MT5](./SP500ema-PF-150-Pair.set).
- [Số liệu theo lượt chạy](./PF_150_Pair_Runs.csv) và [chi tiết theo setup, chiều giao dịch](./PF_150_Pair_Lanes.csv).
