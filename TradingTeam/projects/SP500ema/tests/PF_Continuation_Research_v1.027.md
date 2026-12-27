# SP500ema — Vòng kiểm thử trailing theo nhánh

**Bản `1.027` đạt PF `1,1281`, net `+736,25 USD` và `3.151` lệnh đóng ở `200 ms`.** Tần suất đạt `10,7911` lệnh/ngày, tăng `35` lệnh trên cùng kỳ.

Đối chứng `1.026` đạt PF `1,0986`, net `+588,30 USD`, `3.116` lệnh đóng và net bổ sung `+19,95 USD`. Vòng này đo các thay đổi trailing, SL/TP và ngưỡng spread, với mốc ít nhất `3.116` lệnh trên cùng kỳ và net dương cho nhóm bổ sung. [Báo cáo 1.026](./PF_Next_Research_v1.026.md)

Giữ `US500m M1`, tick thật của `Exness-MT5Trial7`, độ trễ thực thi cố định `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và ngân sách SL tổng `0,25%` equity. Kỳ liên tục 01/01–07/12/2026 gồm `292` ngày đủ dữ liệu tín hiệu. Các kỳ tách riêng khởi tạo lại vốn và trạng thái. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Sàng lọc trailing chung

| Cấu hình toàn kỳ | Lệnh đóng | Net toàn EA | Net bổ sung | PF |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng 1.026 | 3.116 | +588,30 USD | +19,95 USD | 1,0986 |
| Trailing `1,30 / 0,95 ATR` | 3.025 | +602,14 USD | +15,36 USD | 1,1002 |
| Trailing `1,40 / 1,00 ATR` | 2.882 | +762,60 USD | −0,01 USD | 1,1271 |
| Trailing `1,25 / 0,90 ATR` | 3.116 | +609,57 USD | +20,70 USD | 1,1023 |
| Bước trailing `0,35 ATR` | 3.115 | +629,59 USD | +13,74 USD | 1,1058 |
| SL SWEEP `3,5 ATR` | 3.105 | +620,57 USD | +20,66 USD | 1,1122 |

Bản `1.027` cho phép chọn ngưỡng kích hoạt và khoảng cách trailing riêng cho các vị thế mở từ SWEEP. Nhánh được ghi ở lúc gửi lệnh để áp dụng đúng trailing cho từng ticket khi có hai vị thế.

Đặt riêng trailing SWEEP `1,25 / 0,85 ATR` bằng mức trailing chung tái lập đủ `3.116` lệnh, PF `1,0986` và net `+588,30 USD`. Kích hoạt sớm hơn ở `1,10 / 0,65 ATR` tăng lên `3.140` lệnh, với net xuống `+160,33 USD` và PF `1,0274`. Mức `1,45 / 0,95 ATR` nâng net lên `+637,95 USD` và PF `1,1034`, với `3.088` lệnh.

## Phối hợp SL SWEEP, trailing và spread

Phối hợp SL SWEEP `3,25 ATR` và trailing chung `1,25 / 0,90 ATR` nâng PF lên `1,1221` và net lên `+697,99 USD`, với `3.109` lệnh. Vòng xác nhận tiếp theo thử ba ngưỡng spread lân cận cho nhóm setup chuẩn. Cả ba đạt sàn số lệnh trên kỳ liên tục.

| Trần spread nhóm setup chuẩn | Lệnh đóng | Net toàn EA | Net bổ sung | PF |
| --- | ---: | ---: | ---: | ---: |
| `0,353 ATR` | 3.126 | +714,83 USD | +20,69 USD | 1,1248 |
| `0,355 ATR` | 3.131 | +703,61 USD | +17,50 USD | 1,1227 |
| `0,357 ATR` | 3.151 | +736,25 USD | +18,22 USD | 1,1281 |

## Cấu hình chốt

Chọn `Trail090SweepSL325Spread0357` vì đạt PF và net toàn kỳ cao nhất trong các ứng viên đủ số lệnh và có net dương của toàn EA lẫn nhóm bổ sung ở mỗi kỳ. Cấu hình dùng SL SWEEP `3,25 ATR`, trần spread nhóm chuẩn `0,357 ATR` và trailing chung `1,25 / 0,90 ATR` với bước `0,25 ATR`. Lệnh bổ sung yêu cầu SL của vị thế đang mở đã về giá mở hoặc tốt hơn. [Preset MT5](./SP500ema-PF-Continuation.set)

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net toàn EA | PF toàn EA | Net bổ sung |
| --- | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 1.702 | 8,1827 | +172,83 USD | 1,0792 | +13,76 USD |
| 01/09–07/12/2026 | 1.449 | 17,2500 | +560,08 USD | 1,1599 | +3,64 USD |
| **01/01–07/12/2026, liên tục** | **3.151** | **10,7911** | **+736,25 USD** | **1,1281** | **+18,22 USD** |

So với `1.026`, PF từng kỳ tăng từ `1,0575` lên `1,0792` và từ `1,1228` lên `1,1599`. Tần suất kỳ đầu đạt `8,18` lệnh/ngày. Drawdown equity toàn kỳ là `3,26%`, win rate `88,83%` và có `134/292` ngày đạt ít nhất `10` lệnh. Net nhóm bổ sung giảm `1,73 USD` trên toàn kỳ so với đối chứng. Cấu hình đang chờ xác nhận trên tick độc lập.

## Xác minh

- Đối chiếu `35` lượt và `96.171` vị thế đóng qua các lượt với Journal. Tất cả lượt dùng tick thật và `200 ms`. [CSV kết quả](./PF_Continuation_Runs.csv)
- EA và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. MQL5 đạt `150/150` ca. SHA-256 EX5 là `DBA85D2F8998CE59A5DADA55625C14B527A999B6DD57CD656165566E814F1B5B`.
- Preset xuất `73` input của lượt toàn kỳ. SHA-256 preset là `EB8D4BCA24D5CEC8DF715A826D27202ACFC6D362E89776A2A944821B01E59E13`.
