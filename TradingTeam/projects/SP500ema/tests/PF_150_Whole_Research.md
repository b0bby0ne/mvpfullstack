# SP500ema — PF toàn bộ EA trên 292 ngày

Kỳ kiểm thử dùng US500m M1, tick thật, độ trễ cố định 200 ms và tối đa 10 vị thế độc lập. Kỳ chính gồm 292 ngày giao dịch, từ 01/01 đến hết 07/12/2026. Mục tiêu là PF toàn EA từ 1,50 với ít nhất 6.201 lệnh. Đối chứng đạt PF 1,3910, 6.844 lệnh và net +1.877,74 USD.

## Thiết kế bộ lọc

Từ Journal, nhóm các vị thế theo đúng tập setup, chiều giao dịch và giờ mở lệnh máy chủ. Ví dụ, một nhóm kết hợp PB23 và E04 được tính riêng với PB23 thuần. Mỗi nhóm được đánh giá bằng lãi gộp và lỗ gộp của chính nó. Để tạo ứng viên, chọn các nhóm có thể cải thiện PF khi bỏ bớt trong giới hạn số lệnh đã định, rồi chạy lại toàn EA trên tick thật. Phép tính từ Journal chỉ dùng để sàng lọc vì các lệnh khớp và phần rủi ro còn lại thay đổi khi chạy lại.

## Các kết quả đã xác nhận

| Cấu hình | Lệnh | PF | Net (USD) |
| --- | ---: | ---: | ---: |
| Đối chứng | 6.844 | 1,3910 | +1.877,74 |
| Cho phép mỗi vị thế dùng toàn bộ phần ngân sách còn trống trong trần tài khoản | 6.429 | 1,4162 | +2.068,40 |
| Bộ lọc giờ, phạm vi hẹp | 6.790 | 1,4863 | +1.999,09 |
| Bộ lọc giờ, phạm vi rộng hơn | 6.602 | 1,4883 | +1.987,43 |
| Điều chỉnh hẹp từ sổ lệnh đã lọc | 6.624 | 1,5129 | +2.060,46 |
| Điều chỉnh thêm từ sổ lệnh đã lọc | 6.592 | 1,5221 | +2.078,00 |

Các giờ và nhóm setup được chọn từ chính kỳ chính. Lượt 6.592 lệnh có lãi gộp 6.058,06 USD và lỗ gộp 3.980,06 USD, tương ứng PF 1,52210268. Số lệnh vượt sàn 6.201 lệnh là 391. So với đối chứng PF 1,3910, net tăng 200,26 USD và số lệnh giảm 252.

## Đối chiếu kỳ riêng của preset PF 1,5221

| Kỳ chạy | Lệnh | PF | Net (USD) |
| --- | ---: | ---: | ---: |
| Nửa cuối 2025 | 2.305 | 0,8948 | −200,86 |
| 01/09–07/12/2026, khởi chạy riêng | 2.941 | 1,4784 | +907,14 |
| 14–15/12/2026 | 126 | 0,9744 | −3,61 |

Một lượt thử bị dừng ở khâu khởi tạo vì chuỗi quy tắc giờ bị cắt khi nạp vào MT5. Trình sinh preset gộp các mask giờ có cùng setup và chiều để giữ chuỗi trong độ dài đã kiểm tra.

## Các cấu hình đạt PF 1,50

| Cấu hình | Lệnh | Lệnh/ngày | PF | Net (USD) |
| --- | ---: | ---: | ---: | ---: |
| Ưu tiên PF | 6.497 | 22,25 | 1,5358 | +2.005,07 |
| Ưu tiên net | 6.592 | 22,58 | 1,5221 | +2.078,00 |
| Ưu tiên tần suất | 6.677 | 22,87 | 1,5071 | +2.002,43 |

Ở cấu hình PF 1,5358, cả 10 setup đều có giao dịch. Lãi gộp là 5.747,16 USD và lỗ gộp là 3.742,09 USD. Win rate đạt 83,53%, drawdown equity 1,94% và đỉnh có 8 vị thế mở cùng lúc trong giới hạn 10. E03 còn âm 17,06 USD và E06 còn âm 26,89 USD. Một vị thế có thể thuộc nhiều setup, nên số lệnh theo setup có thể chồng nhau.

Trong 30 lượt có kết quả, cấu hình có PF cao nhất ở nhóm giữ đủ 6.844 lệnh đạt PF 1,4505 với 7.078 lệnh và net +1.916,54 USD. Trong nhóm đạt PF 1,50, cấu hình nhiều lệnh nhất có 6.677 lệnh, vượt sàn 6.201 và thấp hơn đối chứng 167 lệnh. Strategy Tester đã nạp lại preset PF 1,5358 sau các lượt kiểm tra.

### Các kỳ kiểm tra của cấu hình PF 1,5358

| Kỳ chạy | Lệnh | PF | Net (USD) |
| --- | ---: | ---: | ---: |
| Nửa cuối 2025, ngoài kỳ tinh chỉnh | 2.262 | 0,9085 | −165,00 |
| 01/09–07/12/2026, khởi chạy riêng trong kỳ tinh chỉnh | 2.906 | 1,4984 | +856,27 |
| 14–15/12/2026, ngoài kỳ tinh chỉnh | 120 | 0,7502 | −26,45 |

- [Preset chính](./SP500ema-PF-150-Whole.set) và [preset ưu tiên tần suất](./SP500ema-PF-150-Whole-Frequency.set).
- [Kết quả từng lượt](./PF_150_Whole_Runs.csv) và [kết quả từng setup, từng chiều](./PF_150_Whole_Lanes.csv).
