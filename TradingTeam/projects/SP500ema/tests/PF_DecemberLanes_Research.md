# SP500ema — Cải thiện các nhóm âm trong phiên 14/12

Vòng kiểm thử ngày 15/12/2026 dùng `US500m`, khung `M1`, tick thật và độ trễ cố định `200 ms`. Kỳ dài từ 01/01 đến hết 07/12/2026 gồm 292 ngày giao dịch, với sàn 6.201 lệnh và trần 10 vị thế quản lý độc lập theo ticket.

Phiên 14/12 đã được dùng để tìm và kiểm tra thay đổi trong vòng này. Hai lượt 10–11/12 kiểm soát hồi quy bằng cách khởi tạo mới và duy trì trạng thái từ 01/12. Kỳ 16–30/11 được chạy riêng để đối chiếu hành vi của ứng viên và nằm trong mẫu 292 ngày.

## Kết quả v1.058

Ba lệnh SWEEP Buy mở trong giờ máy chủ 01–02 của đối chứng lỗ gộp 40,25 USD vào ngày 14/12. Lệnh lỗ lớn nhất của E01 Sell mở lúc 05:41 và lỗ 13,45 USD. Hai lệnh PB23 Sell lúc 05:46 và 05:48 lỗ tổng 9,36 USD. Mỗi lệnh trong số này đều có mức tiến triển thuận thấp trước khi đóng.

| Chỉ số | v1.057 đối chứng | v1.058 `DecemberLanesSweepStopWaitCombined` |
| --- | ---: | ---: |
| Lệnh trên 292 ngày | 6.495 | 6.518 |
| Net 292 ngày | +1.411,48 USD | +1.313,08 USD |
| PF 292 ngày | 1,2060 | 1,1892 |
| Net 16–30/11 | +354,06 USD | +318,52 USD |
| Net 14/12 | −39,92 USD | +17,66 USD |
| SWEEP Buy 14/12 | −38,09 USD | +6,70 USD |
| E01 Sell 14/12 | −10,80 USD | −8,98 USD |
| PB23 Sell 14/12 | −10,44 USD | −6,10 USD |

Ca phối hợp v1.058 giữ net dương cho cả 10 setup trên kỳ 292 ngày và cả ba nhóm mục tiêu trong kỳ 01–11/12 và hai lượt 10–11/12. Biến thể trailing SWEEP Buy dài hơn áp dụng chung các giờ đạt +56,49 USD ngày 14/12, đồng thời kéo SWEEP Buy xuống −2,01 USD trong lượt khởi tạo mới 10–11/12.

## Trailing SWEEP Buy theo giờ trên v1.059

`DecemberLanesSellBenchQuicker` dùng trailing SWEEP Buy `1,35 / 0,70 ATR` trong giờ 00–01 và `1,70 / 1,25 ATR` cho các lệnh mở từ 01–12 giờ máy chủ. Lệnh vào trong trạng thái giảm rủi ro trong ngày dùng mức trailing dành riêng cho trạng thái đó. Quy tắc E01 Sell xét thoát ticket thiếu đà sau 3 phút khi MFE dưới 0,055R và giá hiện tại đi ngược ít nhất 0,05R. Quy tắc áp dụng trong các khung 05–07, 21–22 và 23–24.

| Chỉ số | v1.057 đối chứng | v1.059 `DecemberLanesSellBenchQuicker` |
| --- | ---: | ---: |
| Lệnh trên 292 ngày | 6.495 | 6.589 |
| Lệnh/ngày | 22,24 | 22,57 |
| Net 292 ngày | +1.411,48 USD | +1.394,84 USD |
| PF 292 ngày | 1,2060 | 1,1989 |
| Drawdown equity | 2,42% | 2,17% |
| Net 16–30/11 | +354,06 USD | +272,65 USD |
| Net 14/12 | −39,92 USD | +59,36 USD |
| SWEEP Buy 14/12 | −38,09 USD | +36,20 USD |
| E01 Sell 14/12 | −10,80 USD | −2,54 USD |
| PB23 Sell 14/12 | −10,44 USD | −7,02 USD |

| Kỳ tháng 12 | SWEEP Buy | E01 Sell | PB23 Sell | Net tổng EA |
| --- | ---: | ---: | ---: | ---: |
| 10–11/12, khởi tạo mới | +6,41 USD | +6,74 USD | +6,63 USD | +81,42 USD |
| 10–11/12, giữ trạng thái từ 01/12 | +3,56 USD | +7,09 USD | +7,64 USD | +86,84 USD |

Trên kỳ 292 ngày, cả 10 setup và 17 nhóm Buy/Sell có lệnh đều có net dương. Số vị thế đồng thời cao nhất là 7 trên giới hạn 10. PF giảm từ 1,2060 xuống 1,1989 và còn cách mục tiêu 1,50.

Hai giai đoạn khởi tạo riêng đều có net tổng dương. Giai đoạn 01/01–31/08 đạt +612,15 USD với PF 1,2250. Giai đoạn 01/09–07/12 đạt +733,81 USD với PF 1,1797, trong đó E01 Sell âm 32,22 USD và PB23 Sell âm 9,16 USD.

[Preset MT5](./SP500ema-PF-DecemberLanes.set)

[Kết quả đối chiếu ngắn](./PF_DecemberLanes_Comparison.csv) · [Kỳ 292 ngày](./PF_DecemberLanes_Annual.csv) · [Net từng setup](./PF_DecemberLanes_Lanes.csv) · [Nhật ký kết quả từng lượt](./PF_DecemberLanes_Runs.csv)
