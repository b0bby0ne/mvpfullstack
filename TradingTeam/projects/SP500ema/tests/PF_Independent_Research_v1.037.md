# SP500ema — Vị thế độc lập và net theo setup

Vòng này dùng đối chứng `1.033` với `3.263` lệnh đóng, `11,1747` lệnh/ngày, PF `1,1730` và lãi ròng `+923,55 USD`. Mục tiêu là giữ ít nhất số lệnh của đối chứng và đưa net của các setup lên dương trong cấu hình nhiều vị thế. [Đối chứng](./PF_Session_Research_v1.033.md)

## Vị thế độc lập

Trong Strategy Tester hedging, mỗi vị thế có ticket, SL, TP và thời điểm dời trailing riêng. Buy và Sell có thể cùng tồn tại. Bộ lọc trùng tín hiệu tiếp tục gộp các setup khớp cùng chiều trên một nến vào một vị thế. EA dùng một trần rủi ro tổng theo symbol và magic, với giới hạn lỗ thực hiện trong ngày vẫn là `1%`. Chế độ hedging độc lập chỉ gửi lệnh trong Tester. [Đặc tả triển khai](../docs/Tester_Spec_v0.1.md)

Backtest dùng `US500m M1`, tick thật `Exness-MT5Trial7`, độ trễ `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và ngân sách SL tổng `0,25%` equity. Kỳ liên tục từ 01/01 đến 07/12/2026 có `292` ngày đủ dữ liệu. Hai kỳ chạy riêng khởi tạo lại vốn và trạng thái tại ngày bắt đầu.

## Kết quả tìm cấu hình

`1.034` tái lập đối chứng chính xác khi tắt chế độ độc lập. Khi mở tối đa bốn vị thế với phần ngân sách mỗi vị thế `65%`, số lệnh lên `7.562` và net xuống `−103,30 USD`. Giảm SL đồng loạt của các setup yếu xuống `8`, `5` hoặc `3 ATR` tăng thêm tần suất và làm kết quả toàn EA suy giảm.

Lọc giờ cho PB23 Buy và PB200 Sell trong `1.035` đưa lane PB23 lên `+101,23 USD`, gồm `+51,54 USD` từ PB23 Buy. Bước `1.036` bổ sung bộ lọc PB200 Buy, E05 và SL riêng cho E07. Biến thể `BalancedE07` đưa E07 lên `+27,98 USD` trên `57` vị thế. Các lane khác dương trên toàn kỳ ngoại trừ SWEEP `−197,87 USD`. Bản `1.037` thử bộ lọc giờ riêng cho SWEEP Buy/Sell và điều kiện loại tín hiệu trùng `E04+E05`.

## Cấu hình được chọn

`ScopedFourTightE05` đạt `5.935` lệnh đóng, `20,3253` lệnh/ngày, PF `1,1089`, win rate `88,0371%`, lãi ròng `+833,49 USD` và drawdown equity `4,2058%`. So với đối chứng, số lệnh tăng `2.672`, lãi ròng giảm `90,06 USD`, PF giảm từ `1,1730` và drawdown tăng từ `2,1512%`. Bốn biến thể có lãi ròng cao hơn vẫn còn setup âm. Biến thể có lãi cao nhất đạt `+1.033,92 USD` với E04 riêng lỗ `−6,93 USD`.

- Tối đa `4` vị thế độc lập, mỗi vị thế dùng tối đa `80%` ngân sách SL chung trước các hệ số theo setup và giờ. Journal ghi nhận đỉnh `4` vị thế, Buy và Sell cùng tồn tại và `17.684` lần dời SL được xác nhận theo ticket.
- PB23 Buy chỉ mở từ 08:00 đến 12:00. PB200 Buy xét từ 04:00 đến 12:00 và 20:00 đến 24:00, PB200 Sell từ 00:00 đến 04:00. Giờ tính theo server và cận cuối được loại trừ.
- SWEEP Buy xét từ 00:00 đến 12:00 và 16:00 đến 20:00, SWEEP Sell từ 04:00 đến 08:00 và 12:00 đến 24:00. E05 xét từ 00:00 đến 08:00 và bỏ tín hiệu đồng thời khớp E04.
- E07 dùng retest tối đa `5` nến, SL `1,50 ATR`, TP tại EMA200 và điều kiện lời/lỗ dự kiến tối thiểu `1,50`. [Preset đã kiểm thử](./SP500ema-PF-Independent.set)

## Net theo setup toàn kỳ

| Setup | Lệnh riêng | Net lệnh riêng (USD) | PF lệnh riêng | Lệnh có setup | Net lệnh có setup (USD) |
| --- | ---: | ---: | ---: | ---: | ---: |
| PB23 | 2.820 | +121,14 | 1,0513 | 3.032 | +186,18 |
| PB200 | 61 | +32,54 | 2,8531 | 183 | +90,95 |
| E01 | 926 | +38,55 | 1,0466 | 1.107 | +131,11 |
| E02 | 90 | +0,63 | 1,0057 | 90 | +0,63 |
| E03 | 4 | +4,47 | — | 4 | +4,47 |
| E04 | 400 | +50,55 | 1,1583 | 733 | +171,53 |
| E05 | — | — | — | 5 | +2,71 |
| E06 | — | — | — | 55 | +16,34 |
| E07 | 57 | +27,93 | 1,2236 | 57 | +27,93 |
| SWEEP | 1.131 | +390,29 | 1,1092 | 1.131 | +390,29 |

Nhóm khớp nhiều setup có `446` lệnh riêng của nhóm, net `+167,39 USD` và PF `1,5252`. Các dòng trong cột “Lệnh có setup” có thể giao nhau. E05 và E06 chỉ có lệnh cùng setup khác trong preset này. E03 và E05 có mẫu nhỏ, còn E02 chỉ cao hơn hòa vốn `0,63 USD`. [CSV theo setup và chiều](./PF_Independent_Lanes.csv)

## Hai kỳ chạy riêng

| Kỳ backtest | Ngày hợp lệ | Lệnh đóng | Lệnh/ngày | Net toàn EA (USD) | PF |
| --- | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 208 | 3.238 | 15,5673 | +370,60 | 1,1246 |
| 01/09–07/12/2026 | 84 | 2.685 | 31,9643 | +455,60 | 1,1003 |

Một số lane vẫn âm khi tách kỳ. SWEEP lỗ `120,20 USD` trong kỳ tháng 1–8. Trong kỳ tháng 9–12, lệnh riêng PB23 và E02 lần lượt lỗ `38,71 USD` và `4,79 USD`, còn lệnh có E06 lỗ `8,51 USD`. E03 và E05 chỉ xuất hiện trong kỳ đầu. Hai kỳ đều lấy từ dữ liệu hồi cứu đã dùng để chọn cấu hình. [Chi tiết hai kỳ theo setup](./PF_Independent_Lanes.csv)

## Kiểm chứng

Đối chiếu Journal cho `36` lượt backtest, gồm `229.174` vị thế đóng cộng qua các lượt. EA và bộ kiểm thử được biên dịch với `0` lỗi và `0` cảnh báo. Bộ kiểm thử MT5 đạt `150/150`. Preset lưu `106` tham số khớp cấu hình backtest, SHA-256 `EE36DBBCF819C1C829C90B632B19E6AFE2096F60BB7F438C23CE8EE33AD56613`. SHA-256 của EA `1.037` là `DA9AD158641FF1D40206E4B58831728B7DC2520D48F091FC7786C4D42176373C`. [CSV các lượt backtest](./PF_Independent_Runs.csv)
