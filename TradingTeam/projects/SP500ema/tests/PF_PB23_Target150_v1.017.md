# SP500ema — Kiểm tra PF 1,5 ở độ trễ 200 ms

Build `1.017` đã vượt PF `1,5` trên cả hai kỳ hồi cứu và trên một lượt chạy liên tục. Đồng thời, cấu hình giữ số lệnh trên các mốc đối chứng. Bước xác nhận trên tick độc lập vẫn còn thiếu dữ liệu.

## Điều kiện kiểm tra

Giữ `US500m M1`, tick của `Exness-MT5Trial7`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và rủi ro `0,25%` equity. Strategy Tester xác nhận trường `Delays` là `200 ms` trước từng lượt. Giữ mốc số giao dịch đóng tối thiểu `63` trong tháng 1–8/2026 và `97` trong kỳ 01/09–07/12/2026. Đối chứng sử dụng Buy PB23 Follow3 với TP `4 ATR`, đạt PF `0,8136` và `1,3318` ở hai kỳ. Mốc cần kiểm chứng là PF ròng từ `1,5` trên dữ liệu độc lập. [Báo cáo 1.015](./PF_PB23_Fixed200_Round_v1.015.md)

## Bản 1.016 — Stop loss và mở rộng tín hiệu

So với đối chứng cùng TP `4 ATR`, thử SL cách đáy B0 thêm `0,10` hoặc `0,25 ATR`, mở rộng SL cố định, thay giới hạn khoảng cách EMA, trải thêm spread, bỏ điều kiện thân nến mạnh và mở cả Buy lẫn Sell. Mỗi biến thể chỉ đổi một nhóm điều kiện. Cấu hình hụt mốc lệnh ở bất kỳ kỳ nào bị loại.

| Cấu hình | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF |
| --- | ---: | ---: |
| TP4 đối chứng | 63 / 0,8136 | 97 / 1,3318 |
| SL theo đáy B0, đệm `0,10 ATR` | 62 / 0,8029 | 96 / 1,3548 |
| SL theo đáy B0, đệm `0,25 ATR` | 62 / 0,7344 | 96 / 1,2997 |
| SL cố định `1,75 ATR` | 63 / 0,7647 | 96 / 1,1706 |
| SL cố định `2 ATR` | 62 / 0,7818 | 95 / 1,1412 |
| Khoảng cách EMA `1–8 ATR` | 71 / 0,7220 | 113 / 1,1774 |
| **Khoảng cách EMA `2–10 ATR`** | **64 / 0,8451** | **103 / 1,4224** |
| Spread tối đa `0,25 ATR` | 107 / 0,7762 | 137 / 0,9430 |
| Bỏ yêu cầu nến mạnh | 118 / 0,8233 | 165 / 0,7942 |
| Cả Buy và Sell | 170 / 0,7055 | 228 / 0,8964 |

Tăng trần khoảng cách EMA lên `10 ATR` cải thiện PF và giữ số lệnh ở cả hai kỳ. Các cách mở rộng tín hiệu còn lại tăng tần suất nhưng làm PF suy giảm trong kỳ 84 ngày.

## Bản 1.017 — Chọn cách xác nhận theo spread tại nến PB23

Trên các lệnh TP4 đã khớp ở bản `1.015`, phần lớn spread kỳ tháng 1–8 nằm từ `0,50` điểm giá trở lên, trong khi `96/97` lệnh kỳ 84 ngày có spread từ `0,35` đến dưới `0,50` điểm. PB23 vào trực tiếp với râu xuyên EMA23 tối đa `0,25 ATR` từng cho PF cao hơn trong kỳ đầu ở bản `1.010`. Follow3 cho kết quả tốt hơn trong kỳ 84 ngày. Phép thử áp dụng ngưỡng ở tick xử lý nến tín hiệu để chọn cách vào lệnh. [Báo cáo các thử nghiệm riêng trên 1.010–1.011](./PF_Improvement_Execution_v1.011.md)

- Tại spread bằng hoặc cao hơn ngưỡng điểm giá, vào trực tiếp nếu PB23 qua bộ lọc râu xuyên. Dưới ngưỡng này, giữ xác nhận Follow3. Quy tắc giới hạn spread theo ATR vẫn áp dụng ở thời điểm gửi lệnh.
- Thử các ngưỡng `0,45`, `0,50` và `0,55` điểm giá, giữ chung một vị thế và cooldown. Thử trần khoảng cách EMA lân cận, TP `3 ATR` và độ xuyên `0,35 ATR` để kiểm tra độ nhạy. Các lượt này đều dùng hai kỳ dữ liệu hồi cứu.

| Cấu hình | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF |
| --- | ---: | ---: |
| Follow3, trần EMA `10 ATR` | 64 / 0,8451 | 103 / 1,4224 |
| Follow3, trần EMA `12 ATR` | 64 / 0,8451 | 109 / 1,3130 |
| Ngưỡng `0,50` điểm, trần `8 ATR` | 64 / 2,1661 | 96 / 1,3565 |
| Ngưỡng `0,45` điểm, trần `10 ATR` | 64 / 2,1661 | 102 / 1,4477 |
| **Ngưỡng `0,50` điểm, trần `10 ATR`** | **64 / 2,1661** | **102 / 1,4477** |
| Ngưỡng `0,55` điểm, trần `10 ATR` | 65 / 2,1615 | 102 / 1,4477 |
| Ngưỡng `0,50` điểm, trần `12 ATR` | 65 / 2,0823 | 108 / 1,3342 |
| Ngưỡng `0,50` điểm, trần `10 ATR`, TP `3 ATR` | 64 / 2,1496 | 102 / 1,4421 |
| Ngưỡng `0,50` điểm, trần `10 ATR`, râu `0,35 ATR` | 76 / 1,6959 | 103 / 1,4289 |

Trần `10 ATR` giữ cả hai kỳ trên mốc số lệnh. Trần `8 ATR` còn 96 lệnh ở kỳ 84 ngày nên bị loại. Kết quả ở ba ngưỡng spread lân cận gần như trùng nhau vì phần lớn spread trong mỗi kỳ nằm xa các ngưỡng này.

## Thoát khi breakout thất bại và trailing stop

Giữ ngưỡng spread `0,50` điểm giá, trần khoảng cách EMA `10 ATR` và độ xuyên râu tối đa `0,25 ATR` khi vào trực tiếp. Thử thoát theo mức breakout trong 2–5 nến đầu, các biên giá, khoảng cách trailing và TP. Quy tắc thoát theo mức breakout chỉ áp dụng cho lệnh vào sau xác nhận. TP/SL và trailing vẫn áp dụng cho cả hai cách vào.

| Cấu hình | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF |
| --- | ---: | ---: |
| Theo spread, trailing cách giá `0,65 ATR` | 64 / 2,1661 | 102 / 1,4477 |
| Thêm thoát trong `3` nến, biên `0,10 ATR` | 64 / 2,1661 | 105 / 1,4786 |
| Cùng quy tắc thoát và TP `5 ATR` | 64 / 2,1956 | 105 / 1,4828 |
| Cùng quy tắc thoát, TP `4 ATR`, trailing cách giá `0,75 ATR` | 64 / 2,1406 | 105 / 1,4668 |
| Cùng quy tắc thoát, TP `4 ATR`, trailing cách giá `0,775 ATR` | 64 / 2,1170 | 105 / 1,4511 |
| **Cùng quy tắc thoát, TP `4 ATR`, trailing cách giá `0,80 ATR`** | **64 / 2,1126** | **105 / 1,5540** |
| Cùng quy tắc thoát, TP `4 ATR`, trailing cách giá `0,825 ATR` | 64 / 2,1043 | 105 / 1,5235 |
| Cùng quy tắc thoát, TP `4 ATR`, trailing cách giá `0,85 ATR` | 64 / 2,0812 | 105 / 1,5147 |

Ba mức từ `0,80` đến `0,85 ATR` cùng đạt PF cao hơn `1,5` ở cả hai kỳ. Mức `0,775 ATR` xuống dưới mục tiêu ở kỳ 84 ngày. Giữ mức `0,80 ATR` làm ứng viên vì đây là mức đầu tiên vượt hai mốc và cho PF cao nhất trong kỳ 84 ngày của các lượt thử.

## Chạy liên tục từ 01/01 đến 07/12/2026

Mỗi cấu hình chạy liên tục trên `292` ngày hợp lệ ở `200 ms`, giữ equity và trạng thái từ đầu đến cuối.

| Cấu hình | Lệnh đóng | Lệnh/ngày | Win rate | PF ròng | Drawdown equity |
| --- | ---: | ---: | ---: | ---: | ---: |
| Follow3 TP `4 ATR` đối chứng | 160 | 0,5479 | 56,88% | 1,1021 | 3,0725% |
| **Ứng viên, trailing `0,80 ATR`** | **169** | **0,5788** | **57,40%** | **1,7811** | **1,6086%** |

P&L ròng của ứng viên là `1.130,55 USD`, so với `175,16 USD` của đối chứng. Vị thế thắng lớn nhất mở lúc `20:49` ngày `07/04/2026` theo giờ server và được Tester đóng theo TP lúc `23:00`, lãi `496,14 USD`. Trong phép kiểm tra độ nhạy bỏ riêng vị thế này, PF toàn kỳ còn `1,4383`, so với `1,7811` khi tính đủ giao dịch. Bỏ lệnh thắng lớn nhất ở kỳ tháng 1–8 và kỳ 84 ngày cho PF lần lượt `1,2699` và `1,4683`. Mốc `1,5` cần được xác nhận thêm vì hiện còn nhạy với các lệnh thắng lớn.

## Hồ sơ ứng viên cho dữ liệu độc lập

- [Preset SP500ema-PB23-Target150-Research.set](./SP500ema-PB23-Target150-Research.set) ghi đúng 46 input đã kiểm thử. SHA-256 của preset là `DA9D1598B93945C84095C612EAD364D0281A338CFA5074C0B517F2F938D2C80A`. SHA-256 của EA `1.017` là `39EA449AA5F604C98892A226B768BDDBA0498B678D1E820B9AC7CCC0A8D702B3`. Build `1.017` đạt `129/129` ca MQL5 với `0` lỗi và `0` cảnh báo biên dịch.
- Giữ `US500m M1`, `Exness-MT5Trial7`, tick thật, độ trễ cố định `200 ms` và cùng điều kiện vốn/rủi ro. Dùng dữ liệu từ `10/12/2026` theo giờ server sau khi có khoảng `100` vị thế ứng viên đóng. Cố định preset trước khi xem P&L mới. Điều kiện xác nhận là PF ròng đạt `1,5` và số lệnh ít nhất bằng [Follow3 TP4](./SP500ema-PB23-Follow3-TP4-Research.set) trên cùng kỳ.
- Cache của terminal hiện có tick theo tháng từ 01 đến 12/2026 và phần sau `09/12/2026` chưa đủ cỡ mẫu. Máy thử nghiệm chưa kết nối được tới kho Exness và dữ liệu giá Dukascopy. Kho lịch sử chính thức Exness lấy tick từ các server MT4 real theo loại tài khoản, nên cần kiểm tra mức độ tương thích trước khi dùng thay cho server MT5 demo. [Mô tả nguồn tick của Exness](https://get.exness.help/hc/en-us/articles/360021547851-Tick-history)
- Đã đối chiếu `8.678` vị thế đóng của `96` backtest với Journal. Mọi vị thế có dữ liệu MAE/MFE, liên kết được với tín hiệu và có chênh lệch giữa tick gửi và tick khớp lệnh mở đúng `200 ms`. Strategy Tester đang nạp ứng viên ở `200 ms`. EA vẫn chỉ mở vị thế trong Tester. [CSV 96 lượt backtest](./PF_PB23_Target150_Runs_v1.017.csv)
