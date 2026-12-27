# SP500ema — Kiểm thử mục tiêu PF 1,50

Đối chứng v1.046 dùng `US500m M1`, tick thật, độ trễ cố định `200 ms`, trần `10` vị thế độc lập và quản lý từng ticket. Kỳ từ 01/01 đến hết 07/12/2026 có `6.201` lệnh, gồm `5.470` lệnh thắng, `730` lệnh thua và `1` lệnh hòa. Tổng lãi `8.352,66 USD`, tổng lỗ `6.950,18 USD`, net `+1.402,48 USD` và PF `1,2018`. Nếu tổng lãi giữ nguyên, đạt PF `1,50` cần giảm tổng lỗ `1.381,74 USD`. [Đối chứng](./PF_December_Research_v1.047.md)

Lượt ghi đường đi giá tái lập toàn bộ kết quả đối chứng. SWEEP Sell, PB23 Sell, SWEEP Buy và E01 Sell chiếm `77,02%` tổng lỗ, tương ứng `1.998,54`, `1.614,58`, `879,22` và `860,82 USD`. Trong số lệnh thua, `548` lệnh có mức đi thuận tối đa dưới `0,10R`, với `5.063,26 USD` tổng lỗ. Chỉ số này được đo sau khi đóng vị thế nên dùng để chẩn đoán. Quy tắc thoát sử dụng giá và trạng thái vị thế có sẵn tại thời điểm xử lý. [Mã phân tích đường đi giá](../build/Analyze-PF150Paths.mjs)

V1.048 tách khoảng SL dùng để tính lot PB23 Sell thuần khỏi SL thực. Mức tham chiếu tính lot chỉ có thể tăng khoảng rủi ro tính toán. Vòng này thử thêm giảm lot theo khung giờ của PB23 Sell, thoát lệnh thiếu tiến triển, hòa vốn và thay đổi cấu hình SWEEP. Các lượt thử giữ sàn đối chứng `6.201` lệnh để xét chọn preset.

| Lượt thử ban đầu | Lệnh đóng | Net (USD) | PF |
| --- | ---: | ---: | ---: |
| Đối chứng và lượt ghi đường đi giá | 6.201 | +1.402,48 | 1,2018 |
| SWEEP thoát thiếu tiến triển sau 5 phút | 6.274 | +980,87 | 1,1392 |
| SWEEP thoát thiếu tiến triển sau 10 phút | 6.233 | +1.257,92 | 1,1795 |
| PB23 Sell thoát thiếu tiến triển sau 15 phút | 6.649 | +1.036,57 | 1,1361 |
| PB23 Sell thoát thiếu tiến triển sau 25 phút | 6.487 | +1.091,56 | 1,1473 |
| Kích hoạt hòa vốn tại `0,80 ATR` | 7.448 | +1,21 | 1,0002 |
| Trailing SWEEP theo chiều và TP Sell `6,875 ATR` | 6.162 | +1.705,19 | 1,2338 |

| Lượt thử tính lot PB23 Sell v1.048 | Lệnh đóng | Net (USD) | PF |
| --- | ---: | ---: | ---: |
| Giảm lot còn `55%` trong 08:00–12:00 và 20:00–24:00 giờ server | 6.386 | +1.390,84 | 1,1995 |
| Cùng giờ, giảm lot còn `30%` | 6.416 | +1.404,98 | 1,2014 |
| SL `10 ATR`, tính lot từ `14 ATR` | 6.977 | +913,70 | 1,1143 |
| SL `12 ATR`, tính lot từ `14 ATR` | 6.542 | +1.042,51 | 1,1386 |
| Giảm lot còn `55%` theo giờ, phối hợp trailing SWEEP Buy | 6.387 | +1.514,87 | 1,2139 |

Hai khung giờ được thử cho PB23 Sell thuần có PF dưới `1,00` ở cả hai đoạn lịch sử trước và sau 01/09. Dùng mức giảm lot hẹp theo giờ để đối chiếu với việc giảm liên tục. Lượt dùng mức `50%` cả ngày đạt `6.864` lệnh nhưng PF còn `1,1457`.

## Cấu hình nghiên cứu đạt PF cao nhất

`Target150PayoutCount` kết hợp trailing SWEEP Buy `2,05 / 1,60 ATR`, trailing SWEEP Sell `1,90 / 1,45 ATR`, TP SWEEP Sell `6,875 ATR` và giảm lot PB23 Sell thuần còn `30%` trong 08:00–12:00 và 20:00–24:00 giờ server. Trên kỳ 292 ngày, cấu hình đạt `6.385` lệnh, `21,8664` lệnh/ngày, net `+1.712,62 USD`, PF `1,2357` và drawdown equity `1,9993%`. Có lúc mở `7` vị thế trên trần `10`. Cả `10` nhóm theo cờ setup đều dương, còn E01 thuần lỗ `32,45 USD`. SWEEP lãi `1.223,62 USD`, tăng từ `954,68 USD` ở đối chứng. [Preset nghiên cứu](./SP500ema-PF-Target-Research.set) · [CSV các lượt](./PF_Target_Runs.csv) · [CSV theo nhóm setup](./PF_Target_Lanes.csv)

Cấu hình này tăng tổng lãi lên `8.978,41 USD` và tổng lỗ lên `7.265,79 USD`. Nếu giữ tổng lãi đó, cần giảm thêm `1.280,18 USD` tổng lỗ để đạt PF `1,50`.

| Kỳ lịch sử chạy riêng của ứng viên | Lệnh đóng | Net (USD) | PF |
| --- | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.456 | +683,57 | 1,2498 |
| 01/09–07/12/2026 | 2.821 | +889,71 | 1,2099 |

Nếu bỏ lệnh thắng lớn nhất khỏi lượt liên tục, ứng viên còn net `+1.638,71 USD`.

| Kỳ 10–11/12 | Đối chứng · lệnh · net · PF | Ứng viên · lệnh · net · PF |
| --- | --- | --- |
| Khởi tạo mới | 122 · +34,11 USD · 1,1946 | 124 · −11,75 USD · 0,9398 |
| Giữ trạng thái từ 01/12 | 118 · +49,87 USD · 1,3042 | 122 · −4,60 USD · 0,9752 |

Tính cả 01–11/12, ứng viên có `423` lệnh và net `−52,05 USD`, so với `415` lệnh và `+0,85 USD` của đối chứng. Vì suy giảm trên kỳ chẩn đoán và E01 thuần chuyển âm, đã nạp lại preset đối chứng v1.046 trong Strategy Tester. Kỳ tháng 12 này đã dùng để chẩn đoán. Chưa có kết quả xác nhận ngoài mẫu cho preset nghiên cứu. [CSV chẩn đoán](./PF_Target_Stress.csv) · [Preset đang nạp](./SP500ema-PF-December.set)

## Kiểm chứng

Đối chiếu Journal của `30` lượt và `151.592` lượt đóng vị thế. Bản v1.048 và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo, đạt `174/174` ca. Tắt các tham số mới tái lập kết quả đối chứng. Preset nghiên cứu đủ `147` đầu vào và có SHA-256 `A619BE652C51FE54CF7F549E1E6B4416B40C39F88EB914E1C207EB39A4C8C0AF`. EX5 v1.048 có SHA-256 `D1C5EFFF66D27A293DC0BE2F54439B95291282EAFF18958E92DE1F7A9A7275DD`.
