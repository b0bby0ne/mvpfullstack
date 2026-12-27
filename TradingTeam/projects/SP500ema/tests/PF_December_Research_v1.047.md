# SP500ema — SL và TP riêng cho PB23 Sell

Đối chứng v1.046 trên `US500m M1` dùng tick thật và độ trễ cố định `200 ms`, trần `10` vị thế độc lập và SL, TP, trailing theo ticket. Kỳ 01/01–07/12/2026 có `292` ngày, `6.195` lệnh, net `+1.393,24 USD`, PF `1,1984` và drawdown equity `2,4005%`. Đây là sàn số lệnh của vòng này. [Báo cáo đối chứng](./PF_Recovery_Research_v1.046.md)

## Sàng lọc trên 01–11/12/2026

Đối chứng có `416` lệnh, net `−11,16 USD` và PF `0,9823`. Trong các lệnh mở 01–09/12, PB23 Sell thuần lỗ `49,05 USD` và SWEEP Buy lỗ `44,55 USD`. v1.047 cho phép chọn SL và TP tính theo ATR cho vị thế chỉ có PB23 Sell. Giá trị `0` giữ tham số chung, và SL cấu trúc được ưu tiên nếu preset đã bật cách đặt đó.

| Biến thể | Lệnh đóng | Net (USD) | PF |
| --- | ---: | ---: | ---: |
| Đối chứng v1.046 | 416 | −11,16 | 0,9823 |
| Trailing SWEEP Buy `1,50 / 1,15 ATR` | 415 | +0,85 | 1,0014 |
| PB23 Sell SL `16 ATR` | 383 | +9,71 | 1,0167 |
| PB23 Sell SL `12 ATR` | 473 | +39,73 | 1,0589 |
| PB23 Sell SL `10 ATR` | 491 | +45,70 | 1,0650 |
| PB23 Sell SL `10 ATR` và TP SWEEP Sell `6,875 ATR` | 491 | +46,66 | 1,0664 |

Với SL `12 ATR`, khoản lỗ PB23 Sell thuần từ các lệnh mở 01–09/12 giảm xuống `31,77 USD`, trong khi khoản lỗ SWEEP Buy tăng lên `53,28 USD`. Toàn bộ lệnh mở 01–09/12 còn lỗ `17,34 USD`. Các lệnh mở 10–11/12 lãi `57,07 USD` khi mang trạng thái từ đầu tháng. Dữ liệu tháng 12 được dùng để sàng lọc; các cấu hình được đưa vào kỳ chính để đo ảnh hưởng lên PF, tần suất và net từng setup. [CSV các lượt chạy](./PF_December_Runs.csv) · [CSV theo ngày và setup](./PF_December_ByDayAndLane.csv)

## So sánh trên kỳ 292 ngày

| Biến thể | Lệnh đóng | Net (USD) | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng v1.046 | 6.195 | +1.393,24 | 1,1984 | 2,4005% |
| PB23 Sell SL `10 ATR` | 6.823 | +1.071,11 | 1,1315 | 2,4885% |
| PB23 Sell SL `12 ATR` | 6.475 | +1.267,65 | 1,1689 | 2,5219% |
| SWEEP Buy trailing `1,50 / 1,15 ATR` | 6.201 | +1.402,48 | 1,2018 | 2,8077% |
| SWEEP Buy trailing `2,10 / 1,65 ATR` | 6.190 | +1.536,90 | 1,2171 | 1,8971% |

Hai mức SL PB23 Sell rút ngắn có lợi nhuận dương trong tháng 12 nhưng kéo PF toàn kỳ xuống. Trailing SWEEP Buy muộn cho PF và drawdown tốt hơn đối chứng, với số lệnh thấp hơn sàn `5` lệnh và net E01 thuần `−19,95 USD`. Các lượt phối hợp xét lại số lệnh và E01 cùng PF.

| Phối hợp | Lệnh đóng | PF | Net E01 thuần (USD) | Net 01–11/12 (USD) |
| --- | ---: | ---: | ---: | ---: |
| Trailing SWEEP Buy `1,50 / 1,15 ATR` | 6.201 | 1,2018 | +0,15 | +0,85 |
| Trailing SWEEP Buy `1,50 / 1,15 ATR` với TP SWEEP Sell `6,875 ATR` | 6.202 | 1,2055 | −0,15 | +1,66 |
| Trailing SWEEP Buy `2,05 / 1,60 ATR` | 6.197 | 1,2170 | −26,45 | −7,27 |

`DecemberBuyEarlierTrail` giữ EX5 v1.046 và thay trailing của SWEEP Buy từ `1,80 / 1,40 ATR` xuống `1,50 / 1,15 ATR`. Lượt cộng thêm `6` lệnh và `9,24 USD` net so với đối chứng, đạt `21,2363` lệnh/ngày và win rate `88,2116%`. Drawdown equity tăng từ `2,4005%` lên `2,8077%`. Cả `10` nhóm theo cờ setup và các nhóm có lệnh thuần đều net dương trên kỳ chính. E01 thuần chỉ lãi `0,15 USD`, gồm Buy `−5,18 USD` và Sell `+5,33 USD`. SWEEP tăng net từ `944,61` lên `954,68 USD`. Journal ghi tối đa `5` vị thế mở cùng lúc, có lúc mở cả hai chiều và `18.880` lần dời trailing theo ticket. [CSV theo nhóm setup](./PF_December_Lanes.csv)

Cấu hình này được chọn vì tăng PF, giữ đủ lệnh, giữ net từng nhóm setup dương và đưa net 01–11/12 vừa qua hòa vốn. Cấu hình phối hợp TP `6,875 ATR` với trailing sớm đạt PF `1,2055`, với E01 thuần âm `0,15 USD`. [Preset được chọn](./SP500ema-PF-December.set)

| Kỳ chạy riêng của cấu hình được chọn | Lệnh đóng | Lệnh/ngày | Net (USD) | PF |
| --- | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.398 | 16,3365 | +617,24 | 1,2254 |
| 01/09–07/12/2026 | 2.738 | 32,5952 | +740,45 | 1,1835 |

Kỳ đầu có thêm `1` lệnh và giảm net `1,10 USD` so với đối chứng chạy riêng. Kỳ cuối bớt `13` lệnh và tăng net `23,64 USD`. Lượt liên tục có `191/292` ngày đạt ít nhất `10` lệnh. Net còn `+1.349,02 USD` nếu bỏ lệnh thắng lớn nhất.

## Kiểm tra lại kỳ 10–11/12

| Trạng thái | Đối chứng — lệnh · net · PF | Trailing sớm — lệnh · net · PF |
| --- | --- | --- |
| Khởi tạo mới ngày 10/12 | 122 · +25,38 USD · 1,1426 | 122 · +34,11 USD · 1,1946 |
| Giữ trạng thái từ 01/12 | 120 · +33,72 USD · 1,2031 | 118 · +49,87 USD · 1,3042 |

Tính cả 01–11/12, trailing sớm đạt `415` lệnh, ít hơn đối chứng `1` lệnh, và net tăng từ `−11,16` lên `+0,85 USD`. Riêng nhóm lệnh mở 01–09/12 vẫn lỗ `49,02 USD`, nặng hơn đối chứng `4,14 USD`. Phần cải thiện ở tháng 12 đến từ các lệnh mở 10–11/12. Ngày 10/12 ghi `0` quyết định bị chặn tại giới hạn lỗ ngày. E01 Sell thuần vẫn lỗ `15,74 USD` khi khởi tạo mới và `14,82 USD` khi giữ trạng thái. Kỳ 10–11/12 đã dùng để chẩn đoán và đồng bộ tick hiện chỉ đến 11/12. Mục tiêu PF `1,50` và xác nhận ngoài mẫu vẫn còn mở. [CSV kỳ chẩn đoán](./PF_December_Stress.csv)

## Kiểm chứng

Đối chiếu Journal của `49` lượt Strategy Tester và `113.345` lượt đóng vị thế. Bản nghiên cứu v1.047 biên dịch với `0` lỗi, `0` cảnh báo và đạt `171/171` ca kiểm thử. Khi tắt hai tham số mới, v1.047 tái lập kết quả v1.046. Preset được chọn có `142` đầu vào, đã nạp vào Strategy Tester ở `200 ms` với EX5 v1.046. SHA-256 của preset là `06F987EF7BD21E5388302010E66A2502D913D020312401D4F9964764BA1C8800`. SHA-256 của EX5 là `471AE8F490BC6F4F874BC03182C9969843481BF8AF55F03CCFF97DC6D020658F`.
