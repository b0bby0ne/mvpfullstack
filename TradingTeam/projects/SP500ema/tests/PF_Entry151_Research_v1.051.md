# SP500ema — Quy mô lệnh Sell theo chất lượng tín hiệu

Mốc thử là PF `1,50` trên kỳ `292` ngày từ 01/01 đến 07/12/2026 với net dương và ít nhất `6.201` lệnh. Dùng `US500m M1`, tick thật, độ trễ cố định `200 ms` và tối đa `10` vị thế độc lập. Preset đang dùng v1.046 có PF `1,2018`, net `+1.402,48 USD` và tháng 12 `+0,85 USD`. Preset nghiên cứu PF cao nhất trước vòng này đạt `1,2412`, net `+1.748,01 USD`, `6.410` lệnh, tháng 12 `−52,05 USD`. [Kết quả v1.050](./PF_Trail150_Research_v1.050.md)

V1.051 giảm lot ưu tiên khi EMA23 giảm quá ít trong bốn nến, khi giá đóng quá gần EMA23, hoặc khi spread/ATR vượt ngưỡng thử. Quy tắc xét dữ liệu đã có tại thời điểm vào lệnh. Các bộ lọc và giới hạn SL cứng áp dụng như trong preset. Lệnh đủ ngân sách gốc có thể dùng lot tối thiểu. [Đặc tả](../docs/Tester_Spec_v0.1.md)

Trên kỳ 01–11/12, lọc cứng PB23 Sell theo khoảng đóng dưới EMA23 `0,15 ATR` làm số lệnh giảm từ `423` xuống `394`, với net `−51,63 USD`. Yêu cầu EMA M5 đồng hướng cho PB23/E01 Sell giảm số lệnh còn `378` và net xuống `−92,52 USD`. Các điều kiện giảm lot được kiểm tra riêng trên cùng dữ liệu. [CSV các lượt chạy](./PF_Entry151_Runs.csv)

| Biến thể sàng lọc 01–11/12 | Lệnh đóng | Net (USD) | PF |
| --- | ---: | ---: | ---: |
| Đối chứng PF cao | 423 | −52,05 | 0,9248 |
| Đối chứng cân bằng TP `5,5 ATR` | 463 | +1,50 | 1,0022 |
| Đối chứng cân bằng, giảm lot PB23/E01 Sell khi EMA23 giảm dưới `0,15 ATR` | 510 | +24,17 | 1,0356 |
| Đối chứng cân bằng, giảm lot E01 Sell khi xác nhận yếu | 500 | +18,98 | 1,0279 |
| Đối chứng cân bằng, giảm lot PB23/E01 Sell khi spread vượt `0,20 ATR` | 515 | +5,87 | 1,0085 |

Lượt cân bằng với ngưỡng độ dốc `0,15 ATR` chia net thành `+10,90 USD` cho lệnh mở 01–09/12 và `+13,27 USD` cho lệnh mở 10–11/12. Trong kỳ 01–11/12, PB23 Sell thuần giảm lỗ từ `18,65` còn `9,22 USD`, còn SWEEP Buy vẫn lỗ `36,77 USD`. [CSV theo ngày và setup](./PF_Entry151_December.csv)

## Đối chiếu kỳ 292 ngày

| Biến thể | Lệnh đóng | Net (USD) | PF | Net 01–11/12 (USD) |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng PF cao, cả hai build | 6.410 | +1.748,01 | 1,2412 | −52,05 |
| Đối chứng cân bằng | 6.471 | +1.458,35 | 1,2083 | +1,50 |
| Lọc cứng PB23 theo khoảng từ EMA23 `0,15 ATR` | 6.178 | +1.581,81 | 1,2170 | −51,63 |
| Đối chứng cân bằng, TP `5,75 ATR` | 6.478 | +1.471,64 | 1,2100 | +1,50 |
| Đối chứng cân bằng, giảm lot khi EMA23 giảm dưới `0,15 ATR` | 6.840 | +1.346,49 | 1,1916 | +24,17 |
| Phối hợp ba dấu hiệu giảm lot Sell | 7.201 | +1.513,32 | 1,2075 | −43,74 |
| Phối hợp giảm lot và thêm PB200 dự phòng | 6.508 | +1.568,44 | 1,2149 | −40,24 |
| Thu hẹp trần spread của SWEEP | 6.445 | +1.480,26 | 1,2154 | −69,55 |
| Dùng phần dư tần suất và lọc PB23 Sell tại `0,18 ATR` | 6.865 | +1.316,27 | 1,1806 | −57,77 |
| Thêm điều kiện M5 cho E01 Sell trên cấu hình dư tần suất | 6.771 | +1.319,77 | 1,1820 | −47,85 |

Mức PF cao nhất đủ `6.201` lệnh vẫn là `1,2412`. V1.051 tái lập được mức này khi tắt giảm lot theo chất lượng tín hiệu. Lượt thay đổi cao nhất trong số thiết lập mới dùng mức `40%` lot khi PB23 Sell đóng quá gần EMA23. Lượt này có `6.504` lệnh, PF `1,2224`, net `+1.628,66 USD` và tháng 12 `−44,13 USD`. [Preset tái lập PF cao nhất](./SP500ema-PF-Entry151-Highest.set)

## Kỳ kiểm tra 10–11/12

| Cấu hình | Khởi tạo mới | Mang trạng thái từ 01/12 |
| --- | ---: | ---: |
| Tái lập PF cao nhất v1.051 | −11,75 USD | −4,60 USD |
| Preset cân bằng TP `5,5 ATR` | −4,86 USD | +8,58 USD |
| Preset cân bằng TP `5,75 ATR` | −4,86 USD | +8,58 USD |

TP `5,75 ATR` đứng đầu các lượt tháng 12 dương theo PF kỳ chính, ở mức `1,2100`. E01 thuần lãi `22,41 USD`, E04 thuần lỗ `8,91 USD` và lượt khởi tạo mới vẫn lỗ. Preset v1.046 được nạp lại trong Strategy Tester. Mục tiêu PF `1,50` chưa đạt với sàn số lệnh và các điều kiện đã kiểm tra. Kỳ tháng 12 đã dùng để sàng lọc và chẩn đoán. [Preset cân bằng](./SP500ema-PF-Entry151-Balanced.set) · [CSV chẩn đoán](./PF_Entry151_Stress.csv) · [Preset đang nạp](./SP500ema-PF-December.set)

Ứng viên PF cao nhất chạy riêng từ 01/01 đến 31/08 có `3.478` lệnh, PF `1,2668` và net `+721,34 USD`. Lượt 01/09–07/12 có `2.820` lệnh, PF `1,2098` và net `+889,55 USD`. [CSV theo nhóm setup](./PF_Entry151_Lanes.csv)

Đối chiếu Journal của `51` lượt với `145.702` lượt đóng vị thế. EA và bộ kiểm thử v1.051 biên dịch với `0` lỗi và `0` cảnh báo. Bộ kiểm thử đạt `182/182`. Build v1.051 có SHA-256 `9E46558C104114D2FCB7326CA6F25D000D8AA5E8A255AD5AA9B1A17D03526792`.
