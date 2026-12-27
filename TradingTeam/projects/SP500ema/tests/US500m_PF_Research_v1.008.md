# SP500ema — Nghiên cứu profit factor 1.5

## Kết quả

Buy pullback EMA23 với nến xác nhận mạnh và khoảng cách hai EMA từ `2` đến dưới `8 ATR` đạt PF `1,7678` trên kỳ phát triển và `1,8510` trong hai ngày chưa dùng. Kỳ đối chứng dài cho PF `0,6414`. Cùng cấu hình chưa chứng minh được mốc PF `1.5` ổn định.

| Giai đoạn theo giờ server | Ngày hợp lệ | Lệnh đóng | Lệnh/ngày | Win rate | PF ròng | Drawdown equity |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Phát triển, 01/01–31/08/2026 | 208 | 89 | 0,43 | 59,55% | **1,7678** | 1,61% |
| Đối chứng, 01/09–07/12/2026 | 84 | 164 | 1,95 | 44,51% | 0,6414 | 7,89% |
| Đối chứng với độ trễ cài đặt 200 ms, 01/09–07/12/2026 | 84 | 163 | 1,94 | 43,56% | 0,6483 | 8,01% |
| Dữ liệu mới, 08–09/12/2026 | 2 | 8 | 4,00 | 62,50% | **1,8510** | 0,62% |

PF tính theo P&L ròng của vị thế đóng. Strategy Tester dùng `US500m M1` trên `Exness-MT5Trial7`, chế độ tick thật, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100` và độ trễ `0` trừ lượt đối chứng ghi riêng. Cấu hình được chốt trước khi thử trên kỳ tháng 9–12 và hai ngày mới. Kết quả đường cơ sở trên kỳ tháng 9–12 đã được biết từ bản `1.002`.

## Những thay đổi đã kiểm thử

Qua `89` lượt, đường cơ sở tháng 1–8 có PF `0,7402`. Nhóm Buy PB23 với nến mạnh và trailing sớm đạt `1,3804` trên 104 lệnh. Thêm khoảng cách `2–8 ATR` nâng PF lên `1,7678` trong kỳ phát triển. Hai khoảng lân cận `2+ ATR` và `4–8 ATR` cho PF `0,6283` và `0,6793` trên kỳ đối chứng 84 ngày. Thay đổi cận EMA không đảo ngược kết quả ở kỳ đó.

- **Thoát theo EMA23.** Ở nhóm PB23 với trailing sớm, thoát khi nến đóng xuyên EMA23 hoặc vượt biên `0.25 ATR` hay `0.50 ATR` cho PF lần lượt `0,9384`, `1,3269` và `1,3638` trên kỳ phát triển. Đối chứng giữ trailing và SL/TP ban đầu đạt `1,3804`.
- **Xu hướng 30 phút.** Các cấu hình thử thêm độ dốc EMA200 hoặc hiệu suất di chuyển giá trên M1 có PF tối đa `0,7015` trên kỳ đối chứng 84 ngày.
- **E07.** Bản retest tối đa 5 nến cho PF `1,0819` và `0,9894` ở hai kỳ dài. Dùng EMA200 làm TP với retest tối đa 7 nến đạt `1,4293` trên 35 lệnh tháng 1–8, sau đó là `0,9431` trên 66 lệnh tháng 9–12.

Toàn bộ kết quả cùng input từng lượt nằm trong [bảng dữ liệu nghiên cứu PF](./PF_Research_Runs.csv). Ô trống ở các input được bổ sung sau nghĩa là bản build tương ứng dùng hành vi mặc định của thời điểm đó.

## Tái lập và trạng thái

- [Preset PB23 nghiên cứu](./SP500ema-PB23-Gap2to8.set) dùng nến xác nhận mạnh, Buy, khoảng cách `2 ≤ EMA gap / ATR < 8`, SL `1.5 ATR`, TP `3 ATR`, kích hoạt trailing `1.25 ATR` và khoảng cách trailing `0.65 ATR`.
- Build `1.008` compile với `0` lỗi, `0` cảnh báo. SHA-256 `23439D41E33A95D3893302F5D6301A0D2204A4C3B884EB7B815D377D89012E4D`. Bộ kiểm thử MQL5 đạt `70/70` ca. Lượt hồi quy `1.008` tái lập PF `0,6414` của preset nghiên cứu và `0,7595` của [preset chuẩn](./SP500ema-US500m.set) trên kỳ 84 ngày.
- Sau khi dùng hai ngày 08–09/12, phần tick thật độc lập còn lại trong terminal chưa đủ cho một kỳ đối chứng mới dài hơn. Trang Exness công bố kho báo giá Bid/Ask có thể tải. Máy thử nghiệm chưa kết nối được để lấy tệp, và Exness ghi nhận kho tải sử dụng nguồn giá có thể khác server MT5 demo. [Kho tick Exness](https://www.exness.com/tick-history/) · [Nguồn tick theo Exness Help Center](https://get.exness.help/hc/en-us/articles/360021547851-Tick-history)
- Preset Buy PB23 được giữ để nghiên cứu trong Tester. Kết quả hiện tại chưa đủ để nghiệm thu giao dịch demo.
