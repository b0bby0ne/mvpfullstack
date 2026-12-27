# SP500ema — Vòng kiểm thử thời điểm xét entry

**Bản `1.030` đạt PF `1,1439`, net `+823,03 USD` và `3.178` lệnh đóng ở `200 ms`.** So với `1.028`, net tăng `75,05 USD` và số lệnh tăng `26` trên cùng kỳ.

Đối chứng `1.028` đạt PF `1,1302`, net `+747,98 USD`, `3.152` lệnh đóng và net nhóm bổ sung `+20,36 USD`. Vòng này lấy `3.152` lệnh làm sàn trên cùng kỳ và ưu tiên PF cao hơn, với net toàn EA và nhóm bổ sung dương ở cả hai kỳ riêng. [Báo cáo 1.028](./PF_Advance_Research_v1.028.md)

Dùng `US500m M1`, tick thật của `Exness-MT5Trial7`, độ trễ thực thi cố định `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100`, ngân sách SL tổng `0,25%` equity và số ngày đủ dữ liệu tín hiệu là `292` trên kỳ liên tục 01/01–07/12/2026. Các lượt tách kỳ khởi tạo lại vốn và trạng thái. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Chờ cố định từ đầu nến

Lượt `0` giây của bản `1.029` tái lập đủ PF, net và số lệnh đối chứng. Các lượt chờ `1`, `2`, `3`, `5`, `8`, `12` và `20` giây đạt PF từ `1,0140` đến `1,0831`. Chờ `3` giây tạo `3.224` lệnh và net `+448,69 USD`. Các mốc này dời thời gian đánh giá tín hiệu từ nến đã đóng. Độ trễ thực thi sau lúc gửi yêu cầu vẫn là `200 ms`.

## Xét lại khi spread vượt trần

Bản `1.030` thử đợi tick khác khi có setup và báo giá đang vượt trần spread. Sau khi đạt mốc chờ, EA đánh giá với báo giá hiện tại và áp dụng các điều kiện thực thi của nhánh. Các phương án thử kết hợp thời hạn chờ và trần spread chuẩn khác nhau.

| Chờ spread và trần spread chuẩn | Lệnh đóng | Net toàn EA | PF |
| --- | ---: | ---: | ---: |
| `0` giây, `0,358 ATR` | 3.152 | +747,98 USD | 1,1302 |
| `3` giây, `0,358 ATR` | 3.155 | +735,61 USD | 1,1279 |
| `8` giây, `0,358 ATR` | 3.170 | +716,95 USD | 1,1241 |
| `15` giây, `0,358 ATR` | 3.177 | +722,55 USD | 1,1250 |
| `25` giây, `0,358 ATR` | 3.180 | +702,93 USD | 1,1214 |
| `8` giây, `0,350 ATR` | 3.127 | +687,17 USD | 1,1195 |
| `15` giây, `0,350 ATR` | 3.132 | +704,78 USD | 1,1226 |
| `8` giây, `0,353 ATR` | 3.144 | +703,96 USD | 1,1222 |
| `8` giây, `0,355 ATR` | 3.149 | +694,75 USD | 1,1205 |

Kết quả chờ spread cao nhất về PF là `1,1279`. Lượt đối chiếu tiếp theo dùng thời điểm vào gốc và kiểm tra các cấu hình ATR, SL SWEEP và trailing gần mốc đối chứng.

## Phối hợp ATR quản lý lệnh, SL SWEEP và bước trailing

| Cấu hình toàn kỳ | Lệnh đóng | Net toàn EA | Net bổ sung | PF |
| --- | ---: | ---: | ---: | ---: |
| ATR12, SL SWEEP `3,30 ATR`, bước `0,25 ATR`, trần spread chuẩn `0,357 ATR` | 3.173 | +771,30 USD | +8,95 USD | 1,1350 |
| ATR12, SL SWEEP `3,25 ATR`, bước `0,30 ATR` | 3.181 | +804,42 USD | +15,96 USD | 1,1386 |
| ATR12, SL SWEEP `3,30 ATR`, bước `0,30 ATR` | 3.178 | +823,03 USD | +15,76 USD | 1,1439 |
| ATR10, SL SWEEP `3,30 ATR`, bước `0,30 ATR` | 3.189 | +777,58 USD | +4,62 USD | 1,1361 |

## Cấu hình chốt

Chọn `Trail12SweepSL330Step030` vì có PF và net toàn kỳ cao nhất trong các ứng viên đủ số lệnh và có hai nhóm net dương ở từng kỳ riêng. Cấu hình xét tick hợp lệ đầu tiên của nến, dùng ATR12 cho trailing với kích hoạt `1,25 ATR`, khoảng cách `0,90 ATR` và bước `0,30 ATR`. SL SWEEP là `3,30 ATR` tính theo ATR14 của tín hiệu. Trần spread chuẩn là `0,358 ATR`. [Preset MT5](./SP500ema-PF-Entry.set)

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net toàn EA | PF toàn EA | Net bổ sung |
| --- | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 1.733 | 8,3317 | +125,73 USD | 1,0558 | +8,84 USD |
| 01/09–07/12/2026 | 1.443 | 17,1786 | +689,30 USD | 1,2013 | +6,71 USD |
| **01/01–07/12/2026, liên tục** | **3.178** | **10,8836** | **+823,03 USD** | **1,1439** | **+15,76 USD** |

Kỳ đầu tăng từ `8,19` lên `8,33` lệnh/ngày, với PF giảm từ `1,0755` xuống `1,0558`. Kỳ sau tăng PF từ `1,1657` lên `1,2013`. Drawdown equity toàn kỳ tăng từ `3,15%` lên `3,32%`. Net bổ sung toàn kỳ giảm từ `+20,36` xuống `+15,76 USD`. Cấu hình chờ xác nhận trên tick độc lập.

## Xác minh

- Đối chiếu `31` lượt và `88.669` vị thế đóng qua các lượt với Journal. Các lượt dùng tick thật và `200 ms`. [CSV kết quả](./PF_Entry_Runs.csv)
- EA và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. MQL5 đạt `150/150` ca. SHA-256 EX5 là `15075BE7AF79761E1329977DA7131EB69848983B9E859E5A138D287AED50D526`.
- Preset xuất `76` input của lượt toàn kỳ. SHA-256 preset là `D6BB6E5E67D4586D75BCDAD71C2CE0A995A8A9C562CD6298DFD5690AE8A584CD`.
