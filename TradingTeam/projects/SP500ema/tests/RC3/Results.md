# SP500ema 1.083 · Kết quả RC3

**Đã đưa tổng tuần chẩn đoán về dương trên hai cấu hình. Chưa có cấu hình đạt đồng thời mục tiêu vòng này và mọi điều kiện sàng lọc RC2.** Chỉ dùng bản 1.083 trong Strategy Tester. Không tự thay RC1.

[Báo cáo tương tác](./Report.html) · [Sàng lọc](./Screen.csv) · [Số liệu 55 lượt](./Runs.csv) · [Kết quả theo setup](./Lanes.csv) · [Độ nhạy](./Sensitivity.csv) · [Quy tắc từng bản](./README.md)

## Ba lựa chọn đáng chú ý

| Phương án | PF 2025 | PF kỳ chính | Net chính USD | DD chính | Lệnh/ngày | Net 08–15/12 USD | PF 08–15/12 |
|---|---:|---:|---:|---:|---:|---:|---:|
| RC1 đối chứng | 1,1222 | 1,7905 | +1.761,22 | 1,6825% | 10,49 | −71,11 | 0,6442 |
| Guard | 1,1660 | 1,8471 | +1.700,01 | 1,4921% | 9,11 | −36,12 | 0,7997 |
| ConfirmExit | 1,1254 | 1,8152 | +1.620,00 | 1,7084% | 8,77 | +8,01 | 1,0597 |
| ConfirmTaper | 1,1157 | 1,8239 | +1.622,02 | 1,6088% | 8,74 | +19,14 | 1,1497 |

- **ConfirmExit** là cấu hình duy nhất cùng lúc giữ PF kỳ chính trên 1,80, nâng PF 2025 và đưa 08–15/12 về dương. Tuy nhiên DD chính tăng 0,0259 điểm phần trăm và net 2025 giảm từ 304,42 xuống 284,75 USD. Bỏ lệnh thắng lớn nhất, tuần chẩn đoán còn −9,86 USD. Kỳ chính PB23 tính cả tín hiệu trùng có PF 1,4570, dưới mốc 1,50.
- **ConfirmTaper** là phép thử bổ sung sau 50 lượt. Giảm một nửa hệ số rủi ro cơ sở cho E02 SELL thuần cách EMA23 dưới 0,50 ATR tại quyết định khớp. Tuần chẩn đoán đạt 98 lệnh, thắng 81, net tăng 90,25 USD so với đối chứng. Bỏ lệnh tốt nhất còn +1,27 USD, bỏ ngày mở lệnh tốt nhất còn −4,07 USD. PF 2025 không đạt mức đối chứng. Ưu tiên theo dõi phương án này trên dữ liệu mới để đánh giá độ bền của kết quả tuần.
- **Guard** đạt PF kỳ chính và PF 2025 cao nhất vòng này, DD kỳ chính thấp nhất. Lọc E02 SELL theo khoảng cách tới EMA23 và E01 SELL theo spread khi EMA200 giảm mạnh. Phương án qua sàng lọc lịch sử nhưng tuần chẩn đoán còn âm. Dùng làm đối chiếu khi nghiên cứu thêm.
- Các kỳ 2024–2025 chạy với tick sinh từ nến M1. Hai kỳ 2026 chạy ở chế độ dựa trên tick thật. Journal của terminal xác định mốc bắt đầu tick thật là 01/01/2026. [Nguồn từng kỳ](./Sources.csv) · [Mô tả của MetaQuotes về dữ liệu tick thiếu](https://www.metatrader5.com/en/terminal/help/algotrading/tick_generation).

## Tuần 08–15/12/2026 · Nhóm không trùng

| Nhóm | RC1 USD | ConfirmExit USD | ConfirmTaper USD |
|---|---:|---:|---:|
| PB23 | −12,19 | +7,36 | +7,41 |
| E01 | −25,94 | −0,21 | −0,21 |
| E02 | −28,95 | −10,78 | −4,58 |
| E03 | 0 lệnh | −2,14 | −2,14 |
| SWEEP | +9,87 | +27,68 | +32,56 |
| Tín hiệu trùng | −13,90 | −13,90 | −13,90 |
| Tổng | −71,11 | +8,01 | +19,14 |

Các setup khác không phát sinh lệnh trong ba cấu hình này ở tuần chẩn đoán. Khi tính từng setup bao gồm lệnh trùng, không cộng trực tiếp các hàng. Riêng ConfirmTaper, SWEEP đóng góp 32,56 USD. Phần còn lại là −13,42 USD. Việc thay đổi một setup còn làm thay đổi những lệnh khớp khác. [Đối chiếu từng nhóm](./Contribution.csv) · [Đối chiếu theo phút, chiều và bộ tín hiệu](./Matching.csv).

## Phạm vi xác nhận

Kỳ chính là 01/01–07/12/2026. Tuần 08–15/12 đã tham gia định hướng nghiên cứu, chưa chứng minh được khả năng sinh lời trên dữ liệu mới. Nửa đầu 2024 chỉ có 5–7 lệnh tùy phương án. Không có kết quả forward demo cho RC3. Giữ riêng cấu hình và ngưỡng trước khi xét một kỳ mới chưa dùng tinh chỉnh. Tiêu chí tiếp theo gồm PF ≥ 1,50 và net dương ngoài mẫu, đủ 20 phiên và 200 vị thế đóng, đồng thời kiểm soát drawdown và theo dõi từng nhóm.

55 lượt gồm đối chứng, sáu phương án riêng và bốn tổ hợp trên năm kỳ, mỗi lượt US500m M1 với độ trễ 200 ms. 234 kiểm thử đạt, 0 lỗi và 0 cảnh báo biên dịch. Đối chiếu 67.585 vị thế tính cả chạy lại, 6.512 vị thế đối chứng khớp RC1. Kiểm tra 330 tổ hợp bộ lọc và 110 ô quý. Thư mục Tester chứa EX5 và các preset nghiên cứu, chỉ dùng với Strategy Tester. Xem [xác nhận biên dịch](./Validation.txt).
