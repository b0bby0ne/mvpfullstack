# SP500ema 1.012 — Giới hạn giá vào và retest PB23

Chưa có cấu hình đủ bằng chứng để khóa ở mục tiêu **PF 1,5**. Retest 4 nến kết hợp giới hạn giá vào `0,55 ATR` đạt PF `2,4693` trong kỳ 84 ngày, với `19` lệnh. Cùng cấu hình có PF `1,0183` và `11` lệnh trong tháng 1–8. Bộ lọc `0,55 ATR` dùng riêng có PF trên 1 ở hai kỳ chính, lần lượt `1,0946` và `1,2040`.

## Phép thử

Đối chứng là Buy PB23 Follow3, đợi nến xác nhận trong tối đa 3 nến M1 sau nến PB23 `B0`. Các biến thể dùng cùng `US500m M1`, terminal demo `Exness-MT5Trial7` và chế độ `Every tick based on real ticks`. Điều kiện xu hướng và khoảng cách giữa hai EMA từ `2` đến dưới `8 ATR`, SL `1,5 ATR`, TP `3 ATR`, trailing kích hoạt ở `1,25 ATR` và cách giá `0,65 ATR`, giới hạn spread `0,2 ATR`. Mỗi lượt bắt đầu với `10.000 USD`, đòn bẩy `1:100` và rủi ro `0,25%` equity. Biến thể SL cấu trúc thay SL ban đầu và tính lại khối lượng theo SL đó. Giờ theo server và ngày kết thúc trong CSV là mốc loại trừ.

- **Giới hạn giá vào** đo khoảng cách từ Ask dự kiến của lệnh Buy đến đỉnh `B0`, chia cho ATR của nến trước `B0`. Thử `0,35` và `0,55 ATR`. Chấp nhận báo giá từ mức phá đến giới hạn đã chọn.
- **Retest** đợi 2 hoặc 4 nến sau breakout. Một nến retest Buy có đáy chạm hoặc cách đỉnh `B0` tối đa `0,10 ATR`, được phép xuyên mức bằng râu, và đóng trên cả đỉnh `B0` lẫn EMA23. Hủy setup nếu nến đóng dưới mức phá hoặc rời phía EMA23. Kiểm tra Ask còn ở mức phá hoặc cao hơn khi gửi lệnh.
- **SL cấu trúc** đặt dưới đáy thấp hơn của `B0` và nến retest thêm `0,10 ATR`, dùng ATR của nến trước `B0`. Lượt kết hợp retest với giới hạn giá vào là phép thử tương tác hồi cứu.

## Kết quả trên hai kỳ đã biết

| Cấu hình | Lệnh tháng 1–8 | PF tháng 1–8 | Lệnh 01/09–07/12 | PF 01/09–07/12 | Win rate kỳ 84 ngày | Drawdown equity kỳ 84 ngày |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Follow3 đối chứng | 63 | 0,8183 | 97 | 1,3085 | 60,82% | 2,3500% |
| Giới hạn `0,35 ATR` | 20 | 1,7557 | 35 | 0,7823 | 48,57% | 1,7919% |
| Giới hạn `0,55 ATR` | 33 | 1,0946 | 51 | 1,2040 | 58,82% | 1,7400% |
| Retest 2 nến | 26 | 1,0231 | 41 | 0,9073 | 53,66% | 1,9651% |
| Retest 4 nến | 30 | 1,0994 | 43 | 0,9641 | 55,81% | 1,8394% |
| Retest 4 nến, SL cấu trúc | 30 | 1,0202 | 42 | 1,2350 | 64,29% | 1,4939% |
| Retest 4 nến, giới hạn `0,55 ATR` | 11 | 1,0183 | 19 | 2,4693 | 73,68% | 0,5686% |

Kết quả Follow3 ở hai kỳ trùng với build `1.011` về số lệnh, win rate, PF và drawdown. Retest 4 nến với SL cấu trúc tăng PF từ `0,9641` lên `1,2350` trong kỳ 84 ngày và giảm từ `1,0994` xuống `1,0202` trong tháng 1–8. Bản kết hợp đạt `0,2262` lệnh/ngày ở kỳ 84 ngày và `0,0529` lệnh/ngày trong tháng 1–8. Tần suất còn xa mục tiêu hệ thống `10` lệnh/ngày.

## Kiểm tra theo thời gian

| Cấu hình | Tháng 1–3, lệnh / PF | Tháng 4–5, lệnh / PF | Tháng 6–8, lệnh / PF |
| --- | ---: | ---: | ---: |
| Giới hạn `0,55 ATR` | 21 / 0,6845 | 5 / 3,2179 | 7 / 2,1103 |
| Retest 4 nến, giới hạn `0,55 ATR` | 9 / 1,2426 | 1 / 0,0000 | 1 / chưa xác định |

Mỗi khối khởi động lại Tester. Một lệnh tháng 6–8 ở cấu hình kết hợp là lệnh thắng, tổng lỗ bằng 0 nên PF chưa xác định. Các khối PF cao có mẫu rất nhỏ. Nhóm có nhiều lệnh nhất trong tháng 1–8 vẫn dưới mục tiêu.

## Độ trễ và độ nhạy với lệnh thắng lớn nhất

| Cấu hình với độ trễ `200 ms` | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF |
| --- | ---: | ---: |
| Giới hạn `0,55 ATR` | 33 / 1,1020 | 51 / 1,1788 |
| Retest 4 nến, giới hạn `0,55 ATR` | 11 / 1,0032 | 19 / 2,5260 |

Ở độ trễ `0 ms`, cấu hình kết hợp lãi ròng `183,76 USD` kỳ 84 ngày. Bỏ riêng lệnh thắng lớn nhất (`49,94 USD`) để đo độ nhạy cho PF `2,0700`. Trong tháng 1–8, cấu hình lãi `1,83 USD`. Bỏ riêng lệnh thắng lớn nhất (`26,44 USD`) cho PF `0,7545`. Kết quả chênh lệch giữa hai kỳ vẫn còn khi mô phỏng độ trễ.

Trong tháng 1–8 có `858` breakout bắt đầu chờ retest. `364` retest xác nhận, `301` bị loại do báo giá và `11` lệnh khớp. Kỳ 84 ngày có `287` breakout bắt đầu chờ, `114` retest xác nhận, `77` bị loại do báo giá và `19` lệnh khớp. Các điều kiện thực thi như spread, vị thế đang mở và cooldown vẫn áp dụng sau xác nhận. Các con số này giải thích phần tần suất giảm khi ghép hai điều kiện entry.

## Xác minh và tái lập

- Build EA và script kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. Kết quả MQL5 là `97/97` ca. SHA-256 của EX5 ở thư mục build và terminal demo giống nhau, `0CE59B101437C400A21C22FE33A4CA7A2FD79A58582DB41FDB5F9DA71063DEDC`.
- Đối chiếu `3.397` vị thế đóng qua 26 lượt với P&L ròng, số lệnh và PF của Tester. Tất cả vị thế có dữ liệu MAE/MFE và liên kết được với tín hiệu. Các lượt preset chuẩn cũng trùng với `1.011`, gồm PF `0,7402` và `0,7595` ở hai kỳ chính. Journal ghi nguồn tick thật bắt đầu từ `01/01/2026`, phạm vi này chưa xác nhận độ phủ từng phút của cache. [Cách MT5 sử dụng tick trong Tester](https://www.metatrader5.com/en/terminal/help/algotrading/tick_generation)
- Để tái lập các biến thể PB23, dùng [preset Follow3](./SP500ema-PB23-Follow3-Research.set) với build `1.012` và áp các giá trị `QuoteCapATR`, `RetestBars`, `StructureStop` và `DelayMs` từ [bảng 26 lượt](./PF_PB23_Entry_Runs_v1.012.csv). Dùng [công cụ phân tích Journal](./Analyze-SP500emaResearch.mjs) để xuất sổ từng vị thế và đối chiếu chi phí.
- Kết quả vẫn thuộc giai đoạn hồi cứu. Cửa sổ sau `09/12/2026` được dành cho xác nhận độc lập theo [kế hoạch PF 1,5](../docs/PF_Improvement_Plan.md). Mẫu đó chưa đủ và vòng này chưa có preset đạt điều kiện để khóa. Strategy Tester đã trở về preset chuẩn và không mở giao dịch ngoài Tester.
