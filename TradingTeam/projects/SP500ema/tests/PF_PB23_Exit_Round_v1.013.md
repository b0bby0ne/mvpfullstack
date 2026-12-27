# SP500ema 1.013 — Cách thoát lệnh Buy PB23 Follow3

Chưa có cấu hình thoát trong vòng này đạt **PF 1,5**. Thoát khi breakout thất bại trong 3 nến, biên `0,10 ATR`, cho PF cao nhất ở kỳ 84 ngày là `1,4355` nhưng chỉ đạt `0,6470` trong tháng 1–8. Cả hai mức SL hẹp và hai thời hạn thoát theo thời gian đều giảm PF ở cả hai kỳ so với Follow3.

## Vì sao thử cách thoát

Sổ lệnh Follow3 của build `1.012` có `30` lệnh thua trong tháng 1–8 và `38` lệnh thua trong kỳ 84 ngày. Tất cả đi đến SL ban đầu. Trong đó `23/30` và `34/38` lệnh chưa từng đi thuận `0,5R`. Một `R` là khoảng cách từ giá khớp tới SL ban đầu, đo mức đi thuận theo Bid đối với Buy. Vòng này kiểm tra liệu có thể giảm các khoản lỗ đó bằng quy tắc thoát dùng dữ liệu có sẵn tại thời điểm quyết định. [Báo cáo entry và retest 1.012](./PF_PB23_Entry_Round_v1.012.md)

## Thiết kế

Giữ Buy PB23 Follow3, bộ lọc nến mạnh, khoảng cách hai EMA từ `2` đến dưới `8 ATR`, SL và TP ban đầu `1,5 / 3 ATR`, spread tối đa `0,2 ATR` và rủi ro `0,25%` equity. Đối chứng dùng trailing khởi động từ `1,25 ATR`, cách giá `0,65 ATR` và bước tối thiểu `0,25 ATR`. Các lượt chạy dùng `US500m M1`, `Exness-MT5Trial7`, chế độ `Every tick based on real ticks`, vốn `10.000 USD`, đòn bẩy `1:100`. Mỗi lượt khởi động lại số dư. Kỳ tháng 1–8 gồm 208 ngày có dữ liệu đủ tính tín hiệu. Kỳ 01/09–07/12 gồm 84 ngày. Mốc kết thúc trong CSV là ngày loại trừ, theo giờ server.

- **Thoát khi breakout thất bại.** Lưu đỉnh của nến PB23 và ATR của nến M1 ngay trước đó vào đúng vị thế sau khi khớp. Trong 3 hoặc 5 nến kể từ nến chứa tick khớp, nếu nến M1 đã đóng nằm dưới đỉnh PB23 hơn `0,10` hoặc `0,25 ATR`, gửi lệnh đóng ở tick khả dụng. Giữ SL, TP và trailing trong lúc chờ. Quy tắc đối xứng cho Sell; toàn bộ lượt nghiên cứu dùng Buy. Bỏ qua khi thiếu nến hoặc vị thế khớp nhiều phần.
- **Thoát theo thời gian.** Tái sử dụng quy tắc đóng nếu đã qua 3 hoặc 5 nến M1 hoàn chỉnh sau nến chứa tick khớp mà giá chưa từng đi thuận `0,5R`.
- **Chỉnh trailing.** Thử kích hoạt từ `1,00 ATR` với khoảng cách `0,65 ATR`. Thử riêng nới khoảng cách lên `0,90 ATR` với ngưỡng kích hoạt `1,25 ATR`.
- **SL hẹp hơn.** Sau lượt đầu, thử thêm `1,00` và `1,25 ATR` vì các biến thể thoát sớm chưa cải thiện ở cả hai kỳ. Rủi ro tính theo equity vẫn là `0,25%`, nên EA tính lại khối lượng theo SL của từng lệnh.

Các lượt dùng cùng quy tắc tạo tín hiệu. Số giao dịch khớp có thể thay đổi khi lệnh đóng sớm giải phóng vị thế hoặc thay đổi trạng thái giới hạn lỗ theo ngày.

## Kết quả trên hai kỳ hồi cứu

| Cấu hình | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF | Win rate kỳ 84 ngày | Drawdown equity kỳ 84 ngày |
| --- | ---: | ---: | ---: | ---: |
| Follow3 đối chứng | 63 / 0,8183 | 97 / 1,3085 | 60,82% | 2,3500% |
| Breakout thất bại trong 3 nến, biên `0,10 ATR` | 67 / 0,6470 | 100 / 1,4355 | 52,00% | 1,6612% |
| Breakout thất bại trong 5 nến, biên `0,10 ATR` | 69 / 0,5912 | 101 / 1,3927 | 50,50% | 1,8540% |
| Breakout thất bại trong 5 nến, biên `0,25 ATR` | 68 / 0,6993 | 99 / 1,3793 | 52,53% | 1,7733% |
| Thoát theo thời gian, 3 nến | 68 / 0,7306 | 102 / 1,2148 | 52,94% | 2,3490% |
| Thoát theo thời gian, 5 nến | 65 / 0,7251 | 100 / 1,1623 | 50,00% | 2,4664% |
| Trailing khởi động từ `1,00 ATR` | 65 / 0,8902 | 97 / 1,1181 | 62,89% | 2,7637% |
| Trailing cách giá `0,90 ATR` | 63 / 0,7384 | 97 / 1,2889 | 60,82% | 2,7398% |
| SL `1,00 ATR` | 69 / 0,7194 | 101 / 1,2275 | 49,50% | 2,4827% |
| SL `1,25 ATR` | 65 / 0,7755 | 99 / 1,2796 | 56,57% | 2,6518% |

## Kiểm tra độ trễ

| Cấu hình với độ trễ `200 ms` | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF |
| --- | ---: | ---: |
| Follow3 đối chứng | 63 / 0,7902 | 97 / 1,3077 |
| Breakout thất bại trong 3 nến, biên `0,10 ATR` | 67 / 0,6285 | 100 / 1,3854 |

Quy tắc 3 nến giảm drawdown từ `2,3500%` xuống `1,6612%` ở kỳ 84 ngày không mô phỏng trễ, trong khi win rate giảm từ `60,82%` xuống `52,00%`. Tần suất tăng từ `1,1548` lên `1,1905` lệnh/ngày. Ở kỳ tháng 1–8, drawdown tăng từ `3,0037%` lên `4,1234%`. Kết quả với `200 ms` vẫn thể hiện cùng chiều thay đổi PF ở từng kỳ.

## Đối chiếu từng tín hiệu

Trong tháng 1–8, quy tắc 3 nến ở độ trễ `0 ms` đóng sớm `19` lệnh. `18` lệnh có cùng tín hiệu với đối chứng, trong đó `9` lệnh thắng ở đối chứng trở thành lệnh thua. Tổng P&L của `18` lệnh giảm từ `−71,19 USD` xuống `−208,48 USD`. Ở kỳ 84 ngày, `28` trong số `29` lệnh đóng sớm có tín hiệu tương ứng. Cũng có `9` lệnh thắng trở thành lệnh thua, nhưng tổng lỗ của nhóm giảm từ `327,92 USD` xuống `295,74 USD`.

Bảng ghép theo ID tín hiệu dùng P&L thực tế của từng lượt, gồm tác động của khối lượng tính theo equity. Các entry còn lại có thể xuất hiện hoặc biến mất khi vị thế được giải phóng sớm. Vì vậy P&L của nhóm ghép giải thích một phần thay đổi PF toàn lượt.

## Xác minh và tái lập

- Build `1.013` và script kiểm thử MQL5 biên dịch với `0` lỗi, `0` cảnh báo. Kết quả `105/105` ca. SHA-256 của EX5 trong thư mục build và terminal demo giống nhau, `D41A38A1EFA1234141B02CD673FE3C0CF86CDBD3AA002D841FA85D4FE4B15CB4`.
- Đối chiếu toàn bộ `4.680` vị thế đóng qua 26 lượt chạy với Journal và PF của Tester. Tất cả có dữ liệu MAE/MFE và liên kết với tín hiệu. Preset chuẩn và Follow3 ở độ trễ `0 ms` tái lập kết quả `1.012` trên hai kỳ. Journal ghi nguồn tick thật bắt đầu từ `01/01/2026`. Phạm vi này chưa xác nhận độ phủ tick từng phút trong cache.
- Dùng [preset Follow3](./SP500ema-PB23-Follow3-Research.set) trên build `1.013` và áp các input của từng lượt trong [bảng 26 backtest](./PF_PB23_Exit_Runs_v1.013.csv). Các cột `FailedBreakoutExitBars` và `FailedBreakoutBandATR` tương ứng với `InpTesterPb23FailExitBars` và `InpTesterPb23FailExitBandATR`. Dùng [công cụ phân tích Journal](./Analyze-SP500emaResearch.mjs) để xuất sổ từng vị thế.
- Hai kỳ dùng dữ liệu đã xem để nghiên cứu. Bước xác nhận độc lập theo kế hoạch vẫn cần một preset đủ ổn định để khóa và tick mới với cỡ mẫu phù hợp. Quy tắc thoát khi breakout thất bại mặc định tắt. Strategy Tester đã trở lại preset chuẩn, và quá trình kiểm thử chỉ mở vị thế mô phỏng. [Kế hoạch xác nhận PF 1,5](../docs/PF_Improvement_Plan.md)
