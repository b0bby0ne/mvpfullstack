# SP500ema 1.002 — Kiểm thử lại Buy và Sell

## Sửa lỗi tính khối lượng Sell

Trong bản `1.001`, phép nhân giữa chiều Sell `-1` và số point trượt giá có kiểu `ulong` làm sai giá vào dùng để tính khối lượng. Journal kỳ tháng 9–12 ghi `2.733` lượt Sell bị chặn với mã `VOLUME_BELOW_RISK_LIMIT`. Hai lượt kết hợp mặc định của bản đó khớp tổng cộng `1.737` lệnh Buy.

Bản `1.002` tính độ lệch giá bằng `double` trước khi cộng vào Buy hoặc trừ khỏi Sell. Quy tắc nhận tín hiệu và preset chuẩn vẫn dùng đặc tả nghiên cứu `0.1`. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Kiểm chứng bản sửa

- MetaEditor build `6380` biên dịch EA và bộ kiểm thử với `0` lỗi, `0` cảnh báo. Bản EX5 có SHA-256 `C3384DD9AC3F912DF356995528CCF98E259FD6D1F3EE582C6D6A5F73CABEF52C`.
- MT5 chạy `37/37` ca kiểm thử, gồm ba ca mới về giá vào bất lợi cho Buy, Sell và cấu hình độ lệch bằng 0. [Bộ kiểm thử MQL5](./SP500emaSignalTests.mq5)
- Hai lượt kết hợp chuẩn chạy trên `US500m M1`, `Exness-MT5Trial7`, tick thật, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100`, độ trễ mô phỏng `0`. Tất cả kết quả bên dưới tính từ P&L ròng của vị thế đóng, gồm các chi phí có trong Tester Journal.

| Giai đoạn theo giờ server | Ngày | Buy | Sell | Lệnh/ngày | Win rate | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Tháng 1–8/2026 | 208 | 588 | 778 | 6,57 | 45,02% | 0,7402 | 42,16% |
| 01/09–07/12/2026 | 84 | 570 | 762 | 15,86 | 45,27% | 0,7595 | 35,05% |

Tổng cộng có `1.540` lệnh Sell và `1.158` lệnh Buy. Trong tháng 1–8, PF của Buy là `0,8050` và của Sell là `0,6947`. Trong tháng 9–12, PF tương ứng là `0,7501` và `0,7664`. Nhóm bốn giờ server `00:00–03:59` và `04:00–07:59` có PF trên `1.0` trong kỳ đầu, sau đó giảm xuống `0,6802` và `0,7916` trong kỳ sau. Chưa có khung bốn giờ nào có PF trên `1.0` ở cả hai kỳ.

## So sánh setup từ 01/09 đến 07/12/2026

| Cấu hình | Lệnh đóng | Lệnh/ngày | Win rate | PF |
| --- | ---: | ---: | ---: | ---: |
| `PB23` | 1.007 | 11,99 | 45,58% | 0,7131 |
| `PB200` | 655 | 7,80 | 45,19% | 0,7948 |
| Hai pullback cơ bản | 1.061 | 12,63 | 43,73% | 0,6974 |
| `E01` | 954 | 11,36 | 45,60% | 0,7324 |
| `E02` | 201 | 2,39 | 45,27% | 0,7494 |
| `E03` | 16 | 0,19 | 43,75% | 0,4755 |
| `E04` | 720 | 8,57 | 43,47% | 0,7356 |
| `E05` | 102 | 1,21 | 41,18% | 0,6552 |
| `E06` | 124 | 1,48 | 45,97% | 0,7919 |
| `E07` giao dịch riêng | 251 | 2,99 | 50,20% | 0,8438 |
| Kết hợp, `E07` giao dịch trong Tester | 1.343 | 15,99 | 45,64% | 0,7645 |

`E07` có PF cao nhất trong các setup chạy riêng. Bật `E07` trong cấu hình kết hợp chỉ tăng PF từ `0,7595` lên `0,7645`. Cả hai cấu hình dưới các mục tiêu win rate `70%` và PF `2.0`.

## Đối chứng thêm theo spread và giai đoạn

Giữ cấu hình kết hợp với `E07` chỉ quan sát trong tháng 1–8/2026. Thay riêng giới hạn spread tương đối với ATR.

| Giới hạn spread | Lệnh đóng | Lệnh/ngày | Win rate | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: | ---: |
| `0.15 ATR` | 880 | 4,23 | 44,20% | 0,7573 | 28,73% |
| `0.20 ATR` (chuẩn) | 1.366 | 6,57 | 45,02% | 0,7402 | 42,16% |
| `0.30 ATR` | 2.576 | 12,38 | 43,75% | 0,7565 | 61,84% |

Giới hạn rộng hơn làm tăng số lệnh và drawdown. Cả hai biến thể còn dưới mục tiêu win rate và PF, nên preset chuẩn giữ `0.20 ATR`.

Chạy cấu hình chuẩn trên giai đoạn riêng `01/07–31/12/2025` cho `1.437` lệnh trong `158` ngày server, trung bình `9,09` lệnh/ngày, win rate `46,28%`, PF `0,8326` và drawdown equity `27,39%`. Journal xác nhận dữ liệu tick thật của broker bắt đầu từ `01/01/2026`, nên MT5 tạo tick từ nến M1 cho kỳ 2025. Kết quả 2025 dùng làm đối chiếu mô phỏng. [MT5 về tick thật và tick sinh từ nến](https://www.metatrader5.com/en/terminal/help/algotrading/tick_generation)

Sau `16` lượt kiểm thử của bản `1.002`, cấu hình EA vẫn ở giai đoạn nghiên cứu trong Strategy Tester. PF dưới `1.0` ở cả hai kỳ tick thật của preset chuẩn và kỳ mô phỏng 2025.

## Tái lập và đối chiếu

Để tái lập, nạp [preset chuẩn](./SP500ema-US500m.set), bật `InpTesterLogPositions=true` và đặt hai khoảng ngày theo bảng trên. Đọc ba chỉ tiêu từ `SP500ema METRICS` trong Journal. Công cụ Node đối chiếu số lệnh, win rate và PF với các dòng `SP500ema POSITION` và xuất thống kê theo Buy/Sell, nhóm bốn giờ server và mốc bắt đầu có tick thật theo Journal. [Công cụ đối chiếu Journal](./Analyze-SP500emaPositions.mjs)
