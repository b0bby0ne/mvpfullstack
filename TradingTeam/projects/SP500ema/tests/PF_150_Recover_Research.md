# SP500ema — Thoát âm E03 và E06

Các lượt chạy dùng US500m M1, tick thật, độ trễ cố định 200 ms và tối đa 10 vị thế độc lập. E03 và E06 được tính theo mọi vị thế có tín hiệu tương ứng, kể cả vị thế trùng nhiều setup. Kết quả toàn EA tính mỗi vị thế một lần. Vòng này cho phép giảm số lệnh.

| Kỳ đối chứng v1.075 | Setup | Lệnh | PF | Lãi ròng (USD) |
| --- | --- | ---: | ---: | ---: |
| Nửa đầu 2025 | E03 | 3 | 0,1524 | −1,78 |
| Nửa đầu 2025 | E06 | 125 | 0,8150 | −19,10 |
| Nửa cuối 2025 | E03 | 5 | 0,6370 | −0,49 |
| Nửa cuối 2025 | E06 | 64 | 2,2250 | +27,77 |
| Kỳ chính 01/01–07/12/2026 | E03 | 16 | 2,0538 | +4,31 |
| Kỳ chính 01/01–07/12/2026 | E06 | 102 | 3,1126 | +40,52 |
| Kỳ chính 01/01–07/12/2026 | Toàn EA | 6.557 | 1,5638 | +2.073,79 |

E06 thử khung 11h–16h và 19h–20h theo giờ máy chủ. Khi chỉ thay đổi E06, kỳ nửa đầu 2025 đạt 78 lệnh, PF 1,8299 và net +23,67 USD. Trên bản kết hợp với E03, cùng khung giờ đạt PF 1,8306 và net +23,69 USD trong lượt sàng lọc ban đầu.

Với E03, mở rộng ghi nhận tín hiệu cho 11 lệnh nửa đầu 2025, 12 lệnh nửa cuối 2025 và 38 lệnh kỳ chính. Journal ghi độ dốc EMA200, khoảng cách hai EMA, độ vượt đỉnh hoặc đáy nến trước và mức giá đi thuận hoặc bất lợi của từng vị thế. Nhiều lệnh lỗ đi thuận rất ít trước khi chạm stop. Stop chung 1,35 ATR cải thiện nửa cuối 2025 nhưng làm E03 âm trên kỳ chính, vì một số lệnh Buy bị dừng trước khi hồi. Vòng kế tiếp kiểm tra giá xác nhận sau nến tín hiệu và stop riêng theo chiều E03.

## Preset v1.078 đã nạp

E03 cần nến đóng phá đỉnh hoặc đáy nến trước ít nhất 0,50 ATR. Stop giới hạn ở 2 ATR cho Buy và 1,35 ATR cho Sell. Các khung được phép theo giờ máy chủ là 0h–2h, 11h–15h và 19h–23h của E03, 11h–16h và 19h–20h của E06. Quy tắc dời stop về giá vào lệnh tại 0,70 ATR vẫn áp dụng. Cấu hình được chọn giữ nhiều lệnh E03 nhất trên kỳ chính trong ba cấu hình qua tiêu chí của vòng này.

| Kỳ chạy | Setup | Lệnh | PF | Lãi ròng (USD) |
| --- | --- | ---: | ---: | ---: |
| Nửa đầu 2025 | E03 | 3 | Lỗ gộp bằng 0 | +0,92 |
| Nửa đầu 2025 | E06 | 78 | 1,8306 | +23,69 |
| Nửa cuối 2025 | E03 | 3 | 1,7917 | +0,38 |
| Nửa cuối 2025 | E06 | 48 | 4,3875 | +34,62 |
| Cả năm 2025, chạy liên tục | E03 | 5 | 3,0980 | +1,07 |
| Cả năm 2025, chạy liên tục | E06 | 126 | 2,5629 | +59,92 |
| Cả năm 2025, chạy liên tục | Toàn EA | 5.381 | 0,9249 | −323,74 |
| Kỳ chính 01/01–07/12/2026 | E03 | 8 | 3,8855 | +4,79 |
| Kỳ chính 01/01–07/12/2026 | E06 | 61 | 2,1069 | +20,29 |
| Kỳ chính 01/01–07/12/2026 | Toàn EA | 6.519 | 1,5563 | +2.045,22 |

Kỳ chính giảm 38 lệnh so với v1.075, còn 22,33 lệnh/ngày và đạt đỉnh 8 vị thế đồng thời. Hai nửa năm 2025 được chạy riêng trong quá trình chọn tham số. Lượt cả năm 2025 khởi chạy liên tục với cùng preset đã chốt, nên lệnh thực thi có thể khác tổng hai lượt nửa năm.

### Kỳ ngoài mẫu 01/07–31/12/2024

E03 không có lệnh. E06 đạt PF 1,2682 và lãi ròng +5,48 USD trên 36 lệnh. Toàn EA đạt PF 0,7038 và âm 234,77 USD trên 894 lệnh. Kỳ này được chạy sau khi chọn preset. Mẫu E03 còn nhỏ ngay cả ở kỳ đã tinh chỉnh.

Mã nghiên cứu v1.078 biên dịch 0 lỗi, 0 cảnh báo và qua 182 kiểm thử tín hiệu. Số lệnh và lãi lỗ được đối chiếu với Journal theo đúng tham số đã chạy.

- [Preset v1.078](./SP500ema-PF-150-Recover.set).
- [Kết quả từng lượt](./PF_150_Recover_Runs.csv) và [chi tiết các setup](./PF_150_Recover_Lanes.csv).
