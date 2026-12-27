# SP500ema — Lọc E01 và phân bổ rủi ro theo kết quả từng setup

Đối chứng `1.040` đạt `5.976` lệnh, `20,4658` lệnh/ngày, net `+957,01 USD`, PF `1,1356` và drawdown equity `3,1183%`. Vòng này giữ sàn `5.976` lệnh, trần `10` vị thế độc lập, ngân sách SL tổng `0,25%` equity, tick thật `US500m M1` và độ trễ `200 ms`. Kiểm tra dùng cùng kỳ 01/01–07/12/2026 với `292` ngày hợp lệ. [Đối chứng v1.040](./PF_Ten_Research_v1.040.md)

## Chẩn đoán

Đã đối chiếu đủ dữ liệu của `5.976` ticket khi tái lập đối chứng có ghi diễn biến theo vị thế. Lệnh chỉ có E01 Buy lỗ `45,76 USD` trên `452` lệnh, còn lệnh chỉ có E01 Sell lãi `4,99 USD` trên `1.375` lệnh. E01 Buy lỗ nhiều ở 00:00–04:00 (`−36,50 USD`) và 20:00–24:00 (`−33,22 USD`). E01 Sell lỗ ở 00:00–04:00 (`−63,86 USD`) và 12:00–16:00 (`−54,09 USD`). Các số liệu theo giờ dùng giờ server tại thời điểm khớp vị thế.

M5 cho E01 ở cả hai chiều đưa PF lên `1,1579` và net lên `+1.102,44 USD`, với `5.902` lệnh, thiếu `74` lệnh so với sàn. M5 cho riêng E01 Buy đạt PF `1,1464`, net `+1.024,36 USD` và `5.962` lệnh. Các thử nghiệm tiếp theo phối hợp xác nhận M5 với thay đổi phần ngân sách cho từng vị thế.

## Điều chỉnh rủi ro theo vị thế đã đóng

Mỗi hướng Buy/Sell của một setup thuần có cửa sổ kết quả riêng. EA ghi nhận P&L ròng trên mỗi lot sau khi vị thế đã đóng đủ và đạt số mẫu cấu hình. Khi PF của cửa sổ thấp hơn ngưỡng, ngân sách cho tín hiệu mới của đúng setup và chiều đó giảm theo hệ số đã chọn. Tín hiệu khớp nhiều setup không dùng quy tắc thích ứng. Trần rủi ro chung và cơ chế quản lý từng ticket tiếp tục áp dụng.

| Thử nghiệm riêng | Lệnh đóng | Net toàn EA (USD) | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng tái lập v1.041 | 5.976 | +957,01 | 1,1356 | 3,1183% |
| E01 thuần với `70%` ngân sách Buy và `85%` Sell | 6.093 | +1.051,48 | 1,1510 | 2,6952% |
| E01 theo `20` vị thế đóng gần nhất, hệ số `0,75` | 6.065 | +1.045,24 | 1,1478 | 2,8102% |
| E01 theo `40` vị thế đóng gần nhất, hệ số `0,75` | 6.024 | +935,26 | 1,1325 | 3,0180% |
| SWEEP trailing `1,60 / 1,25 ATR` | 5.961 | +1.125,00 | 1,1565 | 2,6367% |

Giảm ngân sách cố định cho hai chiều E01 đưa net lệnh thuần E01 lên `+22,75 USD`. Trailing SWEEP `1,60 / 1,25 ATR` dương hơn đối chứng nhưng còn thiếu `15` lệnh. Hai cách được thử kết hợp trong danh mục có đủ các setup. [CSV các lượt](./PF_Next_Ten_Runs.csv)

## Preset được chọn

`SweepTrail160E01Recent20` đạt `6.066` lệnh, `20,7740` lệnh/ngày, net `+1.216,49 USD`, PF `1,1684`, win rate `88,0811%` và drawdown equity `2,5190%`. So với v1.040, PF tăng `0,0328`, net tăng `259,48 USD`, số lệnh tăng `90` và drawdown giảm `0,5993` điểm phần trăm. Journal ghi đỉnh `5` vị thế, Buy và Sell cùng mở, cùng `18.517` lần dời SL được xác nhận theo ticket.

Preset dùng trailing riêng cho SWEEP bắt đầu tại `1,60 ATR`, cách giá `1,25 ATR`. Với lệnh chỉ có E01, khi PF của `20` vị thế đã đóng gần nhất cùng chiều dưới `1,00`, ngân sách SL giảm còn `75%`. Journal ghi `1.650` kết quả đã đóng và `843` lệnh mới được giảm rủi ro. [Preset](./SP500ema-PF-Next-Ten.set)

| Kỳ chạy riêng | Lệnh đóng | Lệnh/ngày | Net (USD) | PF |
| --- | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.336 | 16,0385 | +564,89 | 1,2010 |
| 01/09–07/12/2026 | 2.679 | 31,8929 | +610,04 | 1,1445 |

Net toàn kỳ dương cho cả `10` nhóm tính theo vị thế có setup. Nhóm SWEEP tăng từ `+600,62` lên `+816,27 USD`. Nhóm có cờ E01 lãi `81,41 USD`, trong đó vị thế chỉ có E01 lỗ `27,51 USD`, so với `40,77 USD` ở v1.040. Khi bỏ lệnh thắng lớn nhất, net còn `+1.163,30 USD` và PF còn `1,1611`. PF toàn kỳ chưa đạt `1,50`. Cả hai kỳ chạy riêng thuộc dữ liệu hồi cứu và kết quả chờ kiểm chứng trên tick độc lập. [CSV setup và kỳ](./PF_Next_Ten_Lanes.csv)

## Kiểm chứng

Đã đối chiếu `30` lượt Strategy Tester và `174.576` vị thế đóng cộng qua các lượt. EA và bộ kiểm thử biên dịch với `0` lỗi và `0` cảnh báo. Bộ kiểm thử đạt `157/157`. Preset lưu `124` đầu vào đã đối chiếu và được nạp vào Strategy Tester demo. SHA-256 preset `CE5E91F363BAD235ECC30952B11BD4495FF7B97D481B080B4B30077AD67F872C`. SHA-256 EX5 `60B3D74E8B960A8C832607F7A5E896A1BCB16D0531355658A67E02C0B2445A4B`. [CSV kết quả](./PF_Next_Ten_Runs.csv)
