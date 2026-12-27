# SP500ema — Thực hiện kế hoạch cải thiện PF

## Tái lập và phân rã kết quả

Tái lập ba preset đối chứng trên `US500m M1`, `Exness-MT5Trial7`, bằng build `1.008`, rồi đo lại với build `1.009`. Toàn bộ sáu cặp lượt chạy có cùng số lệnh, win rate, PF và drawdown. Dùng tick Bid/Ask trong cache của terminal demo, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và rủi ro nghiên cứu `0,25%` equity. Thời gian lấy theo server. Journal ghi nhận tick thật từ 01/01/2026 đối với kỳ tháng 1–8 và từ ngày không muộn hơn 01/09/2026 đối với kỳ 84 ngày. MT5 có thể sinh tick cho phút thiếu dữ liệu, nên phạm vi tick do Journal báo chưa xác nhận độ phủ của từng phút. [Cách MT5 xử lý lịch sử tick](https://www.metatrader5.com/en/terminal/help/algotrading/tick_generation)

| Preset đối chứng | Tháng 1–8/2026, lệnh / PF | 01/09–07/12/2026, lệnh / PF |
| --- | ---: | ---: |
| Chuẩn kết hợp | 1.366 / 0,7402 | 1.332 / 0,7595 |
| Buy PB23 khoảng cách `2–8 ATR` | 89 / 1,7678 | 164 / 0,6414 |
| E07 retest 5 nến, TP EMA200 | 33 / 1,3115 | 63 / 0,9430 |

Đã đối chiếu `3.047` vị thế của sáu lượt đo với P&L ròng trong Journal. Tất cả có dữ liệu MAE/MFE và liên kết được với tín hiệu. Đo MAE/MFE theo báo giá thoát có thể khớp, với Fill và SL ban đầu làm mốc. Khoản commission, swap, fee và gross lấy từ lịch sử deal của MT5. [MQL5 Deal Properties](https://www.mql5.com/en/docs/constants/tradingconstants/dealproperties)

| Chỉ tiêu Buy PB23 | Tháng 1–8 | 01/09–07/12 |
| --- | ---: | ---: |
| Tổng lãi ròng của các lệnh thắng | 1.623,19 USD | 1.406,62 USD |
| Tổng lỗ ròng của các lệnh thua | 918,22 USD | 2.193,15 USD |
| Lãi trung bình / lỗ trung bình | 30,63 / 25,51 USD | 19,27 / 24,10 USD |
| MFE trung bình | 1,0472R | 0,7079R |
| Lệnh thua chưa từng đi thuận `0.5R` | 31/36 | 75/91 |
| Spread trung bình lúc vào, theo đơn vị giá | 0,681 | 0,404 |
| Swap / commission / fee cộng gộp | 0 / 0 / 0 USD | −9,31 / 0 / 0 USD |

Kỳ 84 ngày có ít lệnh thắng hơn theo tỷ lệ và tiền lời mỗi lệnh thắng cũng nhỏ hơn. Cả 91 lệnh thua đều đóng ở SL ban đầu. Spread lúc vào thấp hơn và chi phí ghi riêng chỉ tăng 9,31 USD, nên số liệu hướng tới chất lượng và độ dài nhịp đi thuận sau entry. Trong kỳ đầu, giao dịch thắng lớn nhất đạt `498,68 USD`. Khi bỏ riêng lệnh đó trong phép kiểm tra độ nhạy, PF giảm từ `1,7678` xuống khoảng `1,2247`.

## Kiểm thử từng giả thuyết

Chạy mỗi thay đổi độc lập trên build `1.010`. Giữ SL/TP, trailing, spread và rủi ro theo preset đối chứng của cùng setup, trừ thành phần đang thử. Các khoảng thời gian bên dưới đều đã dùng để nghiên cứu hồi cứu. Cột gộp tháng 1–8 là một lượt chạy liên tục, vì vậy có thể khác kết quả cộng theo từng khối reset vốn.

| Cấu hình | PF tháng 1–3 | PF tháng 4–5 | PF tháng 6–8 | PF tháng 1–8 / lệnh | PF kỳ 84 ngày / lệnh |
| --- | ---: | ---: | ---: | ---: | ---: |
| PB23 đối chứng | 1,1669 | 2,7188 | 2,2941 | 1,7678 / 89 | 0,6414 / 164 |
| PB23 đợi xác nhận tối đa 3 nến | 0,6674 | 0,7982 | 1,6482 | 0,8183 / 63 | **1,3085 / 97** |
| PB23 giới hạn râu xuyên `0,25 ATR` | 1,3210 | 5,4890 | 2,0987 | **2,5199 / 64** | 0,6138 / 123 |
| PB23 thoát sau 5 nến nếu chưa đạt `+0.5R` | 1,0751 | 2,7964 | 2,1388 | 1,7048 / 93 | 0,6369 / 178 |
| PB23 thoát sau 10 nến nếu chưa đạt `+0.5R` | 1,1626 | 2,7188 | 2,4619 | 1,7810 / 89 | 0,6107 / 166 |
| E07 đối chứng | 1,3494 | 3,6386 | 0,8086 | 1,3115 / 33 | 0,9430 / 63 |
| E07 tỷ lệ lời/lỗ dự kiến `≥ 1,5` | 1,0709 | 3,6386 | 0,5622 | 1,0696 / 27 | 1,0102 / 47 |

Ở kỳ 84 ngày, PB23 đợi xác nhận nâng win rate từ `44,51%` lên `60,82%` và giảm drawdown equity từ `7,89%` xuống `2,35%`, còn `1,15 lệnh/ngày`. Điều kiện râu xuyên thể hiện hiệu quả ở kỳ phát triển nhưng giảm PF ở kỳ 84 ngày. Bộ lọc tỷ lệ lời/lỗ E07 tính spread trong giá vào Ask/Bid. Giá trị commission/fee ước tính tại entry là `0` theo các lượt đối chứng trên server này. Khoản swap nếu phát sinh nằm trong P&L thực tế theo Journal.

## Độ trễ và thử ghép setup

Build `1.011` ghi riêng lúc bắt đầu chờ xác nhận PB23 và nến xác nhận. Trong kỳ 84 ngày có `551` setup bắt đầu chờ, `287` xác nhận (`52,09%`) và `97` khớp. Trong tháng 1–8 có `1.428` setup bắt đầu chờ, `868` xác nhận (`60,78%`) và `63` khớp. Tỷ lệ xác nhận cao hơn ở kỳ PF thấp cho thấy cần đo chất lượng sau xác nhận và các bước lọc thực thi, thay vì dùng số nến xác nhận làm chỉ số hiệu suất.

| Preset kiểm tra trên build `1.011` | Tháng 1–8, lệnh / PF | Kỳ 84 ngày, lệnh / PF |
| --- | ---: | ---: |
| Chuẩn kết hợp | 1.366 / 0,7402 | 1.332 / 0,7595 |
| PB23 đợi xác nhận | 63 / 0,8183 | 97 / 1,3085 |
| PB23 đợi xác nhận, trễ `200 ms` | 63 / 0,7902 | 97 / 1,3077 |
| PB23 đợi xác nhận + E07 với lời/lỗ ≥ `1,5` | 90 / 0,8861 | 144 / 1,1960 |

Ghép PB23 với E07 tăng tần suất kỳ 84 ngày từ `1,15` lên `1,71` lệnh/ngày và giảm PF từ `1,3085` xuống `1,1960` trên cùng một vị thế và cooldown. Giữ PB23 đợi xác nhận làm biến thể nghiên cứu, vì cải thiện ở kỳ 84 ngày nhưng suy giảm trong tháng 1–8. [Preset nghiên cứu PB23](./SP500ema-PB23-Follow3-Research.set)

## Trạng thái xác nhận và tái lập

- Bước tái lập, đo từng lệnh và thử các giả thuyết đã hoàn thành qua `55` lượt chạy. Tổng P&L từng vị thế của `49` lượt có log nghiên cứu khớp với kết quả Strategy Tester. Build cuối compile `0` lỗi, `0` cảnh báo và đạt `83/83` ca MQL5. SHA-256 của EX5 là `EBCC7D5EBFFE50A011BEBA8EF940E11CD3821F2DBE392D2EF53F2527E310FF65`.
- Chưa khóa ứng viên xác nhận PF `1,5`. PB23 chờ xác nhận và E07 đã được kiểm tra ở các kỳ đối chứng. Cả hai còn dưới mốc trên kỳ 84 ngày. Các tick sau kỳ đã dùng đến `09/12/2026` được dành cho xác nhận độc lập. Phần lịch sử mới trong terminal chưa đủ cho mốc lấy mẫu dự kiến, và lần thử tải thêm kho Exness trên máy này gặp lỗi kết nối. [Kho tick Exness](https://www.exness.com/tick-history/)
- Dùng [bảng 55 lượt backtest](./PF_Improvement_Runs_v1.011.csv) để đối chiếu ngày, build, cấu hình và kết quả. Chạy [công cụ xuất sổ](./Analyze-SP500emaResearch.mjs) với thư mục đầu ra và đường dẫn Tester Journal để tái tạo JSONL từng tín hiệu, từng vị thế và báo cáo `summary.json`. Các cột về phiên dùng nhóm 4 giờ server. Những báo giá ở thời điểm thoát được đánh dấu thiếu nếu mốc mili giây không khớp deal.
