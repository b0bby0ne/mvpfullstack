# SP500ema — Vòng thử ngân sách vị thế đầu theo giờ server

Đối chứng `1.032` đạt PF `1,1668`, net `+918,18 USD`, `3.253` lệnh đóng và net nhóm bổ sung `+20,14 USD`. Vòng này lấy `3.253` lệnh làm sàn trên cùng kỳ, ưu tiên PF cao hơn và kiểm tra net dương của toàn EA lẫn nhóm bổ sung ở từng kỳ. [Báo cáo 1.032](./PF_Paired_Research_v1.032.md)

Điều kiện thử gồm `US500m M1`, tick thật `Exness-MT5Trial7`, độ trễ `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và ngân sách SL tổng `0,25%` equity. Kỳ liên tục 01/01–07/12/2026 gồm `292` ngày đủ dữ liệu. Các lượt chạy riêng khởi tạo lại vốn và trạng thái. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Đối chiếu vị thế đầu theo giờ server

| Điều kiện lúc mở vị thế | Lệnh toàn kỳ | Net toàn kỳ | Net kỳ 01–08 | Net kỳ 09–07/12 |
| --- | ---: | ---: | ---: | ---: |
| Sell 00:00–04:00 | 239 | −77,51 USD | −112,69 USD | +34,29 USD |
| Sell 08:00–12:00 | 272 | −32,75 USD | −37,92 USD | +5,73 USD |
| Buy 12:00–16:00 | 432 | −9,15 USD | −72,62 USD | +65,02 USD |

Các khoảng giờ có cận cuối loại trừ và tính theo giờ server. Net trong bảng lấy từ các vị thế thực sự khớp của đối chứng. Quy tắc thử nghiệm nhân ngân sách vị thế đầu với hệ số nhỏ hơn hoặc bằng `1` theo chiều và giờ xét tín hiệu. Tester đo lại số lệnh khớp và net sau thay đổi khối lượng.

## Thử quy tắc theo giờ

| Nhóm vị thế đầu và hệ số | Lệnh đóng | Net toàn EA | PF |
| --- | ---: | ---: | ---: |
| Đối chứng tái lập trên `1.033` | 3.253 | +918,18 USD | 1,1668 |
| Sell 00:00–04:00, `85%` | 3.252 | +928,84 USD | 1,1707 |
| Sell 00:00–04:00, `70%` | 3.259 | +899,40 USD | 1,1658 |
| Sell 00:00–04:00, `55%` | 3.256 | +911,07 USD | 1,1698 |
| Sell 08:00–12:00, `85%` | 3.249 | +919,99 USD | 1,1697 |
| Sell 08:00–12:00, `70%` | 3.252 | +909,51 USD | 1,1704 |
| Sell 00:00–04:00 và 08:00–12:00, `85%` | 3.248 | +929,52 USD | 1,1735 |
| Sell 00:00–04:00 và 08:00–12:00, `70%` | 3.258 | +893,45 USD | 1,1700 |
| Buy 12:00–16:00, `85%` | 3.244 | +897,23 USD | 1,1673 |

Các mức `82%`, `88%` và `90%` cho riêng Sell 00:00–04:00 cho PF cao hơn đối chứng, với `3.251–3.252` lệnh. Khi mở rộng quy tắc setup Sell sang E04 hoặc PB200, cấu hình `85%` ở riêng giờ 00:00–04:00 đạt `3.268` lệnh, net `+920,68 USD` và PF `1,1698`. Áp dụng cùng hệ số `85%` cho hai khung giờ Sell đạt `3.263` lệnh, net `+923,55 USD` và PF `1,1730`.

## Cấu hình được chọn

Preset áp dụng hệ số `0,55` cho vị thế đầu Sell của E04 hoặc PB200 và `0,78` cho vị thế đầu Buy có tín hiệu đúng PB23. Hệ số theo giờ `0,85` áp dụng thêm cho vị thế đầu Sell vào 00:00–04:00 và 08:00–12:00 giờ server. Khi cùng khớp quy tắc Sell theo setup và theo giờ, hai hệ số nhân với nhau. [Preset MT5](./SP500ema-PF-Session.set)

| Kỳ chạy | Ngày | Lệnh đóng | Lệnh/ngày | PF | Net EA | Net nhóm bổ sung |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 01/01–07/12/2026 | 292 | 3.263 | 11,1747 | 1,1730 | +923,55 USD | +20,17 USD |
| 01/01–31/08/2026 | 208 | 1.756 | 8,4423 | 1,1151 | +222,20 USD | +8,76 USD |
| 01/09–07/12/2026 | 84 | 1.511 | 17,9881 | 1,2101 | +705,03 USD | +10,70 USD |

Toàn kỳ tăng `10` lệnh và `5,37 USD` net so với `1.032`. Drawdown equity giảm từ `2,4468%` xuống `2,1512%`, win rate từ `88,9640%` xuống `88,9059%` và số ngày đạt 10 lệnh tăng từ `138` lên `142` trên `292` ngày. Kỳ tháng 1–8 còn dưới 10 lệnh/ngày. Kỳ tháng 9–12 giảm `17,25 USD` net với PF tăng từ `1,2095` lên `1,2101`. Cả hai kỳ còn cách mốc PF `1,5` và đều thuộc dữ liệu đã dùng để chọn cấu hình. Kết quả chờ kiểm chứng trên dữ liệu tick độc lập.

## Kiểm tra tái lập

- Đối chiếu `30` lượt Strategy Tester với Journal, tổng `84.654` vị thế đóng qua các lượt. [Dữ liệu vòng thử](./PF_Session_Runs.csv)
- Biên dịch EA và bộ kiểm thử với `0` lỗi, `0` cảnh báo. Bộ kiểm thử MT5 đạt `150/150`.
- Preset có `86` tham số khớp cấu hình đã chạy. SHA-256 của preset là `7F170FF294B48887F913498DBE203B642AEDF39020AAC7083B75A371832C5440` và của EA `1.033` là `CB972F8384BC17B9E732D84A1CAB0CEF26B045EA740BBEF16AFA5F46890002E2`.
