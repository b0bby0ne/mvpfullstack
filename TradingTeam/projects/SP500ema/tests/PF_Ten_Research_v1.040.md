# SP500ema — Tối đa 10 vị thế độc lập và cải thiện PF

EA giới hạn tối đa `10` vị thế độc lập theo symbol và magic trong Strategy Tester hedging. Các vị thế có SL, TP và trailing riêng theo ticket. Trần SL tổng là `0,25%` equity và trần lỗ đã thực hiện trong ngày là `1%`. Backtest dùng `US500m M1`, tick thật `Exness-MT5Trial7`, độ trễ cố định `200 ms`, vốn mô phỏng `10.000 USD` và đòn bẩy `1:100`. Kỳ liên tục từ 01/01 đến 07/12/2026 có `292` ngày đủ dữ liệu. [Đặc tả](../docs/Tester_Spec_v0.1.md)

## Đối chứng và Journal theo ticket

Tăng giới hạn từ `4` lên `10` với các tham số khác của preset `1.037` cho `5.940` lệnh, `20,3425` lệnh/ngày, net `+834,34 USD`, PF `1,1090` và drawdown equity `4,1901%`. Số vị thế đồng thời cao nhất là `5`. Bản `1.038` bật ghi đường đi giá tái lập đúng các chỉ số của lượt đối chứng và ghi đủ `5.940` vị thế theo ID. [Preset đối chứng 4 vị thế](./SP500ema-PF-Independent.set) · [Dữ liệu theo ticket](./PF_Ten_Ticket_Paths.csv)

- PB23 Sell thuần có `319` lệnh giữ từ hai giờ trở lên, net `−1.104,91 USD`. Các vị thế PB23 Sell mở lúc chỉ có một vị thế được Journal quan sát cho net `+188,93 USD`. Khi tại lần quan sát đầu đã có từ hai vị thế, tổng net của nhóm là `−103,91 USD`.
- SWEEP Buy từ 16:00 đến 20:00 giờ server có `204` lệnh và net `−107,84 USD`. SWEEP Buy và Sell cùng có nhóm thoát trong 15 phút đầu dương, trong khi nhóm giữ từ 15 phút trở lên âm trên đối chứng.
- Các phép thử thoát PB23 Sell sau `6`, `12` và `24` phút với MFE dưới `0,07R` đều giảm chất lượng toàn EA. Lượt `6` phút có `1.135` lần đóng thành công, net EA còn `+168,31 USD`, PF `1,0184`.

## Kết quả thử từng thay đổi

| Cấu hình | Lệnh đóng | Net (USD) | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng 10 vị thế | 5.940 | +834,34 | 1,1090 | 4,1901% |
| PB23 Sell còn 75% ngân sách khi đã có vị thế | 6.010 | +866,69 | 1,1127 | 3,3166% |
| Trailing SWEEP `1,50 / 1,20 ATR` | 5.902 | +926,00 | 1,1159 | 3,3768% |
| SWEEP yêu cầu thân nến `0,25 ATR` | 5.624 | +912,23 | 1,1403 | 2,6395% |
| SWEEP Buy chỉ từ 00:00 đến 12:00 | 5.742 | +963,41 | 1,1404 | 3,8925% |
| SWEEP Buy 00:00–12:00, trailing riêng và thêm E01 dự phòng | 6.321 | +922,84 | 1,1269 | 4,3820% |

Các cấu hình có ít hơn `5.935` lệnh được giữ trong bảng để đối chiếu. Dời hòa vốn toàn EA ở `0,70 ATR` cho net âm `−449,55 USD`. Thoát sớm SWEEP với các điều kiện thử sau `8` hoặc `12` phút làm giảm cả PF và net. [Số liệu các lượt chạy](./PF_Ten_Runs.csv)

## Preset v1.040 được chọn

`TenLowE01SellOverlap` đạt `5.976` lệnh trong `292` ngày, `20,4658` lệnh/ngày, net `+957,01 USD`, PF `1,1356`, win rate `88,1526%` và drawdown equity `3,1183%`. So với đối chứng 10 vị thế, net tăng `122,67 USD`, số lệnh tăng `36` và drawdown giảm `1,0718` điểm phần trăm. Journal ghi nhận Buy và Sell cùng mở, đỉnh `5` vị thế đồng thời và `18.272` lần dời SL được xác nhận. [Preset SP500ema](./SP500ema-PF-Ten.set)

Preset giữ SWEEP Buy từ 00:00 đến 12:00 giờ server và áp dụng trailing SWEEP bắt đầu tại `1,50 ATR` với khoảng cách `1,20 ATR`. Khi spread thấp và thiếu tín hiệu SWEEP, nhánh dự phòng nhận PB23 và E01 Sell. Vị thế PB23 Sell thuần được cấp `75%` ngân sách thường dùng nếu đã có vị thế khác của EA đang mở. Tùy chọn thoát vị thế đình trệ tắt trong preset.

| Kỳ chạy | Lệnh đóng | Lệnh/ngày | Net (USD) | PF |
| --- | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.304 | 15,8846 | +550,59 | 1,1917 |
| 01/09–07/12/2026 | 2.631 | 31,3214 | +392,19 | 1,0978 |

Net toàn kỳ dương ở `10/10` nhóm vị thế có cờ setup. Với E01, nhóm có cờ setup lãi `58,00 USD` và nhóm lệnh chỉ có E01 lỗ `40,77 USD`. E02 lãi `0,22 USD`. Biến thể `TenLowE01BuyM5` có PF `1,1439`, `6.215` lệnh và tổng net `+1.030,89 USD`, với nhóm chứa E01 lỗ `57,04 USD`. [Kết quả theo setup, chiều và kỳ](./PF_Ten_Lanes.csv)

Khi loại lệnh thắng lớn nhất khỏi phép tính, net của preset được chọn còn `+903,82 USD` và PF `1,1280`. Mục tiêu `PF 1,50` chưa đạt. Cả hai kỳ chạy riêng thuộc dữ liệu hồi cứu. Kết quả chờ xác nhận trên tick độc lập.

## Kiểm chứng

Đã đối chiếu `49` lượt Strategy Tester với Journal, cộng `288.376` vị thế đóng qua các lượt. Build và bộ kiểm thử biên dịch với `0` lỗi và `0` cảnh báo, bộ kiểm thử đạt `150/150`. Preset được nạp lại vào Strategy Tester demo và đối chiếu đủ `118` đầu vào. SHA-256 preset `D83A832330505727C31B1E1B7E15BD6820F222B326B1D6776F17AC75E309A129`. SHA-256 EX5 `AAC4649F8D5DE9D62C80D23DB991290DDFCFC4DFDA186B77A4A8E58D4354F270`. [CSV kết quả](./PF_Ten_Runs.csv)
