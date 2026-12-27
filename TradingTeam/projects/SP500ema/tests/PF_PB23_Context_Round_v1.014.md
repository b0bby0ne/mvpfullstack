# SP500ema 1.014 — Thời điểm xác nhận và khoảng trống giá của PB23

Trong 30 lượt backtest, chỉ nhận breakout nến đầu cùng giới hạn giá vào `0,55 ATR` nâng PF so với Follow3 ở cả hai kỳ hồi cứu. PF đạt `1,0804` trên 20 lệnh trong tháng 1–8 và `1,4369` trên 40 lệnh trong kỳ 84 ngày. Kết quả còn dưới mốc `1,5` và nhạy với thay đổi ngưỡng giá vào.

## Phân tích đối chứng

Sổ Follow3 của build `1.013` cho thấy kết quả khác nhau theo số nến chờ đến breakout đầu tiên. Bảng dưới phân nhóm các giao dịch đã khớp theo thời gian chờ. Tester vẫn chạy các cấu hình riêng để đo tác động lên số lệnh, khối lượng, giới hạn lỗ theo ngày và vị thế đang mở. [Báo cáo 1.013](./PF_PB23_Exit_Round_v1.013.md)

| Breakout đầu tiên | Tháng 1–8/2026, lệnh / PF | 01/09–07/12/2026, lệnh / PF |
| --- | ---: | ---: |
| Nến 1 | 44 / 0,5894 | 71 / 1,5110 |
| Nến 2 | 14 / 1,0147 | 16 / 1,0842 |
| Nến 3 | 5 / chưa xác định | 10 / 0,7345 |

Nhóm nến 3 trong tháng 1–8 có tổng lỗ bằng 0. Mẫu chỉ gồm 5 lệnh.

## Điều kiện kiểm thử

Dùng `US500m M1` trên `Exness-MT5Trial7`, chế độ `Every tick based on real ticks`, vốn `10.000 USD` và đòn bẩy `1:100`. Giữ Buy PB23 Follow3 với bộ lọc nến mạnh, khoảng cách giữa hai EMA từ `2` đến dưới `8 ATR`, SL `1,5 ATR`, TP `3 ATR`, trailing `1,25 / 0,65 ATR`, bước trailing `0,25 ATR`, spread tối đa `0,2 ATR` và rủi ro `0,25%` equity. Ngày kết thúc trong dữ liệu CSV là mốc loại trừ theo giờ server.

- **Cửa sổ xác nhận.** Thử chỉ nến 1, nến 1–2, nến 2–3 và chỉ nến 2. Các cửa sổ bắt đầu từ nến 2 hủy setup nếu breakout đầu tiên xảy ra ở nến 1. Khi chưa có breakout, thiết lập vẫn phải giữ đúng phía EMA23 như Follow3.
- **Khoảng trống giá.** Giữ Follow3 và bỏ lệnh nếu Ask của Buy còn cách đỉnh cục bộ phía trước ít hơn `0,75` hoặc `1,25 ATR`. Kiểm tra 20 nến ở giữa chuỗi 22 nến trước PB23, dùng hai nến liền kề để xác nhận đỉnh. ATR lấy ở nến liền trước PB23. Chuỗi M1 gián đoạn làm thiết lập mất hiệu lực. Với Sell, quy tắc dùng Bid và đáy. Ma trận chỉ đo Buy.

## Kết quả trên hai kỳ hồi cứu

| Cấu hình | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF | Win rate kỳ 84 ngày | Drawdown equity kỳ 84 ngày |
| --- | ---: | ---: | ---: | ---: |
| Follow3 đối chứng, nến 1–3 | 63 / 0,8183 | 97 / 1,3085 | 60,82% | 2,3500% |
| Chỉ nhận nến 1 | 45 / 0,6109 | 75 / 1,6027 | 66,67% | 1,4204% |
| Nhận nến 1–2 | 58 / 0,6735 | 88 / 1,4493 | 63,64% | 1,9448% |
| Chỉ nhận nến 2–3 | 23 / 1,5135 | 28 / 0,9433 | 50,00% | 2,1391% |
| Chỉ nhận nến 2 | 18 / 0,9784 | 17 / 0,9533 | 52,94% | 1,7329% |
| Khoảng trống tới đỉnh `0,75 ATR` | 31 / 0,6326 | 51 / 1,5119 | 62,75% | 1,3754% |
| Khoảng trống tới đỉnh `1,25 ATR` | 20 / 0,2022 | 37 / 1,5862 | 62,16% | 0,7803% |

Chỉ nhận breakout ở nến đầu cải thiện drawdown và PF trong kỳ 84 ngày nhưng giảm PF trong tháng 1–8. Cửa sổ nến 2–3 cho kết quả ngược chiều. Hai mức khoảng trống tới đỉnh cũng cải thiện ở kỳ 84 ngày và làm PF giảm trong tháng 1–8.

Ở ngưỡng khoảng trống `0,75 ATR`, bộ lọc loại `358` trong `868` xác nhận ở kỳ đầu và `138` trong `287` ở kỳ 84 ngày vì có đỉnh gần. Thiếu lịch sử liên tục làm mất thêm `3` và `4` xác nhận. Phần lớn lượt bị bộ lọc chặn đến từ vị trí đỉnh cục bộ.

## Kiểm tra độ trễ và kết hợp giới hạn giá vào

Sau khi so sánh từng thay đổi, dùng lại giới hạn giá vào `0,55 ATR` từ vòng `1.012`. Với Buy, mức này đo khoảng cách từ Ask gửi lệnh tới đỉnh của nến PB23, dùng ATR của nến trước PB23. Đây là phép thử kết hợp hồi cứu. [Kết quả giới hạn giá vào 1.012](./PF_PB23_Entry_Round_v1.012.md)

| Cấu hình | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF |
| --- | ---: | ---: |
| Chỉ nhận nến 1, trễ `200 ms` | 45 / 0,5659 | 75 / 1,5132 |
| Chỉ nhận nến 2–3, trễ `200 ms` | 23 / 1,5615 | 28 / 0,9529 |
| Chỉ nhận nến 2–3, giới hạn `0,55 ATR` | 15 / 1,0134 | 12 / 0,7900 |
| Chỉ nhận nến 1, giới hạn `0,55 ATR` | 20 / 1,0804 | 40 / 1,4369 |

Chỉ nhận nến đầu cùng giới hạn `0,55 ATR` cải thiện cả hai kỳ so với Follow3. Drawdown lần lượt giảm từ `3,0037%` xuống `1,1939%` và từ `2,3500%` xuống `0,9682%`. Win rate lần lượt đạt `60,00%` và `65,00%`. Tần suất giảm xuống `0,0962` và `0,4762` lệnh/ngày. Điều kiện giá vào giúp nâng PF ở kỳ đầu nhưng làm ít lệnh khớp hơn.

## Độ nhạy quanh giới hạn giá vào `0,55 ATR`

| Chỉ nhận nến 1 | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF |
| --- | ---: | ---: |
| Giới hạn `0,45 ATR` | 16 / 1,2038 | 36 / 1,1171 |
| Giới hạn `0,55 ATR` | 20 / 1,0804 | 40 / 1,4369 |
| Giới hạn `0,65 ATR` | 23 / 0,7798 | 49 / 1,6654 |
| Giới hạn `0,55 ATR`, trễ `200 ms` | 20 / 1,0651 | 40 / 1,3147 |

Ở ngưỡng `0,65 ATR`, PF vượt `1,5` ở kỳ 84 ngày và xuống dưới `1,0` trong tháng 1–8. Tại `0,55 ATR` với `200 ms`, PF kỳ 84 ngày giảm còn `1,3147`, sát `1,3077` của Follow3 với cùng độ trễ. [Đối chứng trễ 200 ms ở vòng 1.013](./PF_PB23_Exit_Round_v1.013.md)

Ở `0,55 ATR` và `0 ms`, cấu hình nến đầu lãi ròng `15,93 USD` trong tháng 1–8 và `154,20 USD` trong kỳ 84 ngày. Khi bỏ lệnh thắng lớn nhất của từng kỳ để đo độ nhạy, PF giảm xuống `0,8294` và `1,2951`. PF theo tháng trong kỳ 84 ngày trải từ `0,3335` trên 4 lệnh đầu tháng 12 đến `2,0835` trên 20 lệnh tháng 11.

## Xác minh và tái lập

- Build EA và script kiểm thử MQL5 biên dịch với `0` lỗi, `0` cảnh báo. Kết quả `114/114` ca. EX5 trong thư mục build và trên terminal demo có cùng SHA-256 `31CDE2A3B43B45D95D78FEF0A7A63CD1D4071A2CF01AF46364EB212FBC2F15FB`.
- Đối chiếu cả `3.791` vị thế đóng với Journal và PF của Tester. Tất cả vị thế có liên kết tín hiệu và dữ liệu MAE/MFE. Mọi lệnh PB23 có xác nhận đều nằm trong cửa sổ đã cấu hình. Follow3 và preset chuẩn tái lập các chỉ tiêu của `1.013`. Journal ghi tick thật bắt đầu từ `01/01/2026`. Độ phủ từng phút trong cache chưa được xác nhận.
- Nạp [preset Follow3](./SP500ema-PB23-Follow3-Research.set) rồi áp `MinConfirmBars`, `ConfirmBars`, `SwingRoomATR`, `QuoteCapATR` và `DelayMs` của từng cấu hình trong [bảng 30 backtest](./PF_PB23_Context_Runs_v1.014.csv). [Công cụ phân tích Journal](./Analyze-SP500emaResearch.mjs) xuất tín hiệu và P&L từng vị thế.
- Giữ Follow3 làm đối chứng và cửa sổ nến đầu với giới hạn `0,55 ATR` làm biến thể nghiên cứu. Hai kỳ chính đều thuộc dữ liệu đã xem. Chưa khóa preset cho kỳ xác nhận độc lập. Tester đã trở về cấu hình chuẩn và chỉ mở vị thế mô phỏng. [Kế hoạch kiểm chứng PF](../docs/PF_Improvement_Plan.md)
