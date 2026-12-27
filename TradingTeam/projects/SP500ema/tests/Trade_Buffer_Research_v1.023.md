# SP500ema — Vùng đệm tần suất cho vòng tăng PF

**Bản `1.023` đạt `13,3219` lệnh/ngày, tăng `33,13%`, với net `+285,04 USD` ở `200 ms`.** Cấu hình được chọn chia ngân sách SL `72/28` và có net dương ở cả hai kỳ chạy riêng.

Mốc đối chứng `1.021` có `2.922` vị thế đóng trong `292` ngày giao dịch, tương đương `10,0068` lệnh/ngày. Làm tròn lên `2.922 × 1,30` cho ngưỡng `3.799` vị thế đóng. Tỷ lệ tăng được tính trực tiếp theo số vị thế trên cùng giai đoạn. [Báo cáo đối chứng](./Frequency_Net_Research_v1.021.md)

## Điều kiện kiểm thử

Chạy `US500m M1` trên dữ liệu tick của broker `Exness-MT5Trial7`, chế độ tick thật và độ trễ thực thi cố định `200 ms`. Đặt vốn mô phỏng `10.000 USD`, đòn bẩy `1:100`, ngân sách SL `0,25%` equity và ngưỡng chặn lệnh mới khi lỗ đã thực hiện trong ngày đạt `1%`. Tần suất lấy số vị thế đóng chia cho số ngày đủ dữ liệu tín hiệu, bao gồm ngày không phát sinh giao dịch. Tổng liên tục và từng kỳ được chạy từ trạng thái đầu kỳ riêng. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Những thay đổi đã đo được

| Cấu hình chạy liên tục | Lệnh đóng | Lệnh/ngày | Net | PF |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng `1.021`, tái lập trên `1.023` | 2.922 | 10,0068 | +372,14 USD | 1,0255 |
| SWEEP rút từ 5 xuống 3 nến | 3.143 | 10,7637 | −676,94 USD | 0,9587 |
| Bổ sung PB23/PB200 dưới ngưỡng spread, một vị thế | 3.221 | 11,0308 | +101,69 USD | 1,0086 |
| Bổ sung PB23 dưới ngưỡng spread, trailing `1,20 / 0,80 ATR`, một vị thế | 3.506 | 12,0068 | +27,94 USD | 1,0026 |
| Bổ sung PB23/PB200, tối đa hai vị thế, chia ngân sách `50/50` | 3.966 | 13,5822 | +8,30 USD | 1,0012 |
| Bổ sung PB23 dưới ngưỡng spread, tối đa hai vị thế, chia ngân sách `75/25` | 3.821 | 13,0856 | +201,64 USD | 1,0238 |
| Cùng nhánh PB23, chia ngân sách `80/20` | 3.714 | 12,7192 | +265,26 USD | 1,0297 |
| Cùng nhánh PB23, chia ngân sách `70/30` | 3.933 | 13,4692 | +274,19 USD | 1,0337 |
| **Cùng nhánh PB23, chia ngân sách `72/28`** | **3.890** | **13,3219** | **+285,04 USD** | **1,0345** |
| Chia ngân sách `70/30`, SL chuẩn `14 ATR`, trailing `1,25 / 0,85 ATR` | 3.694 | 12,6507 | +533,53 USD | 1,0852 |

Khi dưới ngưỡng spread `0,50` điểm, nhánh `SWEEP` 5 nến tiếp tục dùng EMA M5 đã đóng. Nến không có tín hiệu `SWEEP` có thể phát tín hiệu PB23 dự phòng. Khi có vị thế đang mở, một entry bổ sung cần tín hiệu mới trên nến khác, cùng chiều và vị thế hiện tại đạt ngưỡng lãi theo Bid/Ask. Mỗi ticket được trailing riêng. EA tính khối lượng theo phần ngân sách SL của từng vị thế và kiểm tra tổng lỗ ước tính tại SL trước khi gửi lệnh.

## Cấu hình chốt

Trong các lượt toàn kỳ đạt `3.799` lệnh và net dương, `TunePB23Share72` cho net cao nhất. Cả hai kỳ chạy riêng cũng có net dương. Ngân sách danh nghĩa tại SL là `0,18%` equity cho vị thế đầu và `0,07%` cho vị thế bổ sung. Vị thế đang mở cần có lãi theo báo giá từ `0 ATR`. Hai nhánh giữ trailing `1,5 / 1,0 ATR` với bước `0,25 ATR` và khoảng nghỉ một nến. Nhóm setup chuẩn, gồm PB23 dự phòng, dùng SL/TP `12 / 5 ATR` và trần spread `0,35 ATR`. `SWEEP` dùng SL/TP `3 / 6 ATR` và trần spread `0,31 ATR`. [Preset MT5 đã kiểm thử](./SP500ema-Trade-Buffer.set)

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 2.164 | 10,4038 | +3,94 USD | 1,0010 | 5,07% |
| 01/09–07/12/2026 | 1.726 | 20,5476 | +281,03 USD | 1,0627 | 2,47% |
| **01/01–07/12/2026, chạy liên tục** | **3.890** | **13,3219** | **+285,04 USD** | **1,0345** | **6,22%** |

Win rate toàn kỳ là `85,50%`. Có `134/292` ngày đạt ít nhất `13` lệnh. Kỳ đầu chỉ lãi `3,94 USD`. Khi bỏ lệnh thắng lớn nhất, net kỳ đầu là `−60,23 USD` và net toàn kỳ còn `+220,87 USD`. Tần suất và P&L đang được đo trên dữ liệu hồi cứu đã dùng để chọn cấu hình.

Toàn kỳ có thêm `968` vị thế so với bản `1.021` và dư `970` vị thế so với mốc `10` lệnh/ngày trên cùng `292` ngày. Journal ghi `1.077` vị thế bổ sung đóng với net `−120,38 USD`. Nhóm này là đối tượng sàng lọc cho vòng tăng PF. Mỗi thay đổi cần chạy lại để đo số vị thế thực tế sau khi lọc, vì việc bỏ một entry có thể làm phát sinh các entry khác.

## Xác minh

- Đối chiếu `66` lượt tester và `199.474` vị thế đóng qua các lượt với Journal, gồm số lệnh, net, PF và win rate. Mỗi lượt dùng chế độ tick thật và độ trễ `200 ms`. [CSV kết quả](./Trade_Buffer_Runs.csv)
- Build `1.023` và bộ kiểm thử có `0` lỗi, `0` cảnh báo. MQL5 đạt `150/150` ca. SHA-256 EX5 là `0283C9436DDD23967E3A2050EEC7499AAA415FD6A0B0DD23437A18CEBBA979AB`.
- Preset xuất `60` input từ đúng lượt chạy toàn kỳ đã kiểm thử. SHA-256 preset là `D2298093E8583E3C5234B9FC553C0775197E6441E5994FED67381D77F2EE1D17`. Cấu hình đã được nạp trong Strategy Tester `US500m M1` với độ trễ `200 ms` và Tester đang ở trạng thái chờ.
