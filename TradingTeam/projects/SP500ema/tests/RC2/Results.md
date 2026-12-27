# SP500ema · Kết quả vòng RC2

**Giữ RC1 v1.081 trên demo.** Không phương án mới nào qua đủ tiêu chí đã đặt. v1.082 chỉ chạy trong Strategy Tester. Chưa có căn cứ chuyển sang chạy demo RC2 hoặc giao dịch thật.

[Mở báo cáo tương tác](./Report.html) · [So sánh ngưỡng](./Screen.csv) · [Kết quả 55 lượt](./Runs.csv) · [Phân tích theo setup](./Lanes.csv) · [Từng quý](./Quarters.csv) · [Chú giải và cách tái lập](../../research/RC2/README.md)

## A1+B1 cải thiện PF ở kỳ chính nhưng không ổn định

A1 yêu cầu E01 SELL thuần đóng dưới đáy nến trước. B1 yêu cầu E02 SELL thuần chờ thêm một nến đóng dưới EMA23. Tổ hợp được chọn để đo tác động của hai thay đổi cùng lúc vì cả hai đều tăng PF kỳ chính và giảm lỗ trong tuần chẩn đoán. PB23 giữ nguyên trong tổ hợp vì các phương án thoát sớm làm giảm lợi nhuận kỳ chính.

| Kỳ theo giờ máy chủ | Lệnh RC1 → A1+B1 | PF RC1 → A1+B1 | Net USD RC1 → A1+B1 | DD equity RC1 → A1+B1 |
|---|---:|---:|---:|---:|
| Nửa đầu 2024 | 7 → 6 | 0,3784 → 0,3364 | −9,33 → −9,96 | 0,1711% → 0,1745% |
| Nửa cuối 2024 | 439 → 417 | 1,2748 → 1,4163 | +82,62 → +105,09 | 0,6469% → 0,5881% |
| Cả năm 2025 | 2.881 → 2.693 | 1,1222 → 1,0953 | +304,42 → +225,83 | 2,1956% → 2,2412% |
| 01/01–07/12/2026 | 3.063 → 2.745 | 1,7905 → 1,8306 | +1.761,22 → +1.685,16 | 1,6825% → 1,7354% |
| 08–15/12/2026 | 122 → 104 | 0,6442 → 0,8420 | −71,11 → −24,99 | 1,0248% → 0,8251% |

A1+B1 có 8/10 quý tinh chỉnh dương, nhưng chỉ 4/10 quý có net cao hơn RC1. Kỳ chính còn 9,40 lệnh/ngày và tỷ lệ thắng 88,71%. PF tăng 0,0401 trong khi net giảm 76,06 USD. PF năm 2025 dưới mốc 1,1222 và drawdown năm 2025 cùng kỳ chính tăng. Tuần 08–15/12 đã dùng để định hướng thay đổi, không còn độc lập với RC2. Mẫu nửa đầu 2024 quá ít lệnh để xác nhận hiệu quả.

### Đối chiếu khi bỏ từng thay đổi

| Cấu hình | PF năm 2025 | PF kỳ chính | Net kỳ chính USD | Net 08–15/12 USD |
|---|---:|---:|---:|---:|
| Đối chứng | 1,1222 | 1,7905 | +1.761,22 | −71,11 |
| Chỉ A1 | 1,0897 | 1,8102 | +1.737,51 | −39,09 |
| Chỉ B1 | 1,1104 | 1,8082 | +1.712,83 | −52,77 |
| A1+B1 | 1,0953 | 1,8306 | +1.685,16 | −24,99 |

## Vì sao không áp dụng thoát sớm trên diện rộng

- Sáu lệnh thua PB23 SELL và E02 SELL thuần trong tuần chẩn đoán đều đóng do SL. Năm trong sáu từng đi thuận từ 0,87 ATR tín hiệu trở lên. Nhưng diễn biến thuận cũng phổ biến trong nhóm thắng. Trên kỳ chính, 566/567 lệnh thắng PB23 SELL thuần từng đi thuận ít nhất 0,50 ATR tín hiệu.
- Dời SL sớm về giá mở ở 0,50 ATR trailing cho PB23 SELL giảm lỗ nhóm này trong tuần chẩn đoán từ 17,89 xuống 5,64 USD. Trong kỳ chính, net của nhóm giảm từ +246,59 xuống +113,36 USD. C1 và C2 còn khiến nhóm chuyển sang âm lần lượt 57,67 và 59,91 USD. Không đổi trailing chung.
- A2 nâng PF 2025 lên 1,1318 nhưng tăng drawdown 2025 và kỳ chính. B2 làm lỗ tuần chẩn đoán tăng lên 83,08 USD. Xem [thay đổi so với đối chứng](./Deltas.csv), [diễn biến sau khi mở](./Excursions.csv) và [dữ liệu hành trình](./Paths.csv).
- Trong A1+B1, nhóm lệnh trùng E01+E04 vẫn âm 13,90 USD chỉ với hai lệnh. Không loại E04 dựa trên mẫu này. SWEEP dương 17,79 USD, còn 0,38 USD nếu bỏ lệnh thắng lớn nhất. Ưu tiên kiểm tra độ ổn định theo phiên và ảnh hưởng của một lệnh thắng lớn trước khi thử thêm bộ lọc.

## Bằng chứng và phạm vi

- 11 cấu hình gồm một đối chứng và 10 phương án, mỗi cấu hình chạy 5 kỳ US500m M1, 200 ms, 10.000 USD, đòn bẩy 1:100, tối đa 10 vị thế độc lập. A2 và C1 sử dụng trực tiếp các đầu vào có sẵn của 1.081. Các lượt khác dùng bản nghiên cứu 1.082.
- Đính chính khi kiểm tra lại Journal trong vòng RC3. Cả 55 lượt chọn chế độ dựa trên tick thật, nhưng lịch sử tick thật US500m bắt đầu từ 01/01/2026. Các kỳ 2024 và 2025 sử dụng tick mô phỏng từ nến M1. [MetaQuotes mô tả cách Tester xử lý phút thiếu tick](https://www.metatrader5.com/en/terminal/help/algotrading/tick_generation). Các con số trên giữ nguyên.
- 0 lỗi, 0 cảnh báo khi biên dịch. 217 ca kiểm thử đạt. Đối chiếu 55 lượt với Journal, tổng cộng 71.815 vị thế tính cả những lần chạy lại. Đây không phải 71.815 giao dịch độc lập. Toàn bộ 6.512 vị thế Trace khớp RC1 về ID, thời điểm mở, chiều, nhóm setup và net. Đầy đủ 6.512 bản ghi hành trình. Báo cáo đã kiểm tra 330 tổ hợp bộ lọc và 110 ô theo quý.
- Chưa chọn ứng viên cho kỳ kiểm tra mới. Duy trì RC1 trên demo và tách nhật ký. Chưa nghiệm thu khôi phục sau mất kết nối, khớp một phần, lỗi broker, giới hạn vị thế thứ 11 hoặc vận hành đồng thời khi có lệnh của EA khác. Không gây sự cố trên terminal đang quản lý vị thế để kiểm tra các tình huống này.
- Đánh giá tiếp theo cần dữ liệu chưa tham gia lựa chọn cấu hình, cùng ít nhất 20 phiên và 200 vị thế đóng riêng mỗi kỳ theo [kế hoạch](../../docs/RC2_Improvement_Plan.md). Không dùng dữ liệu demo RC1 để nghiệm thu RC2.
