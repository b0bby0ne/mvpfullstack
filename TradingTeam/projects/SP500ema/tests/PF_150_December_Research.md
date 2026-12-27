# SP500ema — Nâng Profit Factor từ đối chứng v1.059

Nghiên cứu trên `US500m M1` với tick thật và độ trễ cố định `200 ms`. Kỳ chính từ 01/01 đến hết 07/12/2026 có 292 ngày giao dịch. Mốc PF là `1,50`. Mốc tần suất kỳ chính là ít nhất 6.201 lệnh. Để chọn preset thay đối chứng, vòng này còn so sánh với 6.589 lệnh của v1.059. Trần 10 vị thế độc lập và quản lý theo ticket được giữ trong các lượt chạy.

## Đối chứng và sàng lọc

Preset v1.059 tái lập đúng 6.589 lệnh, PF `1,1989`, net `+1.394,84 USD` và drawdown equity `2,1695%`. Tổng lãi gộp là `8.407,55 USD`, tổng lỗ gộp là `7.012,71 USD`. Để đạt PF `1,50` với tổng lãi gộp này, tổng lỗ cần giảm thêm `1.407,68 USD`.

| Giả thuyết | Kỳ chạy | Kết quả |
| --- | --- | --- |
| Siết SL của PB23 Sell hoặc E01 Sell, giữ khoảng SL tham chiếu khi tính lot | 292 ngày | Các mức `2,5–6 ATR` đẩy số lệnh lên 7.099–8.571 nhưng PF giảm còn `1,0596–1,1479`. |
| TP của riêng PB23 Sell về `4 ATR` | 292 ngày | PF `1,2008`, 6.580 lệnh và net `+1.406,34 USD`. |
| Thoát ticket đang lỗ khi hai nến liên tiếp đóng qua phía sai của EMA23, với nến mới đi xa EMA23 hơn | 01/10–07/12/2026 | Sáu biến thể v1.060 đạt PF `1,0703–1,1942`, thấp hơn đối chứng cùng kỳ `1,2143`. |
| Yêu cầu SWEEP Sell đóng dưới EMA23 hoặc nhiều nhất `0,75 ATR` phía trên | 01/10–07/12/2026 | PF `1,1191` và `1,1547`, đều thấp hơn đối chứng `1,2143` cùng kỳ. |
| Thêm SWEEP khi spread tuyệt đối ở vùng nhánh chuẩn, spread/ATR đủ thấp và không có tín hiệu chuẩn | 01/01–31/08/2026 | Bốn ngưỡng `0,12–0,30 ATR` tăng số lệnh lên 3.529–3.757 và giảm PF từ `1,2250` xuống `1,0531–1,1907`. |
| Bỏ SWEEP Sell sau 20:00 giờ máy chủ | 01/10–07/12/2026 | PF tăng từ `1,2143` lên `1,2412`. Net tăng từ `+662,75` lên `+690,62 USD`. |
| Giảm lot theo PF các lệnh đã đóng, phân theo setup, chiều và khung giờ 4 tiếng | 01/10–07/12/2026 | Khi áp dụng riêng trên đối chứng, bốn cấu hình đạt PF `1,1575–1,2049`. Mỗi khung giờ chỉ dùng những ticket đã đóng trước đó và được mở trong cùng khung giờ. |
| Bổ sung cả hai chiều E02 ở nhánh spread thấp và lọc giờ SWEEP Sell | 292 ngày | Tăng lên 6.636 lệnh, PF `1,2371`, net `+1.546,16 USD`. E02 Sell lãi `68,48 USD` và E02 Buy lỗ `32,77 USD`. |

Lượt chạy riêng từ 01/07 đến hết 31/12/2025 dùng để kiểm tra khả năng chuyển sang giai đoạn khác. Cấu hình đối chứng đạt 2.339 lệnh trong 158 ngày, PF `0,9380` và net `−160,65 USD`. PB23 Sell thuần chiếm `−158,78 USD` trên 849 lệnh. Kết quả kỳ 2026 và 2025 được báo cáo riêng.

## Lọc giờ SWEEP Sell và bổ sung E02 Sell

V1.065 bổ sung quyền chỉ xét E02 Sell trong nhánh dự phòng spread thấp. E02 Buy ở nhánh chuẩn vẫn được đánh giá theo điều kiện cũ. Hai cấu hình dưới đây loại các lệnh SWEEP Sell mở trong các giờ 14, 20 và 23 theo máy chủ.

| Cấu hình | Lệnh 292 ngày | PF | Net 292 ngày | Net 07–12/2025 | Net 14/12/2026 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Đối chứng v1.059 | 6.589 | 1,1989 | +1.394,84 USD | −160,65 USD | +59,36 USD |
| E02 Sell và lọc giờ SWEEP | 6.606 | 1,2512 | +1.633,17 USD | −280,78 USD | −15,88 USD |
| E02 Sell, lọc giờ SWEEP và giảm lot PB23/E01 Sell theo kết quả trước đó trong khung giờ | 6.873 | 1,2584 | +1.685,75 USD | −232,08 USD | −15,88 USD |
| Giảm thêm lot cho Sell khớp nhiều setup | 6.855 | 1,2543 | +1.648,50 USD | −227,78 USD | −15,88 USD |
| Giữ giờ SWEEP của đối chứng, bổ sung E02 Sell và giảm lot PB23/E01 Sell theo khung giờ | 6.919 | 1,2126 | +1.493,19 USD | −143,39 USD | +15,22 USD |

Cấu hình `1,2584` có net `−1,17 USD` ở nhóm E04 Sell khi tính cả tín hiệu gộp. Giảm lot ưu tiên cho Sell khớp nhiều setup còn `70%` đưa nhóm này lên `+6,28 USD`. Biến thể `1,2543` giữ toàn bộ nhóm có giao dịch dương trên kỳ chính, đạt 23,48 lệnh/ngày và giữ đỉnh vị thế đồng thời ở `8/10`.

Cấu hình giữ các giờ SWEEP của đối chứng đạt 23,70 lệnh/ngày, win rate `82,01%`, drawdown equity `2,39%` và cả 10 setup dương trên kỳ chính. Kỳ 01/09–07/12 đạt PF `1,2047` và net `+824,81 USD`, so với `1,1797` và `+733,81 USD` của đối chứng. Kỳ 01–14/12 đạt `+175,93 USD` so với `+239,83 USD`. Net năm 2025 cải thiện `17,26 USD` và vẫn âm. Mục tiêu PF `1,50` còn mở.

Đã đối chiếu 140 lượt với Journal. Chọn cấu hình giữ giờ SWEEP của đối chứng để nạp vào MT5 Strategy Tester vì cấu hình tăng PF, giữ tần suất và nâng kết quả của kỳ 2025. Hai cấu hình PF cao hơn được lưu để tiếp tục nghiên cứu. Build v1.065 biên dịch với 0 lỗi, 0 cảnh báo và đạt 182/182 ca kiểm thử tín hiệu.

[Preset đang nạp](./SP500ema-PF-150-December.set) · [Preset PF cao nhất với mọi nhóm dương trên kỳ chính](./SP500ema-PF-150-Research.set) · [Preset PF cao nhất](./SP500ema-PF-150-Highest.set) · [Các lượt chạy](./PF_150_December_Runs.csv) · [Thống kê theo setup và chiều](./PF_150_December_Lanes.csv)
