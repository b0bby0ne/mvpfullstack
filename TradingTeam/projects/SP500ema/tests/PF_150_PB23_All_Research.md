# SP500ema — PF từng setup từ 1,50

Kỳ chính là 01/01–07/12/2026, gồm 292 ngày giao dịch US500m M1. Các lượt Strategy Tester dùng tick thật, độ trễ cố định 200 ms và tối đa 10 vị thế độc lập. Setup được tính theo mọi vị thế mang tín hiệu tương ứng. Tổng EA đếm từng vị thế một lần.

Đối chứng v1.078 có PB23 PF 1,1859, 4.142 lệnh và lãi ròng +352,89 USD. PB23 Sell chiếm 3.577 lệnh với PF 1,1173. PB23 Buy đạt PF 1,5214 trên 565 lệnh. Toàn EA đạt PF 1,5563 với 6.519 lệnh và lãi ròng +2.045,22 USD.

Thử giới hạn giờ Sell của PB23 thuần giúp PB23 đạt PF 1,7938 với 1.209 lệnh. Khi lệnh PB23 ít hơn, tập vị thế khớp của các setup khác cũng thay đổi, khiến PB200, E01 và E07 thiếu mốc 1,50 ở lượt này. Lọc giờ trên cả tín hiệu PB23 chồng lấp làm thay đổi thêm tập Buy khớp ở các giờ mới. Nhóm thử đó có PF PB23 thấp hơn 1,50 trên kỳ chính.

Các lượt kết hợp tiếp theo giới hạn riêng giờ giao dịch của E01 và E07, đồng thời loại một số tổ hợp Buy chứa PB200 ở các giờ bất lợi. Sau các thay đổi này, phần lớn các setup vượt lại mốc 1,50. Sổ lệnh E06 còn hai nhóm âm ở 12h và 16h theo giờ máy chủ. Đo lại các biến thể lọc hai giờ này cho bốn cấu hình có đủ 10 setup giao dịch và mọi PF hữu hạn từ 1,50 trên kỳ chính.

| Giờ E06 bị loại thêm | Lệnh toàn EA | PF PB23 | PF E06 | PF toàn EA | Net toàn EA (USD) |
| --- | ---: | ---: | ---: | ---: | ---: |
| 12h, cấu hình gom các điều kiện PB200 | 4.129 | 1,5270 | 2,2326 | 1,8281 | +2.365,30 |
| 16h, cấu hình gom các điều kiện PB200 | 4.114 | 1,5310 | 2,0194 | 1,8362 | +2.377,56 |
| 12h và 16h, cấu hình giữ phạm vi rộng của PB200 | 4.103 | 1,5361 | 21,9922 | 1,8126 | +2.322,49 |
| 12h, cấu hình có ít điều kiện giờ hơn | 4.231 | 1,5097 | 2,2120 | 1,7712 | +2.266,02 |

## Preset v1.079 đã nạp vào Strategy Tester

Preset được chọn khi cả 10 setup có lệnh và tất cả PF hữu hạn từ 1,50 trên kỳ chính. Trong ba cấu hình có lãi ròng cao nhất được chạy lại trên cả năm 2025, cả ba còn âm ở PB23. Cấu hình cuối có mức âm PB23 thấp nhất trong nhóm này và lãi ròng cao nhất trên kỳ chính.

PB23 Sell thuần vào ở các giờ máy chủ 2h, 3h, 7h, 12h, 13h, 17h và 18h. PB23 Buy thuần giữ 8h–10h. Cấu hình giới hạn một số giờ riêng của E01, E07 và các lệnh có tổ hợp PB200 chồng lấp. E06 giao dịch ở 11h–15h và 19h–20h. Các điều kiện giờ được chọn sau khi xem dữ liệu kỳ chính nên số liệu của kỳ này là kết quả sau tinh chỉnh.

| Setup | Lệnh kỳ chính | PF | Lãi ròng (USD) |
| --- | ---: | ---: | ---: |
| PB23 | 1.627 | 1,5310 | +466,79 |
| PB200 | 165 | 3,5373 | +104,51 |
| E01 | 1.390 | 1,7735 | +441,48 |
| E02 | 380 | 1,9648 | +227,15 |
| E03 | 9 | 4,6438 | +5,32 |
| E04 | 572 | 2,2238 | +298,32 |
| E05 | 17 | Lỗ gộp bằng 0 | +18,94 |
| E06 | 42 | 2,0194 | +14,22 |
| E07 | 44 | 1,9760 | +145,32 |
| SWEEP | 236 | 1,9869 | +838,02 |
| Toàn EA | 4.114 | 1,8362 | +2.377,56 |

So với v1.078 trên kỳ chính, PB23 giảm 2.515 lệnh và tăng lãi ròng 113,90 USD. Toàn EA giảm 2.405 lệnh, còn 14,09 lệnh/ngày, và tăng lãi ròng 332,34 USD.

| Kỳ kiểm tra riêng | Lệnh PB23 | PF PB23 | Net PB23 (USD) | PF toàn EA | Net toàn EA (USD) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Cả năm 2025, chạy liên tục | 1.060 | 0,8253 | −160,12 | 0,8832 | −424,52 |
| Nửa cuối 2024 | 141 | 0,5650 | −64,29 | 0,7372 | −159,54 |

Bản v1.079 biên dịch 0 lỗi, 0 cảnh báo và qua 182 kiểm thử tín hiệu. Journal đối chiếu số lệnh và lãi lỗ theo đúng đầu vào của từng lượt. Preset được kiểm tra khớp đầu vào và nạp lại ở cấu hình 200 ms trên kỳ chính.

- [Preset v1.079](./SP500ema-PF-150-PB23-All.set).
- [Số liệu từng lượt](./PF_150_PB23_Runs.csv) và [chi tiết setup theo từng chiều](./PF_150_PB23_Lanes.csv).
