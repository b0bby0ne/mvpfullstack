# SP500ema — Vòng tăng PF sau khi net bổ sung lên dương

**Bản `1.026` đạt PF `1,0986`, net `+588,30 USD` và `3.116` lệnh đóng ở `200 ms`.** Số lệnh tăng `10` so với bản `1.024`. Net của nhóm bổ sung là `+19,95 USD` và dương ở cả hai kỳ chạy riêng.

Đối chứng `1.024` đạt PF `1,0674`, net `+411,00 USD`, `3.106` lệnh và net bổ sung `+21,64 USD`. Vòng này yêu cầu PF cao hơn, ít nhất `3.106` lệnh đóng trên kỳ liên tục và net dương ở cả toàn EA lẫn nhóm bổ sung. [Báo cáo đối chứng](./Net_Recovery_Research_v1.024.md)

Giữ `US500m M1`, tick thật của `Exness-MT5Trial7`, độ trễ cố định `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và trần ngân sách SL tổng `0,25%` equity. Kỳ liên tục 01/01–07/12/2026 có `292` ngày đủ dữ liệu. Hai kỳ chạy riêng khởi tạo lại vốn và trạng thái. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Thoát lệnh theo thời gian giữ

Ghép thời điểm đóng trong Journal cho `3.105/3.106` vị thế đối chứng. `558` vị thế đầu đóng sau ít nhất một giờ có net `−2.519,57 USD`. Đây là cách phân nhóm theo thời điểm đóng đã xảy ra. Kết quả backtest cho thấy việc dùng thời gian giữ để thoát lệnh làm hiệu quả giảm, cả ở các thử nghiệm có điều kiện giá bất lợi và xác nhận EMA200.

| Cấu hình toàn kỳ | Lệnh đóng | Net toàn EA | PF |
| --- | ---: | ---: | ---: |
| Đối chứng | 3.106 | +411,00 USD | 1,0674 |
| Thoát ở 60 phút | 5.304 | −1.059,48 USD | 0,8868 |
| Thoát ở 120 phút | 4.447 | −619,55 USD | 0,9261 |
| Từ 180 phút, báo giá bất lợi và hai nến xác nhận EMA200 | 3.999 | −395,96 USD | 0,9494 |
| Từ 240 phút, báo giá bất lợi | 3.873 | −345,04 USD | 0,9548 |

## Phân bổ ngân sách theo nhánh

Vị thế đầu của nhánh SWEEP trong đối chứng có `503` lệnh đóng, net `+335,40 USD` và PF xấp xỉ `1,14`. Nhóm setup chuẩn và PB23 dự phòng có `2.444` lệnh, net `+53,96 USD` và PF xấp xỉ `1,01`. Các nhóm được ghép từ thông số SL/TP của lệnh gốc trong Journal. Vòng thử tiếp theo giảm phần ngân sách SL dành cho vị thế đầu ở nhóm setup chuẩn và đo ảnh hưởng lên PF, net và số lệnh. Quy tắc yêu cầu SL đã về giá mở trước khi bổ sung tiếp tục áp dụng.

| Tỷ trọng ở nhóm setup chuẩn | Lệnh đóng | Net toàn EA | Net bổ sung | PF |
| --- | ---: | ---: | ---: | ---: |
| `100%`, đối chứng tái lập trên `1.026` | 3.106 | +411,00 USD | +21,64 USD | 1,0674 |
| `50%` | 3.332 | +112,90 USD | +41,87 USD | 1,0226 |
| `70%` | 3.175 | +359,04 USD | +34,36 USD | 1,0690 |
| `75%` | 3.115 | +418,47 USD | +26,93 USD | 1,0794 |
| `80%` | 3.124 | +451,17 USD | +28,94 USD | 1,0830 |
| `85%` | 3.118 | +461,36 USD | +28,84 USD | 1,0824 |
| `75%`, chia ngân sách vị thế đầu và bổ sung `80/20` | 3.105 | +552,69 USD | +15,60 USD | 1,0924 |

Thử nghiệm chia `80/20` ở tỷ trọng chuẩn `75%` còn thiếu một lệnh so với đối chứng. Vì vậy các lượt kế tiếp kiểm tra một số thay đổi nhỏ quanh cấu hình này.

| Biến thể toàn kỳ | Lệnh đóng | Net toàn EA | Net bổ sung | PF |
| --- | ---: | ---: | ---: | ---: |
| Chia `79/21` | 3.108 | +543,10 USD | +9,34 USD | 1,0920 |
| Chia `80/20`, trần spread SWEEP `0,315 ATR` | 3.106 | +541,38 USD | +15,60 USD | 1,0902 |
| **Chia `80/20`, nghỉ `0` nến** | **3.116** | **+588,30 USD** | **+19,95 USD** | **1,0986** |

## Cấu hình chốt

Chọn `Standard75Primary80CD0` vì có PF và net toàn kỳ cao nhất trong nhóm đạt sàn `3.106` lệnh và có net dương cho cả EA lẫn nhóm bổ sung ở hai kỳ. Trong tổng ngân sách SL `0,25%` equity, vị thế đầu được phân bổ tối đa `0,20%` cho SWEEP và `0,15%` cho nhóm setup chuẩn. Vị thế bổ sung dùng tối đa `0,05%` và yêu cầu SL của vị thế đang mở đã về giá mở hoặc tốt hơn. Khoảng nghỉ `0` cho phép xét ở nến M1 kế tiếp. Trên mỗi nến EA chỉ gửi tối đa một yêu cầu vào lệnh. [Preset MT5](./SP500ema-PF-Next.set)

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net toàn EA | PF toàn EA | Net bổ sung |
| --- | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 1.672 | 8,0385 | +128,08 USD | 1,0575 | +16,20 USD |
| 01/09–07/12/2026 | 1.443 | 17,1786 | +452,91 USD | 1,1228 | +3,23 USD |
| **01/01–07/12/2026, chạy liên tục** | **3.116** | **10,6712** | **+588,30 USD** | **1,0986** | **+19,95 USD** |

Kỳ đầu có PF `1,0575`, thấp hơn mức `1,0741` của bản `1.024` trên cùng kỳ. Toàn kỳ có `96` lệnh bổ sung, PF của nhóm này là `1,7851`. Drawdown equity toàn EA là `3,90%`, tỷ lệ thắng là `88,35%` và có `132/292` ngày đạt ít nhất `10` lệnh. Kết quả đang ở giai đoạn nghiên cứu hồi cứu và chờ xác nhận trên tick độc lập.

## Xác minh

- Đối chiếu `60` lượt hoàn tất và `181.020` vị thế đóng qua các lượt với Journal, gồm số lệnh, net, PF và số liệu nhóm bổ sung. [CSV kết quả](./PF_Next_Runs.csv)
- Bản `1.026` và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. MQL5 đạt `150/150` ca. SHA-256 EX5 là `DD4AE939C9EC5CC7F4E7AC934A0D923F7DBB6B775720E85297EB06C633CB830B`.
- Preset có `71` input lấy từ đúng lượt chạy toàn kỳ. SHA-256 preset là `A24F715D4C8F7387308C0E9CB9086657E2EE33BF3B7DB3CA3B3B0332D14F6408`.
