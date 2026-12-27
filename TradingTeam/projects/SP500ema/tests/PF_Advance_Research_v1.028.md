# SP500ema — Vòng kiểm thử chu kỳ ATR quản lý lệnh

**Bản `1.028` đạt PF `1,1302`, net `+747,98 USD` và `3.152` lệnh đóng ở `200 ms`.** Nhóm bổ sung đạt `+20,36 USD` và dương ở cả hai kỳ chạy riêng.

Đối chứng `1.027` đạt PF `1,1281`, net `+736,25 USD`, `3.151` lệnh đóng và net nhóm bổ sung `+18,22 USD`. Vòng này đặt sàn `3.151` lệnh trên cùng kỳ, ưu tiên PF cao hơn và net dương của toàn EA lẫn nhóm bổ sung. [Báo cáo 1.027](./PF_Continuation_Research_v1.027.md)

Dùng `US500m M1`, tick thật của `Exness-MT5Trial7`, độ trễ cố định `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và ngân sách SL tổng `0,25%` equity. Kỳ liên tục 01/01–07/12/2026 có `292` ngày đủ dữ liệu tín hiệu. Hai kỳ tách riêng bắt đầu với vốn và trạng thái mới. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Các hướng đã thử

Nới SL SWEEP từ `3,25` lên `3,50`, `3,75` hoặc `4,00 ATR` làm PF và số lệnh giảm. Tăng riêng bước trailing từ `0,25` lên `0,30 ATR` đạt PF `1,1308` và net `+751,64 USD`, với `3.150` lệnh. Các lượt kế tiếp đo một số trần spread gần cấu hình này.

Bản `1.028` hỗ trợ chu kỳ riêng cho ATR quản lý lệnh. Chu kỳ quản lý lấy ATR ở nến M1 đã đóng. Tín hiệu và các điều kiện thực thi tại entry dùng ATR14. Khi chọn chu kỳ `14`, bản mới tái sử dụng bộ ATR của tín hiệu.

| Chu kỳ ATR quản lý | Lệnh đóng | Net toàn EA | PF |
| --- | ---: | ---: | ---: |
| `8` | 3.277 | +490,82 USD | 1,0825 |
| `10` | 3.189 | +713,09 USD | 1,1233 |
| `11` | 3.183 | +743,59 USD | 1,1286 |
| `12` | 3.178 | +751,49 USD | 1,1297 |
| `13` | 3.176 | +658,31 USD | 1,1140 |
| `14`, tái lập đối chứng | 3.151 | +736,25 USD | 1,1281 |
| `18` | 3.105 | +473,68 USD | 1,0823 |
| `22` | 3.114 | +522,19 USD | 1,0909 |
| `28` | 3.123 | +501,32 USD | 1,0875 |
| `35` | 3.178 | +461,26 USD | 1,0788 |

Khi dùng ATR10 với bước trailing `0,30 ATR`, tần suất lên `3.190` lệnh và PF đạt `1,1288`. Giữ ATR14, bước `0,30 ATR` và trần spread chuẩn `0,358 ATR` cho `3.152` lệnh, PF `1,1302` và net `+747,98 USD`. Tăng SL SWEEP lên `3,30 ATR` với cùng trailing và spread đưa PF lên `1,1359`, với `3.147` lệnh.

Ba lượt xác nhận với spread từ `0,359` đến `0,360 ATR` và SL SWEEP `3,28–3,30 ATR` đạt `3.163–3.169` lệnh, PF từ `1,1206` đến `1,1277`. ATR12 đạt nhiều hơn `26` lệnh và cao hơn `3,51 USD` net so với cấu hình chốt, với PF `1,1297` và net bổ sung `+8,84 USD`.

## Cấu hình chốt

Chọn `Step030Spread0358` vì có PF cao nhất trong nhóm đủ số lệnh và lãi cả toàn EA lẫn nhóm bổ sung ở mỗi kỳ. Trailing dùng ATR14, kích hoạt `1,25 ATR`, khoảng cách `0,90 ATR` và bước `0,30 ATR`. Trần spread nhóm chuẩn là `0,358 ATR`. SL SWEEP là `3,25 ATR`. [Preset MT5](./SP500ema-PF-Advance.set)

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net toàn EA | PF toàn EA | Net bổ sung |
| --- | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 1.703 | 8,1875 | +164,68 USD | 1,0755 | +13,95 USD |
| 01/09–07/12/2026 | 1.450 | 17,2619 | +580,99 USD | 1,1657 | +5,44 USD |
| **01/01–07/12/2026, liên tục** | **3.152** | **10,7945** | **+747,98 USD** | **1,1302** | **+20,36 USD** |

So với `1.027`, net toàn kỳ tăng `11,73 USD`, số lệnh tăng `1` và drawdown equity giảm từ `3,26%` xuống `3,15%`. PF kỳ đầu giảm từ `1,0792` xuống `1,0755`, còn kỳ sau tăng từ `1,1599` lên `1,1657`. Kỳ đầu đạt `8,19` lệnh/ngày. Cấu hình đang chờ xác nhận trên tick độc lập.

## Xác minh

- Đối chiếu `33` lượt và `94.901` vị thế đóng qua các lượt với Journal. Các lượt dùng tick thật và `200 ms`. [CSV kết quả](./PF_Advance_Runs.csv)
- EA và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. MQL5 đạt `150/150` ca. SHA-256 EX5 là `4A54B7B9A0DFAB7CE83AC83BE9C1A9DCC9C1B41B6EDBB727292AEB8E20F46E3D`.
- Preset xuất `74` input của lượt toàn kỳ. SHA-256 preset là `8CBB0EEC85408B5FC3EB5D45B0DAE9DDBE3443F517CF6D62A104AC63B7D7F968`.
