# SP500ema — Vòng thử hai quy tắc giảm rủi ro vị thế đầu

**Bản `1.032` đạt PF `1,1668`, net `+918,18 USD` và `3.253` lệnh đóng ở `200 ms`.** So với `1.031`, net tăng `34,03 USD`, số lệnh tăng `9` và drawdown equity giảm từ `2,91%` xuống `2,45%`.

Đối chứng `1.031` đạt PF `1,1552`, net `+884,15 USD` và `3.244` lệnh đóng. Vòng này lấy `3.244` lệnh làm sàn trên cùng kỳ, ưu tiên PF cao hơn và kiểm tra net toàn EA lẫn nhóm bổ sung ở từng kỳ. [Báo cáo 1.031](./PF_Setup_Research_v1.031.md)

Điều kiện thử gồm `US500m M1`, tick thật `Exness-MT5Trial7`, độ trễ `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và ngân sách SL tổng `0,25%` equity. Kỳ liên tục 01/01–07/12/2026 có `292` ngày đủ dữ liệu. Hai lượt tách kỳ khởi tạo lại vốn và trạng thái. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

Lượt đối chứng `1.032` với một quy tắc Sell E04 tái lập PF, net và số lệnh của `1.031`. Journal đối chứng ghi `746` vị thế đầu Buy chỉ có PB23, net `−88,30 USD` toàn kỳ. Hai kỳ chạy riêng có net lần lượt là `−8,03` và `−76,95 USD`. Sell chỉ có PB200 có `66` vị thế đầu và net `−37,72 USD` toàn kỳ. Đây là hai nhóm chính được kiểm tra với quy tắc thứ hai.

## Kiểm thử quy tắc thứ hai

| Quy tắc thứ hai và hệ số | Lệnh đóng | Net toàn EA | PF |
| --- | ---: | ---: | ---: |
| Đối chứng với một quy tắc Sell E04 | 3.244 | +884,15 USD | 1,1552 |
| Buy chỉ có PB23, `85%` | 3.246 | +881,40 USD | 1,1582 |
| Buy chỉ có PB23, `78%` | 3.253 | +918,18 USD | 1,1668 |
| Buy chỉ có PB23, `70%` | 3.245 | +887,47 USD | 1,1626 |
| Buy chỉ có PB23, `55%` | 3.212 | +829,00 USD | 1,1548 |
| Buy có PB23, kể cả khi trùng setup khác, `70%` | 3.244 | +875,41 USD | 1,1606 |
| Sell chỉ có PB200, `70%` | 3.257 | +891,65 USD | 1,1569 |
| Sell có PB200, kể cả khi trùng setup khác, `70%` | 3.257 | +886,02 USD | 1,1560 |
| Buy chỉ có PB23, `76%` | 3.254 | +887,14 USD | 1,1608 |
| Buy chỉ có PB23, `80%` | 3.243 | +887,91 USD | 1,1607 |
| Buy chỉ có PB23, `82%` | 3.244 | +885,94 USD | 1,1598 |

## Cấu hình chốt

Chọn `PB23BuyExact78` vì có PF và net toàn kỳ cao nhất trong các ứng viên đủ số lệnh và có lãi ở cả hai nhóm vị thế ở từng kỳ. Hệ số Sell E04 là `0,55`. Hệ số cho vị thế đầu Buy chỉ có PB23 là `0,78`. Mức lỗ của nhóm Buy chỉ có PB23 giảm từ `88,30 USD` trên `746` vị thế xuống `68,73 USD` trên `731` vị thế. [Preset MT5](./SP500ema-PF-Paired.set)

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net toàn EA | PF toàn EA | Net bổ sung |
| --- | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 1.745 | 8,3894 | +201,25 USD | 1,1001 | +8,83 USD |
| 01/09–07/12/2026 | 1.512 | 18,0000 | +722,28 USD | 1,2095 | +10,72 USD |
| **01/01–07/12/2026, liên tục** | **3.253** | **11,1404** | **+918,18 USD** | **1,1668** | **+20,14 USD** |

PF kỳ đầu tăng từ `1,0814` lên `1,1001` và PF kỳ sau tăng từ `1,1969` lên `1,2095`. Kỳ đầu đạt `8,39` lệnh/ngày. Toàn kỳ có `138/292` ngày đạt ít nhất `10` lệnh và win rate `88,96%`. Các kỳ trên đều dùng dữ liệu nghiên cứu hồi cứu. Cấu hình chờ xác nhận trên tick độc lập.

## Xác minh

- Đối chiếu `23` lượt với `64.880` vị thế đóng qua các lượt với Journal ngày 11 và 12/12/2026. Các lượt dùng tick thật và `200 ms`. [CSV kết quả](./PF_Paired_Runs.csv)
- EA và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. MQL5 đạt `150/150` ca. SHA-256 EX5 là `DC09120B97DCA5A0C2AD64D9AE94B4DC9724D1590BE2FFF768645DBCAC9E6FD5`.
- Preset xuất `83` input của lượt toàn kỳ. SHA-256 preset là `C25834B03D425AC4E93047B0FB3209A631A1317B6B9AF09F71DBB35243AF2371`.
