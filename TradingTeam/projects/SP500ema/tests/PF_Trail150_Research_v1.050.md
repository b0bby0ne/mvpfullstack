# SP500ema — ATR trailing theo từng vị thế

Mục tiêu của vòng này là PF `1,50`, net dương và ít nhất `6.201` lệnh trên `US500m M1` trong `292` ngày từ 01/01 đến 07/12/2026. Tất cả lượt chạy dùng tick thật, độ trễ cố định `200 ms`, trần `10` vị thế độc lập và quản lý theo ticket. Preset v1.046 đang dùng có PF `1,2018` và net `+1.402,48 USD`. Đối chứng nghiên cứu v1.049 có `6.410` lệnh, PF `1,2412` và net `+1.748,01 USD`. [Vòng trước](./PF_Joint_Research_v1.049.md)

V1.050 ghi lại ATR của nến M1 đã đóng trước nến chứa thời điểm khớp cho từng ticket. Các lượt so sánh giữ ATR cố định, trộn ATR lúc khớp với ATR hiện tại, hoặc lấy ATR lúc khớp làm trần khi biến động tăng. Áp dụng lên SWEEP, PB23/E01 hoặc toàn bộ setup. Quy tắc dùng ATR cùng chu kỳ trailing và giữ điều kiện dời SL một chiều của từng ticket. [Đặc tả](../docs/Tester_Spec_v0.1.md)

| So sánh ban đầu trên kỳ chính | Lệnh đóng | PF | Net (USD) |
| --- | ---: | ---: | ---: |
| Đối chứng nghiên cứu v1.049 | 6.410 | 1,2412 | +1.748,01 |
| Trailing chuẩn `1,50 / 1,05 ATR` | 5.834 | 1,2428 | +1.762,67 |
| Trailing chuẩn `1,65 / 1,15 ATR` | 5.597 | 1,2535 | +1.846,65 |
| Chu kỳ ATR trailing `20` | 6.235 | 1,1940 | +1.375,35 |
| Giữ ATR lúc khớp cho mọi setup | 5.891 | 1,2119 | +1.500,67 |
| Trộn hai ATR theo tỷ lệ `50/50` cho mọi setup | 6.066 | 1,2361 | +1.663,10 |
| Dùng ATR lúc khớp làm trần cho mọi setup | 6.448 | 1,2039 | +1.445,54 |
| Giữ ATR lúc khớp cho SWEEP | 6.299 | 1,2015 | +1.469,72 |
| Dùng ATR lúc khớp làm trần cho SWEEP | 6.399 | 1,2255 | +1.620,60 |
| Giữ ATR lúc khớp cho PB23 và E01 | 6.016 | 1,2563 | +1.791,38 |
| Dùng ATR lúc khớp làm trần cho PB23 và E01 | 6.439 | 1,2253 | +1.618,28 |

Một phép kiểm tra phụ dùng các vị thế đã đóng trước thời điểm mở lệnh để tính hệ số giảm quy mô theo setup, giờ, spread/ATR hoặc số vị thế đồng thời. Phép tính giữ nguyên lệnh khớp cũ và chỉ nhân net mỗi vị thế, nên dùng để sàng lọc ý tưởng. Hệ số xếp hạng cao nhất trên đoạn đầu năm đạt PF ước tính `1,3136` ở đoạn đầu và `1,2002` ở đoạn cuối. Phép kiểm tra này chưa cho thấy khả năng đạt `1,50`. [Mã phân tích](../build/PFTrail150-AllocationProbe.mjs)

Khi giữ ATR lúc khớp riêng cho PB23, PF đạt `1,2518` với `6.154` lệnh, thiếu `47` lệnh so với sàn. Giữ ATR riêng cho E01 có `6.274` lệnh và PF `1,2282`. Bật thêm E01 Buy ở nhánh spread thấp trên lượt giữ ATR cho PB23/E01 đưa số lệnh lên `6.544`, cùng PF `1,2307`, E01 thuần `−51,37 USD` và E04 thuần âm.

TP chuẩn `6 ATR` đạt `6.412` lệnh, PF `1,2405` và net `+1.743,49 USD`. E01 và E04 thuần lãi lần lượt `22,37` và `4,69 USD` trên kỳ chính. Cả hai build cho cùng kết quả khi đặt các tham số tương đương. Kỳ 01–11/12 vẫn lỗ `53,33 USD`, và riêng lượt khởi tạo mới 10–11/12 lỗ `11,75 USD`. [CSV chẩn đoán](./PF_Trail150_Stress.csv)

| Lượt phối hợp cuối | Lệnh đóng | PF | Net kỳ chính (USD) | Net 01–11/12 (USD) |
| --- | ---: | ---: | ---: | ---: |
| Trộn `75%` ATR lúc khớp cho PB23 | 6.194 | 1,2539 | +1.787,91 | −31,74 |
| Trộn `60%` ATR lúc khớp cho PB23 | 6.199 | 1,2504 | +1.766,77 | — |
| Preset cân bằng với TP chuẩn `5,5 ATR` | 6.471 | 1,2083 | +1.458,35 | +1,50 |
| Preset cân bằng với TP chuẩn `6 ATR` | 6.477 | 1,2090 | +1.462,97 | −0,42 |

Phối hợp TP `5,5 ATR` có cả E01 và E04 thuần dương trong kỳ chính, tương ứng `+21,78` và `+0,49 USD`. Trong hai lượt 10–11/12, net là `−4,86 USD` khi khởi tạo mới và `+8,58 USD` khi giữ trạng thái. [Preset cân bằng v1.050](./SP500ema-PF-Trail150-Balanced.set) · [CSV theo setup](./PF_Trail150_Lanes.csv) · [CSV các lượt chạy](./PF_Trail150_Runs.csv)

## Kết quả nghiệm thu

PF cao nhất trong vòng là `1,2563` với `6.016` lệnh. Mức `1,2412` vẫn cao nhất trong các cấu hình đủ `6.201` lệnh, tương đương preset nghiên cứu v1.049 đã có. Trọng số ATR `60%` cho PB23 đạt `6.199` lệnh và E04 thuần còn âm. Dấu gạch trong bảng biểu thị cấu hình dừng sau kỳ chính vì chưa đủ sàn lệnh.

Phiên bản v1.046 được nạp lại trong Strategy Tester. Các ứng viên PF cao còn âm trên kỳ chẩn đoán, trong khi cấu hình TP `5,5 ATR` âm ở lượt khởi tạo mới. Mốc PF `1,50` chưa đạt và các cửa sổ thử tháng 12 đã dùng để chẩn đoán. [Preset v1.046 đang nạp](./SP500ema-PF-December.set)

Đối chiếu Journal của `46` lượt chạy với `185.676` lượt đóng vị thế. EA và bộ kiểm thử v1.050 đạt `0` lỗi, `0` cảnh báo, với `178/178` ca kiểm thử. Tắt tùy chọn ATR theo ticket tái lập đúng đối chứng. Preset cân bằng đủ `154` đầu vào và có SHA-256 `6954BF11AF21F39F67101BE3F0E16FA3B40C040B3AE7040946F13F1CD333C3AA`. EX5 v1.050 có SHA-256 `884B9F022EA52B309379E65E373AFCA1CB3ACEB6EA055EE67934980ED9874A1F`.
