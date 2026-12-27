# SP500ema — PF của SWEEP và net E01 thuần

Đối chứng là preset v1.045 với TP SWEEP Sell `7 ATR`. MT5 Strategy Tester chạy `US500m M1` bằng tick thật, độ trễ `200 ms`, trần `10` vị thế độc lập và quản lý SL, TP, trailing theo ticket. Kỳ liên tục 01/01–07/12/2026 có `292` ngày, `6.194` vị thế đóng, net `+1.384,39 USD` và PF `1,1972`. Sàn số lệnh của vòng này là `6.194`. [Đối chứng](./PF_Durability_Research_v1.045.md)

## Chẩn đoán và cách thử

- Hạ TP SWEEP Sell xuống `6,5 ATR` ở vòng trước đạt PF `1,2020`, nhưng net E01 thuần còn `−1,67 USD`. E01 Buy thuần lỗ `7,55 USD` và E01 Sell thuần lãi `5,88 USD` trong cấu hình này.
- E01 Buy thuần lỗ `23,57 USD` trong 20:00–24:00 và `13,60 USD` trong 16:00–20:00 giờ server. E01 Sell thuần lỗ `64,55 USD` trong 00:00–04:00 và `18,71 USD` trong 12:00–16:00. Dùng các khoảng giờ này để thử giảm ngân sách ở bước vào lệnh. Khi đối chiếu số lệnh, dùng lượt chạy liên tục vì làm tròn khối lượng và vốn đang sử dụng có thể làm số khớp thay đổi.
- v1.046 thử giảm khối lượng của E01 Buy thuần khi thân tăng của nến tín hiệu dưới ngưỡng ATR. Nếu mức giảm đưa lệnh xuống dưới lot tối thiểu, chỉ dùng lot tối thiểu khi ngân sách SL sau tất cả giới hạn khác còn đủ. Các tham số mặc định giữ hiệu lực như preset cũ. Bộ kiểm thử bao phủ ngưỡng thân nến, cách làm tròn và trường hợp ngân sách gốc thiếu cho lot tối thiểu.

## Kết quả sàng lọc v1.045

| Thay đổi | Lệnh đóng | Net (USD) | PF | Net E01 thuần (USD) |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng TP `7 ATR` | 6.194 | +1.384,39 | 1,1972 | +2,92 |
| TP `6,5 ATR` | 6.197 | +1.415,40 | 1,2020 | −1,67 |
| TP `6,75 ATR` | 6.198 | +1.428,46 | 1,2039 | −1,96 |
| TP `6,5 ATR`, thêm giảm ngân sách Buy lúc 20:00–24:00 | 6.187 | +1.415,93 | 1,2020 | −6,54 |
| TP `6,5 ATR`, thêm giảm ngân sách Buy lúc 16:00–24:00 | 6.191 | +1.374,17 | 1,1955 | +0,27 |

Giảm ngân sách Buy hoặc Sell bằng khung giờ rộng làm một số lượt giảm số lệnh và làm E04 thuần chuyển âm. Các biến thể này được kiểm tra lại bằng quy tắc thân nến hẹp hơn và thử TP `6,75 ATR` phối hợp. [CSV các lượt chạy](./PF_Recovery_Runs.csv)

## Kết quả phối hợp v1.046

| Biến thể | Lệnh đóng | Net (USD) | PF | Net E01 thuần (USD) |
| --- | ---: | ---: | ---: | ---: |
| Tái lập preset cũ trên v1.046 | 6.194 | +1.384,39 | 1,1972 | +2,92 |
| TP `6,75 ATR`, thân E01 Buy dưới `0,30 ATR` dùng hệ số `0,85` | 6.199 | +1.426,00 | 1,2036 | −0,58 |
| TP `6,75 ATR`, thân E01 Buy dưới `0,20 ATR` dùng hệ số `0,75` | 6.195 | +1.393,24 | 1,1984 | +2,61 |
| TP `6,875 ATR` | 6.198 | +1.435,09 | 1,2048 | −2,23 |

Cấu hình `RecoverTP675Body20` tăng `1` lệnh và `8,85 USD` net, đạt `21,2158` lệnh/ngày, win rate `88,0549%` và drawdown equity `2,4005%` so với `2,3827%` ở đối chứng. Chọn cấu hình này vì PF tăng và cả 10 nhóm theo cờ setup cùng các nhóm có lệnh thuần đều net dương. Trong riêng E01 thuần, Buy giảm lỗ từ `−7,55` còn `−5,18 USD` và Sell giảm lãi từ `+10,47` còn `+7,79 USD`. Tính cả lệnh kết hợp, nhóm có cờ E01 Sell còn âm `8,57 USD`. SWEEP tăng net từ `930,68` lên `944,61 USD`. Journal ghi đỉnh `5` vị thế mở cùng lúc, có lúc mở cả hai chiều và `18.925` lần cập nhật trailing theo ticket. [Preset v1.046](./SP500ema-PF-Recovery.set) · [CSV theo setup](./PF_Recovery_Lanes.csv)

| Kỳ chạy riêng của v1.046 | Lệnh đóng | Lệnh/ngày | Net (USD) | PF |
| --- | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.397 | 16,3317 | +618,34 | 1,2258 |
| 01/09–07/12/2026 | 2.751 | 32,7500 | +716,81 | 1,1757 |

So với hai lượt riêng của đối chứng, kỳ đầu có thêm `3` lệnh và giảm `3,85 USD` net. Kỳ cuối có thêm `5` lệnh và tăng `8,84 USD` net.

Lượt liên tục có `191/292` ngày đạt ít nhất 10 lệnh. Net còn `+1.339,78 USD` nếu bỏ lệnh thắng lớn nhất.

## Kiểm tra lại kỳ 10–11/12

| Trạng thái | v1.045 — lệnh · net · PF | v1.046 — lệnh · net · PF |
| --- | --- | --- |
| Khởi tạo mới ngày 10/12 | 122 · +25,38 USD · 1,1426 | 122 · +25,38 USD · 1,1426 |
| Giữ trạng thái từ 01/12 | 120 · +33,84 USD · 1,2038 | 120 · +33,72 USD · 1,2031 |

Tính cả 01–11/12, hai cấu hình đều có `416` lệnh. Net của v1.046 lỗ `11,16 USD`, nặng hơn đối chứng `1,90 USD`. E01 Sell thuần ở phần lệnh mở 10–11/12 vẫn âm `−15,64 USD` khi khởi tạo mới và `−14,92 USD` khi giữ trạng thái. Ngày 10/12 ghi `0` quyết định bị chặn bởi giới hạn lỗ ngày. Tester đồng bộ tick đến 11/12. Dữ liệu tháng 12 đã dùng để chẩn đoán, nên xác nhận ngoài mẫu và mục tiêu PF `1,50` vẫn còn mở. [CSV kỳ chẩn đoán](./PF_Recovery_Stress.csv)

## Kiểm chứng

Đối chiếu Journal của `25` lượt Strategy Tester và `124.773` lượt đóng vị thế. EA và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. Bộ kiểm thử đạt `171/171`. Preset đủ `142` đầu vào và đã nạp ở `200 ms`. SHA-256 của preset là `3AE2C7DF89B19DAEA6527E19DAB37751312249BCE8A723837AD66BD5A1D1DB8B`. SHA-256 của EX5 là `471AE8F490BC6F4F874BC03182C9969843481BF8AF55F03CCFF97DC6D020658F`.
