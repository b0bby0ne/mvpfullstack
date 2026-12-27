# SP500ema 1.001 — Kiểm thử US500m M1

Phân tích lại Journal xác nhận lỗi tính giá trượt ở bước xác định khối lượng Sell. Cả hai lượt kết hợp mặc định trong báo cáo này đều chỉ khớp Buy. Dùng [báo cáo 1.002](./US500m_Tick_Backtest_v1.002.md) để đánh giá cấu hình hai chiều trên cùng dữ liệu.

## Kết quả chính

Cấu hình kết hợp với `E07` chỉ quan sát đạt trung bình **10,67 lệnh/ngày**, **44,87% win rate** và **PF 0,7123**. Tần suất nằm gần mục tiêu 10 lệnh/ngày. Win rate và PF dưới ngưỡng 70% và 2.0. Cấu hình hiện tại chưa đủ điều kiện nghiệm thu để giao dịch demo theo kế hoạch dự án.

## Điều kiện kiểm thử

- Bản build MT5 `1.001`, MetaEditor build `6380`, `0` lỗi và `0` cảnh báo. SHA-256 của bản build là `22048E197E8AF8E5B5083ACC487EB08CF8C3A800072255840ECFBCE8D3B44EFA`.
- Strategy Tester chạy trên terminal Demo SMMA đã được chỉ định, server `Exness-MT5Trial7`, symbol `US500m`, khung `M1`, `Every tick based on real ticks`. Số dư mô phỏng đầu kỳ `10.000 USD`, đòn bẩy `1:100`, độ trễ đặt lệnh mô phỏng bằng `0`. [MT5 Strategy Tester](https://www.metatrader5.com/en/terminal/help/algotrading/testing)
- Lượt đối chiếu sau dùng dữ liệu từ `01/09/2026` qua hết `07/12/2026` theo giờ server. Mốc kết thúc Tester đặt `08/12/2026 00:00`. Cấu hình kết hợp xử lý `29.471.920` tick và `95.727` nến M1. `84` ngày server có nến hợp lệ để đánh giá, kể cả ngày không vào lệnh.
- Giữ chung [preset nghiên cứu](./SP500ema-US500m.set) và thay `InpSetupMask` khi chạy riêng. `E07` cần bật `InpTesterAllowE07=true` để mô phỏng entry. Win rate và PF dùng P&L ròng, gồm commission, swap và fee ghi nhận theo từng vị thế. Spread lấy từ mô phỏng Bid/Ask của Tester.

## Kết quả cùng kỳ

| Cấu hình | Lệnh đóng | Lệnh/ngày | Win rate | PF | Drawdown equity tối đa tương đối |
| --- | ---: | ---: | ---: | ---: | ---: |
| Kết hợp, `E07` quan sát | 896 | 10,67 | 44,87% | 0,7123 | 30,12% |
| Kết hợp, `E07` giao dịch trong Tester | 1.052 | 12,52 | 45,91% | 0,7368 | 31,22% |
| `PB23` | 563 | 6,70 | 45,29% | 0,6738 | 22,39% |
| `PB200` | 434 | 5,17 | 41,94% | 0,6685 | 19,42% |
| Hai pullback cơ bản | 731 | 8,70 | 42,54% | 0,6369 | 31,75% |
| `E01` | 514 | 6,12 | 45,91% | 0,7139 | 18,65% |
| `E02` | 125 | 1,49 | 42,40% | 0,5925 | 7,45% |
| `E03` | 9 | 0,11 | 55,56% | 0,8713 | 0,71% |
| `E04` | 411 | 4,89 | 43,55% | 0,7860 | 12,39% |
| `E05` | 102 | 1,21 | 41,18% | 0,6552 | 6,34% |
| `E06` | 124 | 1,48 | 45,97% | 0,7919 | 4,20% |
| `E07` giao dịch riêng | 251 | 2,99 | 50,20% | 0,8438 | 6,40% |

Tất cả setup chạy riêng có PF dưới `1.0` trong giai đoạn này. `E03` có số mẫu nhỏ nhất với 9 lệnh. Kết quả kết hợp chịu giới hạn một vị thế trên symbol và quy tắc chống lặp, nên số lệnh của các lượt chạy riêng có thể trùng nhau.

## Đối chứng tháng 1–8/2026

Giai đoạn đầu từ `01/01/2026` đến hết `31/08/2026` có `208` ngày server đủ điều kiện đánh giá, `28.821.985` tick và `235.590` nến M1. Dùng cùng cấu hình Tester và điều kiện mô phỏng.

| Cấu hình | Lệnh đóng | Lệnh/ngày | Win rate | PF | Drawdown equity tối đa tương đối |
| --- | ---: | ---: | ---: | ---: | ---: |
| Kết hợp, `E07` quan sát | 841 | 4,04 | 46,73% | 0,8085 | 20,01% |
| Kết hợp, `E07` giao dịch trong Tester | 919 | 4,42 | 45,70% | 0,7779 | 25,01% |

Bật `E07` làm tăng tần suất ở cả hai giai đoạn. PF giảm trong tháng 1–8 và tăng nhẹ trong tháng 9–12. Cả bốn lượt kết hợp vẫn có PF dưới `1.0`.

### Chẩn đoán trailing stop

Các lượt sau dùng giai đoạn tháng 1–8 và cấu hình kết hợp với `E07` ở chế độ quan sát. Chỉ thay ngưỡng kích hoạt và khoảng cách dời Stop Loss. Bước dời vẫn là `0.25 ATR`.

| Kích hoạt / khoảng cách | Lệnh đóng | Lệnh/ngày | Win rate | PF | Drawdown equity tối đa tương đối |
| --- | ---: | ---: | ---: | ---: | ---: |
| `1.5 ATR` / `1.0 ATR` (đường cơ sở) | 841 | 4,04 | 46,73% | 0,8085 | 20,01% |
| `1.0 ATR` / `1.0 ATR` | 932 | 4,48 | 48,50% | 0,8137 | 18,80% |
| `2.25 ATR` / `1.5 ATR` | 720 | 3,46 | 37,08% | 0,7588 | 24,68% |
| Chỉ SL/TP ban đầu với ngưỡng trailing `1.000.000 ATR` | 631 | 3,03 | 28,37% | 0,8226 | 19,33% |

Trailing sớm cải thiện win rate từ `46,73%` lên `48,50%` so với đường cơ sở. PF vẫn dưới `1.0` ở tất cả phép thử. Preset nghiên cứu tiếp tục dùng trailing `1.5 ATR` / `1.0 ATR`.

Trong cấu hình kết hợp mặc định, mã `SPREAD_OR_QUOTE` ghi nhận `41.578` lượt bị chặn trong tháng 1–8 và `11.847` lượt trong tháng 9–12. Mã này gộp các trường hợp vượt `0.2 ATR` hoặc báo giá không hợp lệ. Chênh lệch tần suất giữa hai giai đoạn cần được kiểm tra cùng spread thực tế theo phiên và phân bố tín hiệu.

## Xác minh thực thi

- [Bộ kiểm thử MQL5](./SP500emaSignalTests.mq5) chạy trực tiếp trong MT5 và đạt `34/34` ca cho setup, tín hiệu trùng, dữ liệu thiếu và tính mức trailing Buy/Sell.
- Cấu hình kết hợp tạo `896` giao dịch xác nhận và một yêu cầu bị từ chối vì thị trường đóng. Log thực thi ghi nhận `1.349` lần dời SL được xác minh lại từ vị thế trong Tester.
- Cần xác minh thêm hành vi khởi động lại và mất kết nối khi chạy forward demo. Mục tiêu tần suất, win rate và PF cần được xác nhận trên cấu hình qua nghiệm thu trước khi triển khai giao dịch demo.

## Tái lập

Biên dịch `src/SP500ema.mq5` trong MetaEditor. Mở Strategy Tester và chọn EA `SP500ema` trên `US500m M1`. Nạp preset, chọn `Every tick based on real ticks`, nhập khoảng ngày và điều kiện mô phỏng ở trên. Đối chiếu dòng `SP500ema METRICS` trong Journal cùng báo cáo của Tester. Đặt `InpSetupMask` lần lượt thành `1`, `2`, `3`, rồi `4`, `8`, `16`, `32`, `64`, `128` và `256` để tái lập các lượt riêng hoặc cặp pullback cơ bản.
