# SP500ema — Chất lượng nến E01 Sell

Vòng này dùng `US500m M1`, tick thật và độ trễ cố định `200 ms`. Kỳ lịch sử liên tục từ 01/01 đến hết 07/12/2026 có `292` ngày giao dịch. Đối chứng v1.044 có `6.171` lệnh, `21,1336` lệnh/ngày, net `+1.345,41 USD`, PF `1,1918` và drawdown equity `2,3931%`. Sàn số lệnh lấy từ lượt đối chứng này. Trần là `10` vị thế độc lập, với SL, TP và trailing theo ticket. [Báo cáo v1.044](./PF_Resilience_Research_v1.044.md)

## Thử nghiệm E01 Sell

- Bản v1.045 có thể giảm ngân sách SL của lệnh chỉ có E01 Sell theo thân nến M1 hoặc khoảng cách từ giá đóng xuống dưới EMA23. Ngưỡng tính theo ATR của nến liền trước. Hai ngưỡng mặc định tắt, và lượt đối chứng v1.045 tái lập đúng toàn bộ kết quả chính của v1.044.
- Thêm điều kiện M5 riêng cho E01 Sell hạ số lệnh xuống `6.004` và PF xuống `1,1839`. Nâng ngưỡng PF của lịch sử gần nhất lên `1,10` giữ `6.173` lệnh, nhưng PF toàn EA còn `1,1816`.
- Giảm khối lượng khi thân nến E01 Sell nhỏ hơn `0,15 ATR` đạt `6.179` lệnh và PF `1,1928`, với net E01 thuần `−11,65 USD`. Hai lượt dùng riêng khoảng cách đóng dưới EMA23 `0,10` và `0,25 ATR` đều làm PF giảm xuống dưới `1,1620` và số lệnh xuống dưới sàn.
- Giảm thêm ngân sách E01 Sell còn `80%` trong 20:00–24:00 giờ server đạt `6.177` lệnh, PF `1,1928` và net `+1.352,61 USD`. E01 thuần chuyển từ `−8,24` sang `+1,75 USD` trên toàn kỳ. Riêng E01 Sell khớp từ 20:00 đến trước 24:00 chuyển từ `−9,27` sang `+4,92 USD`.

Lượt phối hợp so sánh quy tắc thân nến với khung giờ E01 Sell, ngân sách mềm SWEEP và thay đổi trailing hoặc TP của SWEEP Sell. So sánh ứng viên dựa trên số lệnh, PF, net và net từng setup. Khi PF cao hơn đối chứng, ưu tiên cấu hình đưa cả các nhóm setup có lệnh thuần về dương, sau đó kiểm tra lại 10–11/12 và hai phần của lịch sử. Với nhóm tính theo cờ setup, một vị thế có thể thuộc nhiều nhóm. Net toàn EA tính mỗi vị thế một lần.

## Kết quả cấu hình được chọn

`QualityE01ConfirmHours` dùng `70%` ngân sách SL cho E01 Sell thuần khi thân nến giảm dưới `0,15 ATR`. Hệ số `80%` theo giờ server áp dụng cho E01 Sell thuần trong 00:00–04:00 và 20:00–24:00. Hai hệ số nhân với nhau nếu cả hai điều kiện cùng đúng. Biến thể TP SWEEP Sell `7 ATR` kết hợp quy tắc thân nến có PF cao hơn `0,0003`, với `6.172` lệnh, net `+1.368,53 USD` và E01 thuần `−11,72 USD`. Cấu hình được chọn ưu tiên cả net E01 thuần dương và tần suất của toàn EA. [Preset v1.045](./SP500ema-PF-Quality.set) · [CSV các lượt chạy](./PF_Quality_Runs.csv)

| Chỉ số | v1.044 | v1.045 được chọn |
| --- | ---: | ---: |
| Lệnh đóng | 6.171 | 6.189 |
| Lệnh/ngày | 21,1336 | 21,1952 |
| Net (USD) | +1.345,41 | +1.367,66 |
| Profit factor | 1,1918 | 1,1949 |
| Win rate | 88,0408% | 88,0595% |
| Drawdown equity | 2,3931% | 2,3888% |
| Net E01 thuần (USD) | −8,24 | +2,74 |

Cả 10 nhóm theo cờ setup và tất cả nhóm setup có lệnh thuần đều net dương. Trong E01 thuần, Sell tăng từ `+0,61` lên `+10,29 USD` và Buy còn `−7,55 USD`. Nếu tính cả lệnh kết hợp, nhóm có cờ E01 Sell vẫn âm `−5,99 USD`. Journal xác nhận đỉnh `5` vị thế mở cùng lúc, có lúc hai chiều cùng mở và `18.941` lần cập nhật trailing theo ticket. Có `191/292` ngày đạt ít nhất 10 lệnh. Bỏ lệnh thắng lớn nhất vẫn còn `+1.314,20 USD` net. [CSV theo setup và chiều](./PF_Quality_Lanes.csv)

| Kỳ chạy riêng v1.045 | Lệnh đóng | Lệnh/ngày | Net (USD) | PF |
| --- | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.394 | 16,3173 | +625,48 | 1,2283 |
| 01/09–07/12/2026 | 2.742 | 32,6429 | +695,37 | 1,1706 |

Kỳ cuối có ít hơn đối chứng ba lệnh khi chạy riêng, cùng net cao hơn `10,45 USD` và PF tăng từ `1,1679` lên `1,1706`. Sàn tần suất được xét trên lượt liên tục đủ `292` ngày.

## Chẩn đoán lại trên 10–11/12/2026

| Trạng thái lúc 00:00 ngày 10/12 | v1.044 — lệnh · net · PF | v1.045 — lệnh · net · PF |
| --- | --- | --- |
| Khởi tạo mới | 123 · +26,61 USD · 1,1495 | 122 · +25,38 USD · 1,1426 |
| Giữ trạng thái từ 01/12 | 121 · +33,83 USD · 1,1990 | 120 · +33,66 USD · 1,2027 |

Cả hai lượt v1.045 còn net dương và ghi `0` lần bị chặn ở giới hạn lỗ ngày 10/12. Net E01 Sell thuần vẫn âm `−15,64 USD` khi khởi tạo mới và `−14,92 USD` khi giữ trạng thái. Kỳ này chỉ tính lệnh mở từ ngày 10/12. Lượt giữ trạng thái còn một vị thế mở trước điểm cắt, net `+0,78 USD`, được ghi riêng. Kỳ 10–11/12 đã dùng để chẩn đoán. Tester đồng bộ tick đến 11/12, nên xác nhận ngoài mẫu và mục tiêu PF `1,50` vẫn còn mở. [CSV kỳ chẩn đoán](./PF_Quality_Stress.csv)

Nếu tính cả giai đoạn khởi tạo từ 01/12 đến hết 11/12, v1.045 có `415` lệnh, net `−19,07 USD` và PF `0,9697`. Trên cùng kỳ, v1.044 có `418` lệnh, net `−13,43 USD` và PF `0,9788`. Phần cải thiện toàn kỳ chưa lặp lại trên đoạn lịch sử ngắn này. [CSV v1.045](./PF_Quality_Runs.csv) · [CSV v1.044](./PF_Resilience_Runs.csv)

## Kiểm chứng

Đối chiếu Journal của `27` lượt Strategy Tester với tổng `124.723` lượt đóng vị thế. EA và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. Bộ kiểm thử đạt `166/166`. Preset đủ `140` đầu vào và đã nạp đúng vào Strategy Tester ở `200 ms`. SHA-256 của preset là `6DA495946650D13B8DBCFA878603D656AA7A2450FE629541FAED550D0E580817`. SHA-256 của EX5 là `78AA2C495D1BD04A55161711B6FF1FFC9294D048BDAE98EDBA2184195FC94443`.
