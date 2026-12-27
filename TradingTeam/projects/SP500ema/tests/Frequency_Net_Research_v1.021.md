# SP500ema — Tần suất 10 lệnh/ngày và P&L ròng

**Đạt trung bình `10,0068` lệnh/ngày và lãi ròng `372,14 USD` trên lượt backtest liên tục ở `200 ms`.** Ứng viên khớp và đóng `2.922` vị thế trong `292` ngày hợp lệ. Có `134` ngày đạt ít nhất 10 lệnh. Cả hai kỳ hồi cứu có net dương, với tần suất khác nhau rõ giữa hai kỳ.

## Cách đánh giá

Ưu tiên P&L ròng dương. Tính tần suất bằng số vị thế đóng chia cho số ngày đủ dữ liệu tín hiệu, gồm ngày không khớp lệnh. Dùng `US500m M1`, `Exness-MT5Trial7`, tick của broker, độ trễ thực thi cố định `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100`, rủi ro `0,25%` equity và giới hạn lỗ trong ngày `1%`. Các lượt giữ một vị thế hoặc một lệnh chờ trên symbol. Ngày trong báo cáo theo giờ server. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

Hai kỳ hồi cứu là tháng 1–8/2026 (`208` ngày) và 01/09–07/12/2026 (`84` ngày). Dữ liệu sau `09/12/2026` vẫn dành cho kiểm chứng độc lập. Đối chứng lãi ròng là ứng viên `1.017`, với `169` lệnh, `0,5788` lệnh/ngày và `+1.130,55 USD` khi chạy liên tục. [Ứng viên 1.017 ở 200 ms](./PF_PB23_Target150_v1.017.md)

## Kết quả từng hướng

| Cấu hình | Tháng 1–8, lệnh/ngày · net | Kỳ 84 ngày, lệnh/ngày · net |
| --- | ---: | ---: |
| PB23 1.017 đối chứng | 0,31 · +655,05 USD | 1,25 · +446,35 USD |
| Nhiều setup chuẩn, spread `0,20 ATR` | 6,63 · −3.993,20 USD | 15,94 · −3.422,35 USD |
| Nhiều setup chuẩn, spread `0,30 ATR` | 12,68 · −6.068,39 USD | 17,19 · −4.661,05 USD |
| Cùng cấu hình `0,30 ATR`, bỏ khoảng nghỉ | 12,40 · −6.236,99 USD | 17,63 · −4.755,84 USD |
| Cùng cấu hình `0,30 ATR`, lọc M5 | 10,57 · −5.473,11 USD | 17,20 · −4.081,89 USD |
| Lệnh limit `0,35 ATR`, SL/TP `3/6 ATR` | 10,63 · −3.571,46 USD | 22,82 · −2.370,29 USD |
| SWEEP 5 nến, M15, SL/TP `3/6 ATR` | 4,75 · −955,23 USD | **11,65 · +158,59 USD** |

Các lượt limit dùng lệnh chờ hết hạn sau 2 phút. Strategy Tester cố định độ trễ gửi lệnh `200 ms`. Thời gian đến lúc khớp phụ thuộc tick chạm giá limit. Bảng tính vị thế thực sự khớp và đóng. [MQL5 về Buy Limit](https://www.mql5.com/en/docs/standardlibrary/tradeclasses/ctrade/ctradebuylimit)

Trong lượt SWEEP M15, chiều Sell cho P&L tốt hơn chiều Buy ở cả hai kỳ. Khoảng giờ có lãi thay đổi giữa hai kỳ nên không dùng giờ server để chọn trước giao dịch. Sau lượt thử riêng chiều Sell và SL rộng hơn, `SWEEP` lọc M15 với SL `8 ATR` và TP `5 ATR` lãi `74,44 USD` trên 534 lệnh kỳ đầu và `114,44 USD` trên 442 lệnh kỳ sau. P&L còn nhỏ so với số giao dịch. Vì vậy vòng thử tiếp tục kiểm tra độ nhạy với trần spread và số nến xác định cực trị trước khi chạy toàn kỳ.

Nhánh PB23 giữ cơ chế xác nhận của `1.017`, thử mở thêm E07 retest 5 nến với TP tại EMA200 và tỷ lệ lời/lỗ tối thiểu `1,5` sau spread. Ở trần spread `0,20 ATR`, bổ sung E07 tăng số lệnh từ `64` lên `91` trong tháng 1–8 và từ `105` lên `152` trong kỳ 84 ngày. P&L tương ứng là `+719,15` và `+427,71 USD`. Nới trần lên `0,25 ATR` nâng số lệnh kỳ sau lên `215` và P&L giảm còn `−7,91 USD`. Cần chọn ngưỡng theo P&L của cả hai kỳ.

## Phối hợp hai nhóm theo spread

Nhiều setup chuẩn với SL `12 ATR`, TP `5 ATR` và spread tối đa `0,35 ATR` đạt `8,22` lệnh/ngày và lãi `191,32 USD` ở kỳ đầu. Cùng cấu hình đạt `13,08` lệnh/ngày và lỗ `407,60 USD` ở kỳ 84 ngày. Ngược lại, `SWEEP` dùng M15, SL `3 ATR`, TP `6 ATR` và spread tối đa `0,30 ATR` có lãi ở kỳ 84 ngày. Bản `1.021` dùng spread quan sát ngay ở tick xử lý tín hiệu để kiểm tra liệu hai nhóm có bổ sung được cho nhau.

Khi spread đạt ngưỡng điểm giá, EA dùng các setup chuẩn kèm SL/TP của nhóm đó. Dưới ngưỡng, EA dùng SWEEP 5 nến, EMA23 và EMA200 M15 đã đóng, rồi áp dụng giới hạn spread và SL/TP riêng của SWEEP. Hai nhánh vẫn cùng một vị thế, trailing và giới hạn lỗ ngày. Cách chọn dùng báo giá đã có. Không lấy tháng hay kết quả giao dịch tương lai làm input.

Trong lượt chạy liên tục `292` ngày, phối hợp theo spread đạt P&L dương với cả hai khung xu hướng đã kiểm tra. M15 tạo biên lãi lớn hơn. M5 tạo thêm tín hiệu và tiến sát mốc tần suất.

| Cấu hình chạy liên tục | Số lệnh | Lệnh/ngày | Net | PF |
| --- | ---: | ---: | ---: | ---: |
| PB23 1.017 đối chứng | 169 | 0,58 | +1.130,55 USD | 1,7811 |
| PB23 1.017 + E07, trần spread `0,20 ATR` | 243 | 0,83 | +1.177,58 USD | 1,5008 |
| Sell SWEEP 5 nến, M15 và SL `8 ATR` | 976 | 3,34 | +190,65 USD | 1,0548 |
| Phối hợp theo spread, M15, ngưỡng `0,55` điểm | 2.650 | 9,08 | +690,37 USD | 1,0533 |
| Phối hợp theo spread, M5, ngưỡng `0,50` điểm | 2.871 | 9,83 | +123,16 USD | 1,0086 |
| Phối hợp M5, khoảng nghỉ 1 nến | 2.882 | 9,87 | +161,86 USD | 1,0113 |
| Phối hợp M5, khoảng nghỉ 0 nến | 2.880 | 9,86 | +176,60 USD | 1,0123 |
| **Phối hợp M5, nghỉ 1 nến, spread nhánh SWEEP `0,31 ATR`** | **2.922** | **10,0068** | **+372,14 USD** | **1,0255** |
| Phối hợp M5, nghỉ 1 nến, spread nhánh SWEEP `0,315 ATR` | 2.931 | 10,0377 | +237,16 USD | 1,0161 |

Rút ngắn khoảng nghỉ chưa đủ đạt `2.920` lệnh. Bản thử kế tiếp giữ khoảng nghỉ một nến và thay riêng TP của SWEEP, trần spread hoặc khoảng cách trailing. So sánh trên từng kỳ rồi xác nhận các ứng viên dẫn đầu bằng một lượt chạy liên tục.

## Cấu hình được chọn

Chọn `0,31 ATR` cho trần spread nhánh SWEEP vì có net cao hơn trong hai cấu hình đạt trung bình 10 lệnh/ngày. Khi spread đạt `0,50` điểm giá, chọn nhóm setup chuẩn, trần spread `0,35 ATR`, SL `12 ATR` và TP `5 ATR`. Dưới `0,50` điểm, chọn `SWEEP` 5 nến thuận EMA M5, SL `3 ATR`, TP `6 ATR`. Hai nhánh dùng trailing `1,5 / 1,0 ATR` với bước `0,25 ATR` và khoảng nghỉ một nến. Vốn và mức rủi ro vẫn như đối chứng.

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net | PF | Drawdown equity |
| --- | ---: | ---: | ---: | ---: | ---: |
| Tháng 1–8/2026 | 1.692 | 8,13 | +78,15 USD | 1,0143 | 5,75% |
| 01/09–07/12/2026 | 1.230 | 14,64 | +292,47 USD | 1,0322 | 4,51% |
| Chạy liên tục 01/01–07/12/2026 | **2.922** | **10,0068** | **+372,14 USD** | **1,0255** | **8,19%** |

Win rate toàn kỳ là `79,91%`. Net trung bình chỉ khoảng `0,13 USD` mỗi lệnh. Bỏ lệnh thắng lớn nhất để kiểm tra độ nhạy, net liên tục còn `+241,17 USD`. So với ứng viên PB23 `1.017`, tần suất cao hơn và lãi ròng toàn kỳ thấp hơn (`372,14` so với `1.130,55 USD`). Các kỳ trong bảng đã dùng cho nghiên cứu. Tần suất và P&L chưa được xác nhận trên tick độc lập.

## Xác minh và tái lập

- Đối chiếu `175` backtest và `233.711` vị thế đóng qua các lượt với Journal. Lãi ròng, số lệnh, win rate và PF khớp với kết quả Tester. Trường `Delays` được kiểm tra là `200 ms` trước mỗi lượt. [CSV các lượt thử](./Frequency_Net_Runs_v1.021.csv)
- Build `1.021` và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. Kết quả MQL5 là `150/150` ca. SHA-256 của EX5 là `686A758E8E1A564B59FD1211327F3BB779BE03EAFE175A21534EF5E74158734E`.
- Preset ghi đúng `56` input của lượt `0,31 ATR` và có SHA-256 `16F9329DD3EF36170C5CECAE0DADE4BCBA2D8344190D6318683E8D650A42E036`. Nạp preset trên `US500m M1` với EA `1.021`, đặt `Delays` là `200 ms` trong Strategy Tester. Tester đã nạp cấu hình này. [Preset nghiên cứu](./SP500ema-Frequency-Research.set)
