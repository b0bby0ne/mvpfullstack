# SP500ema — Vòng phân bổ rủi ro vị thế đầu theo setup

**Bản `1.031` đạt PF `1,1552`, net `+884,15 USD` và `3.244` lệnh ở `200 ms`.** So với `1.030`, net tăng `61,12 USD`, số lệnh tăng `66` và drawdown equity giảm từ `3,32%` xuống `2,91%`.

Đối chứng `1.030` đạt PF `1,1439`, net `+823,03 USD`, `3.178` lệnh đóng và net bổ sung `+15,76 USD`. Vòng này đặt sàn `3.178` lệnh trên cùng kỳ, ưu tiên PF cao hơn và yêu cầu net dương ở cả hai nhóm vị thế trên các kỳ xác nhận. [Báo cáo 1.030](./PF_Entry_Research_v1.030.md)

Điều kiện backtest là `US500m M1`, tick thật của `Exness-MT5Trial7`, độ trễ `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và ngân sách SL tổng `0,25%` equity. Kỳ liên tục 01/01–07/12/2026 gồm `292` ngày đủ dữ liệu tín hiệu. Lượt chạy riêng khởi tạo lại vốn và trạng thái. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Nhóm vị thế đầu theo setup

Bản `1.031` ghi mask setup lúc mở vị thế để đối chiếu net trong Journal. Với hệ số giảm khối lượng tắt, số lệnh, PF và net tái lập đối chứng ở cả ba lượt. Một vị thế có thể mang nhiều setup. Các dòng trong bảng có thể giao nhau và được dùng để chọn nhóm cần kiểm thử lại bằng Strategy Tester.

| Điều kiện của vị thế đầu | Lệnh toàn kỳ | Net toàn kỳ | PF toàn kỳ | Net kỳ 01–08 | Net kỳ 09–07/12 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Có E04, Sell | 190 | −138,63 USD | 0,6515 | −133,77 USD | −4,86 USD |
| Có PB23, Buy | 746 | −59,01 USD | 0,9381 | +19,31 USD | −76,07 USD |
| Có PB200, Sell | 82 | −27,08 USD | 0,8022 | −44,73 USD | +17,65 USD |

Chọn thử nhóm Sell có E04, nhóm Buy có PB23 và nhóm Sell có E04 hoặc PB200. Hệ số chỉ giảm ngân sách SL của vị thế đầu sau khi xác định nhánh và chiều. Điều kiện vào lệnh vẫn đi qua các bộ lọc báo giá, khối lượng tối thiểu và ngân sách chung.

## Các mức giảm khối lượng

| Điều kiện và hệ số vị thế đầu | Lệnh đóng | Net toàn EA | PF |
| --- | ---: | ---: | ---: |
| Đối chứng | 3.178 | +823,03 USD | 1,1439 |
| Sell E04, `85%` | 3.178 | +843,68 USD | 1,1488 |
| Sell E04, `70%` | 3.239 | +826,88 USD | 1,1440 |
| Sell E04, `55%` | 3.244 | +884,15 USD | 1,1552 |
| Buy PB23, `70%` | 3.182 | +835,64 USD | 1,1523 |
| Sell E04 hoặc PB200, `70%` | 3.252 | +842,47 USD | 1,1470 |
| Sell E04, `42%` | 3.268 | +879,42 USD | 1,1529 |
| Sell E04, `50%` | 3.276 | +871,01 USD | 1,1512 |
| Sell E04, `60%` | 3.241 | +879,88 USD | 1,1542 |

## Cấu hình chốt

Chọn `Cohort1Size55`, chỉ áp dụng hệ số `0,55` lên ngân sách SL của vị thế đầu Sell có E04. Nhóm này từ `190` lệnh và net `−138,63 USD` xuống `156` lệnh và net `−62,10 USD`. Cấu hình đạt PF và net toàn kỳ cao nhất trong các ứng viên đủ số lệnh và có cả net toàn EA lẫn net bổ sung dương ở hai kỳ riêng. [Preset MT5](./SP500ema-PF-Setup.set)

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net toàn EA | PF toàn EA | Net bổ sung |
| --- | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 1.736 | 8,3462 | +171,80 USD | 1,0814 | +8,82 USD |
| 01/09–07/12/2026 | 1.502 | 17,8810 | +693,81 USD | 1,1969 | +9,08 USD |
| **01/01–07/12/2026, liên tục** | **3.244** | **11,1096** | **+884,15 USD** | **1,1552** | **+18,42 USD** |

Kỳ đầu tăng PF từ `1,0558` lên `1,0814` và đạt `8,35` lệnh/ngày. Kỳ sau tăng net `4,51 USD`, với PF giảm từ `1,2013` xuống `1,1969`. Toàn kỳ có `137/292` ngày đạt ít nhất `10` lệnh và win rate `88,93%`. Cấu hình chờ xác nhận trên tick độc lập.

## Xác minh

- Đối chiếu `32` lượt và `83.343` vị thế đóng qua các lượt với Journal. Các lượt dùng tick thật và `200 ms`. [CSV kết quả](./PF_Setup_Runs.csv)
- EA và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. MQL5 đạt `150/150` ca. SHA-256 EX5 là `22456F451497004D874ECEC59C20971FBD38A806140FDD5BAFC01C4EA8C15EF5`.
- Preset xuất `79` input của lượt toàn kỳ. SHA-256 preset là `C5C5E362DA26DC653A1EB81A40821AC84539DB919C0B712E1C7E6E223BE27F35`.
