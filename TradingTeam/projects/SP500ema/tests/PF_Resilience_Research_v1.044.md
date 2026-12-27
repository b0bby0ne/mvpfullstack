# SP500ema — Giảm ảnh hưởng của cụm lỗ sau forward

Đối chứng v1.043 trên `US500m M1` có `6.129` lệnh trong `292` ngày, net `+1.363,14 USD`, PF `1,1888` và drawdown equity `2,4044%`. Vòng này đối chiếu kỳ 01/01–07/12/2026, giữ tick thật, độ trễ `200 ms`, trần `10` vị thế độc lập, ngân sách SL tổng `0,25%` equity và giới hạn lỗ ngày `1%`. [Đối chứng](./PF_Side_Research_v1.043.md)

Forward đã dùng để chẩn đoán 10–11/12 cho thấy năm lệnh lỗ lớn nhất đều là SWEEP. Ngày 10/12, bản khởi tạo mới chạm giới hạn lỗ ngày và có `96` yêu cầu bị chặn ở bước này. E01 Sell thuần âm cả khi khởi tạo mới lẫn khi mang trạng thái từ đầu tháng. Kỳ 10–11/12 được dùng lại như một bài kiểm tra căng thẳng đã biết. Bước xác nhận ngoài mẫu cần tick tiếp theo chưa dùng để chọn tham số. [Chẩn đoán forward](./Forward_20261210_Research_v1.043.md)

## Hướng thử

- Thử đóng sớm E01 Sell ít đi thuận, theo tuổi vị thế `25–40` phút và mức ngược giá tối thiểu `0,20–0,40R`. Cả ba lượt làm PF toàn EA giảm so với đối chứng. Biến thể giới hạn hẹp nhất đạt `6.256` lệnh, net `+1.158,86 USD` và PF `1,1539`.
- Thử giảm ngân sách SWEEP theo chiều và giảm ngân sách lệnh mới khi lỗ đã thực hiện trong ngày đi qua ngưỡng mềm. Tại giới hạn lỗ ngày `1%`, cơ chế vẫn chặn mọi lệnh mới. Nhóm kiểm thử bổ sung xác minh cả hai ngưỡng và trường hợp tắt hệ số giảm.
- Đối chiếu số lệnh, net, PF, drawdown, setup bị âm và số lệnh thực tế dùng ngân sách giảm. Trước khi chốt, kiểm tra kỳ đầu và kỳ cuối năm, cùng bài kiểm tra 10–11/12 ở cả chế độ khởi tạo mới và mang trạng thái.

## Cấu hình v1.044 được chọn

`SweepSoft15` giảm ngân sách SWEEP còn `65%` khi net đã thực hiện trong ngày chạm lỗ `0,15%` số dư đầu ngày. Mức dừng entry tại lỗ ngày `1%` áp dụng cho mọi setup. Journal ghi `192` vị thế SWEEP được giảm ngân sách trên kỳ dài. Quy tắc thoát E01 sớm tắt trong preset. [Preset](./SP500ema-PF-Resilience.set)

| Chỉ số trên kỳ lịch sử | v1.043 | v1.044 |
| --- | ---: | ---: |
| Lệnh đóng | 6.129 | 6.171 |
| Lệnh/ngày | 20,9897 | 21,1336 |
| Net toàn EA (USD) | +1.363,14 | +1.345,41 |
| PF | 1,1888 | 1,1918 |
| Drawdown equity | 2,4044% | 2,3931% |

Cả `10` nhóm tính theo lệnh có setup dương toàn kỳ. Lệnh chỉ có E01 giảm lỗ từ `14,83` xuống `8,24 USD`. Khi bỏ lệnh thắng lớn nhất, net còn `+1.291,95 USD` với PF `1,1842`. [CSV theo setup](./PF_Resilience_Lanes.csv)

| Kỳ chạy riêng | Lệnh đóng | Lệnh/ngày | Net (USD) | PF |
| --- | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 3.374 | 16,2212 | +622,42 | 1,2287 |
| 01/09–07/12/2026 | 2.745 | 32,6786 | +684,92 | 1,1679 |

## Chạy lại kỳ chẩn đoán 10–11/12

| Trạng thái tại điểm cắt | v1.043 — lệnh, net, PF | v1.044 — lệnh, net, PF |
| --- | --- | --- |
| Khởi tạo mới | 82 · −65,77 USD · 0,6007 | 123 · +26,61 USD · 1,1495 |
| Giữ trạng thái từ 01/12 | 111 · +40,25 USD · 1,2104 | 121 · +33,83 USD · 1,1990 |

Ngày 10/12, lượt khởi tạo mới của v1.044 lỗ `8,79 USD` theo các lệnh mở trong ngày, so với lỗ `103,05 USD` của v1.043. Số quyết định bị chặn tại bước giới hạn lỗ ngày giảm từ `96` xuống `0`. Net của E01 Sell thuần vẫn âm, `−14,41 USD` khi khởi tạo mới và `−14,88 USD` khi giữ trạng thái. Các giá trị trong bảng chỉ tính vị thế mở trong kỳ chẩn đoán. [CSV chẩn đoán](./PF_Resilience_Stress.csv)

PF toàn kỳ còn dưới `1,50`. Journal trên máy thử ghi tick US500m đồng bộ đến `11/12/2026`. Kỳ 10–11/12 đã được dùng để xác định điểm yếu và kiểm tra lại biện pháp xử lý. Cần tick sau kỳ này để xác nhận ngoài mẫu cho v1.044.

## Kiểm chứng

Đã đối chiếu Journal của `31` lượt backtest, tổng `138.227` vị thế đóng qua các lượt. EA và bộ kiểm thử biên dịch với `0` lỗi và `0` cảnh báo. Bộ kiểm thử đạt `162/162`. Preset lưu đúng `137` đầu vào đã đối chiếu và được nạp vào Strategy Tester demo ở độ trễ `200 ms`. SHA-256 preset `2622BD66C6562C7BDAEEAEB04EF1CB039C1E15BE73A00A579115DB5D16B764EA`. SHA-256 EX5 `9F5FC0669491BA3E2EBEBF6D92469F9F175D7982EC57F171909509B4FADBDF0D`. [CSV các lượt chạy](./PF_Resilience_Runs.csv)
