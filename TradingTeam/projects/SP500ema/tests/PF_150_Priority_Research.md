# SP500ema — Ưu tiên tăng Profit Factor

Vòng nghiên cứu ngày 16/12/2026 dùng US500m M1, tick thật, độ trễ cố định 200 ms và tối đa 10 vị thế độc lập. Kỳ chính có 292 ngày giao dịch từ 01/01 đến hết 07/12/2026. Mốc so sánh là preset nghiên cứu PF 1,2959 với 6.759 lệnh và net +1.623,88 USD. Thứ tự xếp hạng dùng PF trên kỳ chính, với sàn 6.201 lệnh và net tổng dương.

## Chọn giờ để kiểm thử

Journal của đối chứng có lãi gộp 7.111,56 USD và lỗ gộp 5.487,68 USD. Với cùng lãi gộp, PF 1,50 cần giảm thêm 746,64 USD lỗ gộp. Các cụm PB23 và E01 dùng để thiết kế bộ lọc lỗ ở cả phần 01/01–31/08 và 01/09–07/12 cùng kỳ. Bộ lọc SWEEP dùng thống kê theo giờ của cả kỳ. Các giờ đã được dùng để chọn cấu hình, nên kết quả kỳ chính đo mức cải thiện trên dữ liệu đã dùng trong nghiên cứu.

## Kết quả trên kỳ 292 ngày

| Cấu hình | Lệnh | PF | Net (USD) |
| --- | ---: | ---: | ---: |
| Đối chứng | 6.759 | 1,2959 | +1.623,88 |
| TP 5 ATR cho SWEEP Sell | 6.762 | 1,3005 | +1.647,53 |
| Giới hạn 2 vị thế PB23 hoặc E01 cùng setup và chiều | 6.410 | 1,2937 | +1.596,66 |
| Chặn SWEEP Buy giờ 06 và SWEEP Sell giờ 04, 12 theo máy chủ | 6.715 | 1,3266 | +1.663,19 |
| Kết hợp bộ lọc SWEEP với PB23 Sell giờ 19 và E01 Sell giờ 15, 16, 20 | 6.597 | 1,3402 | +1.718,44 |
| Phối hợp các bộ lọc giờ trên và TP 5 ATR cho SWEEP Sell | 6.601 | 1,3441 | +1.738,64 |
| Mở rộng bộ lọc giờ trong phạm vi sàn lệnh | 6.486 | 1,3646 | +1.812,40 |
| Bộ lọc giờ rộng để đo quan hệ giữa PF và số lệnh | 5.803 | 1,4090 | +1.942,93 |
| Khôi phục PB23 Sell giờ 00, 06, 14 và 23 từ bộ lọc rộng | 6.312 | 1,3758 | +1.858,59 |
| Lọc thêm PB23 Sell giờ 15, 16 và E01 Sell giờ 13 | 5.636 | 1,4206 | +1.976,12 |
| Tập trung thêm PB23 Sell, E01 và E04 vào các giờ có kết quả tốt hơn | 4.979 | 1,4783 | +2.113,97 |
| Chặn riêng E04 Buy giờ 12, PB200 Buy giờ 10 và E02 Buy giờ 12 | 4.973 | 1,5241 | +2.277,89 |
| Chặn hai giờ SWEEP Buy 05, 11 và E02 Buy giờ 12 | 4.921 | 1,5136 | +2.142,77 |
| Thêm bộ lọc E01 Sell giờ 19 vào phương án chặn ba giờ Buy | 4.864 | 1,5320 | +2.268,23 |
| Mở lại giờ PB23/E01 Sell với lot ưu tiên 10% trên nền lọc tập trung | 6.844 | 1,3910 | +1.877,74 |
| Mở lại cùng các giờ với lot ưu tiên 25% | 6.847 | 1,3898 | +1.874,57 |
| Chỉ mở lại giờ PB23 Sell với lot ưu tiên 15% | 6.534 | 1,3839 | +1.838,90 |

Ở lượt sàng lọc 01/10–07/12, giảm phần ngân sách tối đa của các setup thông thường 15%–45% cho PF 1,3328–1,3467, so với 1,3519 của đối chứng. Thoát PB23 Sell hoặc E01/PB23 Sell sau hai nến vượt EMA200 cho PF 1,2151 và 1,2045 trong các cấu hình đã thử.

Cấu hình PF 1,3646 có PF 1,4797 khi chạy riêng 01/10–07/12. Sáu cấu hình dời SL một phần sau khi lệnh đi thuận đạt PF 1,2922–1,4406 trên kỳ này.

Cấu hình khôi phục bốn giờ PB23 Sell đạt PF 1,5142 trong lượt sàng lọc 58 ngày và PF 1,3758 trên kỳ chính. Kỳ 07–12/2025 lỗ 306,44 USD với PF 0,8560. Hai phiên 14–15/12/2026 lỗ 15,27 USD với PF 0,8965. Trên kỳ chính, net của PB200 Buy là −17,31 USD và E06 Buy là −23,25 USD khi tính cả các lệnh gộp. Các khoản này được ghi nhận cho vòng xử lý net.

## Kết quả cuối vòng

| Preset v1.070 | Lệnh/ngày kỳ chính | Net 07–12/2025 | Net 14–15/12/2026 |
| --- | ---: | ---: | ---: |
| PF 1,5320, 4.864 lệnh | 16,66 | −330,54 USD | −32,71 USD |
| PF 1,3910, 6.844 lệnh | 23,44 | −310,60 USD | −8,78 USD |

Preset PF 1,5320 vượt 10 lệnh/ngày và còn thiếu 1.337 lệnh so với sàn nghiên cứu 6.201. Preset PF 1,3910 tăng 85 lệnh và 253,86 USD net so với đối chứng PF 1,2959. Strategy Tester dùng preset PF 1,3910 để giữ sàn lệnh. Các khoản âm theo setup và theo kỳ được lưu để xử lý ở vòng sau.

Trong preset đang nạp, các nhóm Buy còn âm trên kỳ chính là E06 −13,79 USD, PB200 −5,22 USD và E03 −5,04 USD khi tính cả lệnh gộp. Đã đối chiếu 66 lượt với Journal, kiểm tra 224 đầu vào của từng preset đã lưu và xác nhận đỉnh vị thế đồng thời lần lượt là 7 và 8 trên trần 10.

[Preset PF 1,5320](./SP500ema-PF-150-Priority-Highest.set) · [Preset đang nạp](./SP500ema-PF-150-Priority.set) · [Các lượt chạy](./PF_150_Priority_Runs.csv) · [Kết quả theo setup và chiều](./PF_150_Priority_Lanes.csv)
