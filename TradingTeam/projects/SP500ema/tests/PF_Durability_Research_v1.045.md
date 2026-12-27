# SP500ema — Giảm lỗ trong tháng 12

Vòng này dùng cùng EA v1.045, `US500m M1`, tick thật và độ trễ cố định `200 ms`. Đối chứng `QualityE01ConfirmHours` có `6.189` lệnh trong `292` ngày từ 01/01 đến 07/12/2026, net `+1.367,66 USD`, PF `1,1949` và drawdown equity `2,3888%`. Sàn số lệnh của kỳ liên tục là `6.189`. Trần là `10` vị thế độc lập, với quản lý SL, TP và trailing theo ticket. [Báo cáo đối chứng](./PF_Quality_Research_v1.045.md)

## Phân tích kỳ 01–11/12

Đối chứng có `415` lệnh, net `−19,07 USD` và PF `0,9697`. Trong phần lệnh mở 01–09/12, PB23 Sell thuần lỗ `49,09 USD`, SWEEP Buy lỗ `44,57 USD` và PB23 Buy thuần lỗ `17,72 USD`. E01 Sell thuần lãi `29,85 USD` ở phần đầu kỳ và lỗ `14,92 USD` trên các lệnh mở 10–11/12 khi giữ trạng thái. Ngày 01/12 là ngày yếu nhất, với `−89,16 USD` theo lệnh mở trong ngày.

| Cách thử | Lệnh đóng | Net (USD) | PF |
| --- | ---: | ---: | ---: |
| Đối chứng v1.045 | 415 | −19,07 | 0,9697 |
| TP SWEEP Sell `7 ATR` | 416 | −9,26 | 0,9853 |
| Ngân sách giảm theo lịch sử PB23 Sell | 406 | −6,05 | 0,9906 |
| TP SWEEP Sell `7 ATR` và ngân sách mềm `65%` cho PB23 và SWEEP | 417 | +1,42 | 1,0023 |
| TP SWEEP Sell `7 ATR` và ngân sách mềm `75%` cho PB23 và SWEEP | 425 | +13,24 | 1,0205 |

Các biến thể ngân sách mềm giảm khối lượng lệnh mới sau khi lỗ đã thực hiện trong ngày chạm `0,15%` số dư đầu ngày. Giới hạn lỗ ngày cứng là `1%`. Các lượt tháng 12 dùng để chọn ứng viên. Kỳ 10–11/12 được kiểm tra lại ở chế độ khởi tạo mới và giữ trạng thái. Lượt chính xét số lệnh, PF, net và từng nhóm setup. Cấu hình được chọn được kiểm tra tiếp trên hai đoạn lịch sử. [CSV các lượt chạy](./PF_Durability_Runs.csv) · [CSV tháng 12 theo ngày và setup](./PF_Durability_December.csv)

## So sánh trên kỳ liên tục 292 ngày

| Biến thể | Lệnh đóng | Net (USD) | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng v1.045 | 6.189 | +1.367,66 | 1,1949 | 2,3888% |
| TP SWEEP Sell `7 ATR` | 6.194 | +1.384,39 | 1,1972 | 2,3827% |
| TP SWEEP Sell `6,5 ATR` | 6.197 | +1.415,40 | 1,2020 | 2,3173% |
| TP `7 ATR` và ngân sách mềm `75%` cho PB23 và SWEEP | 6.216 | +1.357,30 | 1,1911 | 2,4122% |
| TP `6,5 ATR` và ngân sách mềm `75%` cho PB23 và SWEEP | 6.220 | +1.351,33 | 1,1900 | 2,4307% |

### Lựa chọn preset

`DurableSweepTP7` hạ TP của SWEEP Sell từ `8` xuống `7 ATR`. Vòng này dùng cùng EX5 v1.045. Preset đạt `21,2123` lệnh/ngày, win rate `88,0530%`, thêm `5` lệnh và `16,73 USD` so với đối chứng. Cả 10 nhóm theo cờ setup và các nhóm có lệnh thuần đều net dương. E01 thuần lãi `2,92 USD`, gồm Sell `+10,47 USD` và Buy `−7,55 USD`. Tính cả lệnh kết hợp, nhóm có cờ E01 Sell âm `5,81 USD`. SWEEP tăng net từ `921,27` lên `930,68 USD`. Journal ghi nhận đỉnh `5` vị thế mở cùng lúc, có lúc mở cả hai chiều, và `18.944` lần cập nhật trailing theo ticket. [Preset](./SP500ema-PF-Durability.set) · [CSV từng nhóm setup](./PF_Durability_Lanes.csv)

TP `6,5 ATR` có PF cao nhất `1,2020`, với E01 thuần `−1,67 USD`. TP `7 ATR` được chọn để giữ E01 thuần dương cùng mức cải thiện PF và tần suất. Các biến thể có net tháng 12 dương đều có PF toàn kỳ dưới đối chứng.

| Kỳ chạy riêng | Lệnh đóng | Lệnh/ngày | Net (USD) | PF |
| --- | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.394 | 16,3173 | +622,19 | 1,2271 |
| 01/09–07/12/2026 | 2.746 | 32,6905 | +707,97 | 1,1737 |

Kỳ đầu giữ nguyên số lệnh và giảm net `3,29 USD`. Kỳ cuối tăng `4` lệnh và thêm `12,60 USD` so với đối chứng chạy riêng. Trên lượt liên tục, `191/292` ngày đạt ít nhất 10 lệnh. Net còn `+1.330,93 USD` nếu bỏ lệnh thắng lớn nhất.

## Kiểm tra lại kỳ 10–11/12

| Trạng thái | v1.045 đối chứng — lệnh · net · PF | TP `7 ATR` — lệnh · net · PF |
| --- | --- | --- |
| Khởi tạo mới ngày 10/12 | 122 · +25,38 USD · 1,1426 | 122 · +25,38 USD · 1,1426 |
| Giữ trạng thái từ 01/12 | 120 · +33,66 USD · 1,2027 | 120 · +33,84 USD · 1,2038 |

Lượt TP `7 ATR` ghi `0` quyết định bị chặn bởi giới hạn lỗ ngày 10/12. E01 Sell thuần còn âm `−15,64 USD` khi khởi tạo mới và `−14,92 USD` khi mang trạng thái. Tính cả 01–11/12, cấu hình giảm lỗ `9,81 USD` xuống `−9,26 USD`. Riêng lệnh mở 01–09/12 còn lỗ `43,10 USD`. Journal ghi tick đến hết 11/12. Kỳ tháng 12 đã dùng để chẩn đoán, nên xác nhận ngoài mẫu và mục tiêu PF `1,50` vẫn còn mở. [CSV kỳ chẩn đoán](./PF_Durability_Stress.csv)

## Kiểm chứng

Đối chiếu Journal của `45` lượt Strategy Tester với `92.738` lượt đóng vị thế. Preset đủ `140` đầu vào và đã nạp ở `200 ms`. SHA-256 của preset là `86C45022B5394FD1FA5050CB22031C83C1496F6E33D96E7142699461E43BE87C`. SHA-256 của EX5 là `78AA2C495D1BD04A55161711B6FF1FFC9294D048BDAE98EDBA2184195FC94443`.
