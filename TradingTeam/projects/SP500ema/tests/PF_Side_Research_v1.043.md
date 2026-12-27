# SP500ema — Trailing SWEEP theo chiều và ngân sách E01 theo giờ

Đối chứng `1.041` đạt `6.066` lệnh, `20,7740` lệnh/ngày, net `+1.216,49 USD`, PF `1,1684` và drawdown equity `2,5190%`. Vòng này giữ sàn `6.066` lệnh, trần `10` vị thế độc lập, ngân sách SL tổng `0,25%` equity và tick thật ở độ trễ `200 ms`. Kỳ liên tục `US500m M1` từ 01/01–07/12/2026 có `292` ngày hợp lệ. [Báo cáo đối chứng](./PF_Next_Ten_Research_v1.041.md)

## Chẩn đoán theo chiều và thời điểm khớp

- Đối chứng bật ghi đường đi giá tái lập toàn bộ chỉ số và đủ `6.066` ticket. SWEEP Sell có `619` vị thế với net `+631,44 USD` và PF `1,3004`. SWEEP Buy có `272` vị thế với net `+184,83 USD` và PF `1,1856`.
- Lệnh chỉ có E01 toàn kỳ lỗ `27,51 USD`. Từ 00:00–04:00 giờ server, E01 Buy lỗ `23,27 USD` và E01 Sell lỗ `82,24 USD`. E01 Buy còn âm trong các khung 16:00–20:00 và 20:00–24:00. Các mức giảm theo giờ được áp dụng vào ngân sách vị thế để tiếp tục xét tín hiệu trong các khung này.
- Thử riêng các cửa sổ `12` và `28` vị thế đã đóng, ngưỡng PF `0,90` và `1,10`, cùng mức giảm `65%` và `85%` cho E01. Các lượt này đều có PF và net dưới đối chứng. [Dữ liệu theo lượt](./PF_Side_Runs.csv)

## Các thử nghiệm riêng

| Thay đổi so với v1.041 | Lệnh đóng | Net (USD) | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: |
| Tái lập v1.042 với tham số mới mặc định | 6.066 | +1.216,49 | 1,1684 | 2,5190% |
| Trailing SWEEP Buy `1,35 / 1,05 ATR` | 6.065 | +1.243,55 | 1,1760 | 2,8344% |
| Trailing SWEEP Buy `1,80 / 1,40 ATR` | 6.056 | +1.285,79 | 1,1765 | 2,4374% |
| Trailing SWEEP Sell `2,00 / 1,55 ATR` | 6.005 | +1.258,22 | 1,1695 | 2,7955% |
| TP SWEEP Sell `8 ATR` | 6.061 | +1.221,66 | 1,1694 | 2,5405% |
| E01 Buy cố định `70%` và chỉ E01 Sell theo PF gần đây | 6.095 | +1.223,13 | 1,1702 | 2,5080% |

Các biến thể trailing riêng có PF trên đối chứng với số lệnh thấp hơn sàn. Cấu hình E01 theo chiều đủ sàn, giảm lỗ thuần E01 xuống `19,44 USD` và làm đối chứng cho bước phối hợp. [CSV theo setup và chiều](./PF_Side_Lanes.csv)

## Cấu hình v1.043 được chọn

`SidePairedE01Night80` đạt `6.129` lệnh trong `292` ngày, `20,9897` lệnh/ngày, net `+1.363,14 USD`, PF `1,1888`, win rate `88,1547%` và drawdown equity `2,4044%`. So với `1.041`, số lệnh tăng `63`, net tăng `146,65 USD` và PF tăng `0,0204`. Journal ghi tối đa `5` vị thế cùng lúc, có lúc Buy và Sell cùng mở, với `18.788` lần dời SL theo ticket được xác nhận. [Preset đã kiểm thử](./SP500ema-PF-Side.set)

- SWEEP Buy dùng trailing `1,80 / 1,40 ATR`. SWEEP Sell dùng trailing `1,60 / 1,25 ATR` và TP `8 ATR`.
- E01 Buy thuần dùng hệ số ngân sách SL `0,70`. E01 Sell thuần tiếp tục áp dụng hệ số `0,75` khi PF trên mỗi lot của `20` vị thế đã đóng gần nhất thấp hơn `1,0`. Từ 00:00 đến 04:00 giờ server, cả hai chiều E01 thuần nhân thêm `0,80` vào ngân sách. Journal ghi `1.194` kết quả E01 Sell và `656` lệnh mới được giảm theo cửa sổ PF.

| Kỳ chạy riêng | Lệnh đóng | Lệnh/ngày | Net (USD) | PF |
| --- | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.374 | 16,2212 | +616,14 | 1,2254 |
| 01/09–07/12/2026 | 2.702 | 32,1667 | +673,26 | 1,1569 |

Cả `10` nhóm tính theo vị thế có setup đều net dương toàn kỳ. SWEEP Buy tăng từ `184,83` lên `251,98 USD`, SWEEP Sell tăng từ `631,44` lên `658,35 USD`. Nhóm có cờ E01 lãi `72,97 USD`, còn nhóm chỉ có E01 lỗ `14,83 USD` so với lỗ `27,51 USD` ở đối chứng. Biến thể `SideAltBuyE01Night80` đưa E01 thuần lên `+7,88 USD`, net toàn EA `+1.258,42 USD` và PF `1,1790`. Khi loại lệnh thắng lớn nhất khỏi preset được chọn, net còn `+1.309,68 USD` và PF còn `1,1814`.

PF toàn kỳ chưa đạt `1,50`. Hai kỳ riêng cùng thuộc dữ liệu hồi cứu đã dùng trong nghiên cứu. Kết quả chờ xác nhận trên dữ liệu tick độc lập.

## Kiểm chứng

Đã đối chiếu `28` lượt Strategy Tester với Journal, cộng `164.095` vị thế đóng. EA và bộ kiểm thử biên dịch với `0` lỗi và `0` cảnh báo, bộ kiểm thử đạt `157/157`. Preset lưu đúng `134` đầu vào và đã được nạp vào Strategy Tester demo tại `200 ms`. SHA-256 preset `F78DC467B0F72CD43D6FA40101813C2B282FDDAB2CE16B457FEC59D082202644`. SHA-256 EX5 `E60445EEBECDF186342FC8DEA08EB7C14DE86D63514A067E99B5F9F40DD0B36E`. [CSV kết quả](./PF_Side_Runs.csv)
