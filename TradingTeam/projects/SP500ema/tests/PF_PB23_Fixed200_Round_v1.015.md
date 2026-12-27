# SP500ema 1.015 — Quản lý lệnh PB23 ở độ trễ 200 ms

Qua 22 lượt chạy, TP `4 ATR` cho PF cao nhất ở kỳ 84 ngày trong các cấu hình được thử, đồng thời cải thiện nhẹ PF ở kỳ tháng 1–8. So với Follow3, PF tăng từ `0,7902` lên `0,8136` và từ `1,3077` lên `1,3318`, với số lệnh giữ ở `63` và `97`. Cả hai kỳ vẫn dưới mốc PF `1,5`.

## Điều kiện vòng thử

Giữ Buy PB23 Follow3 làm đối chứng. Trong mỗi kỳ, cấu hình chỉ đạt điều kiện số lệnh nếu đóng ít nhất bằng đối chứng cùng độ trễ. Mốc là `63` lệnh trong tháng 1–8/2026 và `97` lệnh trong kỳ 01/09–07/12/2026. Hai mốc áp dụng riêng, nên số lệnh tăng ở một kỳ không bù được số lệnh hụt ở kỳ còn lại. [Kết quả Follow3 tại 200 ms ở vòng 1.013](./PF_PB23_Exit_Round_v1.013.md)

Tất cả lượt chạy trên `US500m M1`, server `Exness-MT5Trial7`, với `Every tick based on real ticks`. Runner chỉ chấp nhận cấu hình `ExecutionMode=200` và kiểm tra trường `Delays` trên giao diện Strategy Tester hiển thị `200 ms` trước mỗi lần bấm Start. Đây là độ trễ thực thi cố định của Tester. Vốn mỗi lượt là `10.000 USD`, đòn bẩy `1:100`, rủi ro mỗi lệnh `0,25%` equity. Ngày kết thúc trong CSV là mốc loại trừ theo giờ server.

Giữ nguyên entry, bộ lọc xu hướng/nến mạnh, khoảng cách hai EMA từ `2` đến dưới `8 ATR`, giới hạn spread `0,2 ATR`, SL `1,5 ATR` và giới hạn lỗ theo ngày. Đối chứng dùng TP `3 ATR` và trailing kích hoạt ở `1,25 ATR`, cách giá `0,65 ATR` với bước tối thiểu `0,25 ATR`.

- **Khoảng TP.** Thử `2`, `2,5` và `4 ATR` với cùng SL và trailing. Thay đổi thời điểm đóng có thể ảnh hưởng các tín hiệu sau đó do quy tắc một vị thế.
- **ATR của trailing.** Thử giữ nguyên ATR của lệnh mở cho ngưỡng kích hoạt, khoảng cách và bước trailing trong suốt vị thế. ATR của đối chứng được cập nhật sau mỗi nến M1 đóng.
- **Dời SL về giá khớp.** Thử kích hoạt ở `0,75` hoặc `1 ATR`. SL vẫn phải đáp ứng khoảng cách stop/freeze và không được nới bảo vệ. Mức SL theo giá khớp không loại bỏ chi phí hay trượt giá thoát.
- **Bước trailing.** Thử giảm bước từ `0,25` xuống `0,125 ATR`, giữ ngưỡng kích hoạt và khoảng cách trailing.

## So sánh kết quả ở 200 ms

| Cấu hình | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF | Drawdown tháng 1–8 | Drawdown kỳ 84 ngày |
| --- | ---: | ---: | ---: | ---: |
| Follow3 đối chứng, TP `3 ATR` | 63 / 0,7902 | 97 / 1,3077 | 3,2443% | 2,1197% |
| TP `2 ATR` | 63 / 0,7908 | 99 / 1,2666 | 3,1030% | 2,4083% |
| TP `2,5 ATR` | 63 / 0,8191 | 98 / 1,3236 | 3,1236% | 2,2469% |
| TP `2,75 ATR` | 63 / 0,7800 | 97 / 1,3122 | 3,2740% | 2,2052% |
| TP `3,5 ATR` | 63 / 0,8109 | 97 / 1,3111 | 3,1700% | 1,9450% |
| **TP `4 ATR`** | **63 / 0,8136** | **97 / 1,3318** | **3,0725%** | **1,8119%** |
| TP `4,5 ATR` | 63 / 0,8212 | 97 / 1,3269 | 3,0151% | 1,9335% |
| Trailing giữ ATR lúc vào | 63 / 0,7968 | 97 / 1,2811 | 3,4188% | 2,3864% |
| Dời SL về giá khớp từ `0,75 ATR` | 68 / 0,6970 | 98 / 1,2980 | 3,4615% | 1,9653% |
| Dời SL về giá khớp từ `1 ATR` | 65 / 0,8148 | 97 / 1,2506 | 2,9751% | 2,1604% |
| Bước trailing `0,125 ATR` | 63 / 0,7475 | 97 / 1,3001 | 3,5988% | 2,2444% |

Mọi cấu hình trong bảng đều giữ hoặc tăng số lệnh ở từng kỳ. TP `3,5`, `4` và `4,5 ATR` cùng cải thiện PF và drawdown equity ở cả hai kỳ. Dùng TP `4 ATR` làm biến thể nghiên cứu vì cho PF cao nhất và drawdown thấp nhất ở kỳ 84 ngày. TP `4,5 ATR` nhỉnh hơn ở kỳ đầu. TP `2,5 ATR` có thêm một lệnh ở kỳ sau, đi kèm drawdown cao hơn đối chứng trong kỳ đó.

TP `4 ATR` khớp đúng cùng `63` và `97` tín hiệu với Follow3. Win rate giữ ở `50,79%` và `60,82%`. P&L ròng trong tháng 1–8 cải thiện từ `−159,30` USD lên `−141,73` USD. P&L kỳ 84 ngày tăng từ `298,21` lên `321,41` USD. Bỏ lệnh thắng lớn nhất của từng cấu hình đưa PF kỳ 84 ngày về `1,2535` cho Follow3 và `1,2613` cho TP `4 ATR`. Chênh lệch PF sau phép đo độ nhạy nhỏ hơn kết quả chính.

## Xác minh và tái lập

- Đối chiếu `1.771` vị thế đóng của `22` lượt với Journal. Tất cả có liên kết tín hiệu và dữ liệu MAE/MFE. Chênh lệch giữa gửi và khớp lệnh mở là đúng `200 ms` cho từng vị thế. Follow3 tái lập các chỉ tiêu ở độ trễ `200 ms` của build `1.013`.
- EA và script kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. Kết quả MQL5 `121/121` ca. Bản trong thư mục build và bản dùng trong terminal demo có cùng SHA-256 `B1298CD71E48DAB3B9D418649D10699F9553498B0EE34206E19F1F9DB1EF2D0F`.
- Nạp [preset nghiên cứu Follow3 TP 4 ATR](./SP500ema-PB23-Follow3-TP4-Research.set), rồi chọn `200 ms` trong trường `Delays` của Strategy Tester. File `.set` chứa các input EA. Kết quả và mốc tối thiểu của mỗi kỳ nằm trong [bảng 22 lượt backtest](./PF_PB23_Fixed200_Runs_v1.015.csv).
- Hai kỳ thuộc dữ liệu đã xem. Chưa chốt cấu hình cho xác nhận độc lập theo [kế hoạch PF 1,5](../docs/PF_Improvement_Plan.md). Strategy Tester đã trở về Follow3 đối chứng ở `200 ms`; quá trình kiểm thử chỉ mở vị thế mô phỏng.
