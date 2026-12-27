# SP500ema — Net dương và mục tiêu PF 1,50

Đối chứng đang dùng là v1.046 với `6.201` lệnh, net `+1.402,48 USD` và PF `1,2018` trên kỳ 292 ngày từ 01/01 đến 07/12/2026. Preset nghiên cứu v1.048 có `6.385` lệnh, net `+1.712,62 USD` và PF `1,2357`, với E01 thuần `−32,45 USD` và net `−52,05 USD` trên kỳ 01–11/12. Vòng này kiểm tra hai khoản âm cùng mục tiêu PF `1,50`. Kỳ chính dùng `US500m M1`, tick thật, độ trễ `200 ms`, sàn `6.201` lệnh và tối đa `10` vị thế độc lập, quản lý theo ticket. [Kết quả vòng trước](./PF_Target_Research_v1.048.md)

## Sàng lọc trên kỳ 01–11/12/2026

Trong preset nghiên cứu, SWEEP Buy lỗ `60,39 USD` và PB23 Sell thuần lỗ `44,57 USD`. Trên toàn kỳ lịch sử, hai khung 00:00–04:00 và 20:00–24:00 của E01 Sell thuần lỗ lần lượt `60,47` và `22,50 USD`. Từ đó thử giảm lot theo giờ E01 với phần lot tối thiểu chỉ được dùng khi vẫn đủ ngân sách. Thử thêm cặp trailing sớm cho SWEEP Buy mở khi ngưỡng lỗ mềm của ngày đã kích hoạt. Cặp trailing được ghi vào metadata của vị thế tại lúc vào lệnh và áp dụng theo ticket.

| Biến thể | Lệnh đóng | Net (USD) | PF |
| --- | ---: | ---: | ---: |
| Preset nghiên cứu v1.048 | 423 | −52,05 | 0,9248 |
| Trailing SWEEP Buy sớm | 422 | −42,29 | 0,9366 |
| Trailing SWEEP Sell về cặp chung | 432 | −14,67 | 0,9775 |
| E01 Sell dùng hệ số `0,90` | 459 | −15,84 | 0,9783 |
| Trailing SWEEP Buy sớm với E01 Sell `0,90` | 461 | −1,11 | 0,9984 |
| Trailing SWEEP Buy sớm khi lỗ ngày chạm `0,15%` | 424 | −80,88 | 0,8832 |

Kỳ tháng 12 đã dùng để sàng lọc. Dùng kỳ 292 ngày để đối chiếu tần suất, PF và net từng nhóm setup. [CSV các lượt](./PF_Joint_Runs.csv) · [CSV tháng 12 theo ngày và setup](./PF_Joint_December.csv)

## Kết quả trên kỳ liên tục 292 ngày

| Biến thể | Lệnh đóng | Net (USD) | PF | Net 01–11/12 (USD) |
| --- | ---: | ---: | ---: | ---: |
| Preset nghiên cứu v1.048 và lượt tái lập v1.049 | 6.385 | +1.712,62 | 1,2357 | −52,05 |
| Trailing SWEEP Buy sớm | 6.381 | +1.596,94 | 1,2247 | −42,29 |
| Trailing SWEEP Sell về cặp chung | 6.415 | +1.541,23 | 1,2177 | −14,67 |
| Trailing SWEEP Buy sớm với E01 Sell `0,90` | 6.414 | +1.485,63 | 1,2091 | −1,11 |
| Giảm lot E01 ưu tiên theo giờ ở cả hai chiều | 6.487 | +1.732,38 | 1,2386 | −56,13 |
| Giảm lot ưu tiên E01 Buy còn `45%` trong các giờ đã chọn | 6.410 | +1.748,01 | 1,2412 | −52,05 |
| Phối hợp gần hòa vốn, chỉnh trailing SWEEP Sell `1,75 / 1,35 ATR` | 6.427 | +1.335,75 | 1,1904 | +38,33 |
| Phối hợp gần hòa vốn, trả trailing SWEEP Sell về cặp chung | 6.452 | +1.322,28 | 1,1907 | +17,19 |
| Phối hợp gần hòa vốn, giảm ngân sách SWEEP Buy còn `85%` | 6.451 | +1.465,31 | 1,2091 | +2,84 |

Trong kỳ chính, cấu hình PF `1,2412` đưa E01 thuần lên `+6,34 USD`, cùng E04 thuần `−2,92 USD`. Cấu hình giảm lot ưu tiên ở cả hai chiều đưa E01 thuần lên `+19,93 USD`, cùng E04 thuần `−0,95 USD`. Cấu hình phối hợp trailing sớm theo lỗ mềm và giảm lot E01 đạt PF `1,2381` với các nhóm setup thuần net dương, đồng thời kỳ 01–11/12 lỗ `101,59 USD`.

Biến thể giảm SWEEP Buy còn `85%` đạt `463` lệnh và net `+2,84 USD` trên 01–11/12, với `6.451` lệnh trên kỳ chính. E01 thuần của kỳ chính vẫn âm `23,21 USD`. Khi cắt riêng 10–11/12, lượt khởi tạo mới net `−4,86 USD`, còn lượt mang trạng thái từ đầu tháng net `+8,58 USD`. Ứng viên PF `1,2412` lần lượt đạt `−11,75 USD` và `−4,60 USD` trong hai trạng thái tương ứng. [CSV chẩn đoán](./PF_Joint_Stress.csv)

## Hai kết quả cuối

| Chỉ số | Đối chứng đang dùng | Ứng viên cân bằng v1.049 | Ứng viên PF cao nhất v1.049 |
| --- | ---: | ---: | ---: |
| Lệnh đóng | 6.201 | 6.474 | 6.410 |
| Net (USD) | +1.402,48 | +1.482,76 | +1.748,01 |
| PF | 1,2018 | 1,2118 | 1,2412 |
| Drawdown equity | 2,8077% | 2,5284% | 1,9922% |
| E01 thuần (USD) | +0,15 | +5,80 | +6,34 |
| E04 thuần (USD) | +15,79 | −10,91 | −2,92 |
| Net 01–11/12 (USD) | +0,85 | +2,84 | −52,05 |

Ứng viên cân bằng `JointNearBuy85E0145` ghép giảm ngân sách SWEEP Buy còn `85%` với giảm lot ưu tiên E01 Buy còn `45%` theo giờ. Ứng viên đưa E01 thuần và kỳ 01–11/12 về dương đồng thời. E04 thuần còn lỗ `10,91 USD`. Chẩn đoán 10–11/12 vẫn `−4,86 USD` khi khởi tạo mới và `+8,58 USD` khi giữ trạng thái. Cả 10 nhóm tính theo cờ setup có net dương ở hai ứng viên. [Preset cân bằng](./SP500ema-PF-Joint-Research.set) · [CSV nhóm setup](./PF_Joint_Lanes.csv)

Ứng viên PF cao nhất còn cách mốc `1,50`. Với tổng lãi `8.995,00 USD`, cần giảm thêm `1.250,32 USD` tổng lỗ để đạt mốc. Preset v1.046 được nạp lại vào Strategy Tester vì giữ net từng nhóm setup thuần và cả hai trạng thái chẩn đoán dương. Các lượt thử trên tháng 12 dùng dữ liệu đã xem trong nghiên cứu. [Preset PF cao nhất](./SP500ema-PF-Joint-Highest.set) · [Preset đang nạp](./SP500ema-PF-December.set)

Đã đối chiếu `53` lượt với Journal, gồm `136.194` lượt đóng vị thế. EA và bộ kiểm thử v1.049 đều biên dịch với `0` lỗi, `0` cảnh báo. Bộ kiểm thử đạt `174/174`. Preset cân bằng chứa `151` đầu vào với SHA-256 `C50B56A63352CEF96FB487E4EEFCA0A2C782820883F493116BF7560D04269C41`. SHA-256 EX5 v1.049 là `76CE4B479E98D64371CED44C11271555384DAE7CEEBFC091FBF4F5746D774962`.
