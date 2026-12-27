# SP500ema — Brief phát triển EA

## Yêu cầu đã chốt

1. Dùng `US500` trên khung `M1` làm chuẩn để xác định xu hướng và tìm điểm vào.
2. Tính `EMA200` và `EMA23` trên cùng chuỗi giá `M1`.
3. Dùng `EMA200` xác định hướng giao dịch.
4. Tìm entry khi giá pullback về `EMA200` hoặc `EMA23` theo hướng đã xác định. Mỗi đường EMA là một vùng pullback có thể xét riêng.

## Ý tưởng entry bổ sung

Các setup dưới đây được đưa vào phạm vi đặc tả của Sprint 1. Điều kiện kích hoạt của từng setup đang ở trạng thái `OPEN`.

| ID | Setup | Bối cảnh → tín hiệu cần quan sát | Điều kiện cần chốt |
| --- | --- | --- | --- |
| `E01` | Thoát vùng giữa hai EMA qua `EMA23` | Giá nằm giữa `EMA23` và `EMA200` → xuất hiện nến thoát qua phía `EMA23` của vùng. | Dùng râu, thân hay giá đóng để xác nhận thoát. Chốt hướng lệnh và cách áp dụng xu hướng `EMA200`. |
| `E02` | Đảo chiều đột ngột | Giá ban đầu ở cùng một phía so với cả hai EMA → giá đột ngột quay đầu. | Định lượng nhịp đảo chiều, chốt có cần vượt `EMA23`, vượt `EMA200` hoặc xác nhận cấu trúc giá để cho phép entry theo hướng mới. |
| `E03` | Xa rồi bám sát `EMA200` | Giá từng ở xa `EMA200` → thu hẹp khoảng cách → có dấu hiệu bám sát `EMA200` để tìm entry thuận xu hướng. | Chốt ngưỡng xa và sát, số nến hoặc thời gian duy trì gần EMA, tín hiệu kích hoạt và điều kiện mất xu hướng. |
| `E04` | Mở rộng mạnh ra xa cả hai EMA | Giá đột ngột mở rộng khoảng cách với cả `EMA200` và `EMA23` → tìm entry theo nhịp mạnh khi cùng hướng với xu hướng `EMA200`. | Chốt khoảng cách so với từng EMA, tốc độ mở rộng, cửa sổ đo, thời điểm entry và khi nào tín hiệu hết hiệu lực. |
| `E05` | Pullback xuyên `EMA23` rồi được đỡ | Giá từng ở xa cả hai EMA → pullback đột ngột xuyên `EMA23` → xuất hiện nến cho thấy `EMA23` đỡ giá. | Chốt xuyên bằng râu hay giá đóng, hình thái nến đỡ và yêu cầu đóng lại trên `EMA23` hoặc retest sau khi lấy lại EMA. |
| `E06` | Từ xa hồi về nến đỡ tại `EMA200` | Giá từng ở xa `EMA200` → hồi về vùng `EMA200` → xuất hiện nến đỡ tại `EMA200` để xét entry. | Chốt ngưỡng xa, vùng chạm, mẫu nến đỡ, thời hạn kể từ khi rời xa và điều kiện cho thấy hỗ trợ bị phá. |
| `E07` | Đảo chiều phá `EMA23` từ ngoài biên vào giữa hai EMA | Giá ở xa `EMA200`, nằm ngoài vùng giữa hai EMA và bị `EMA23` đè → giá đột ngột đảo chiều, phá lên qua `EMA23` vào vùng giữa `EMA23` và `EMA200`. | Chốt ngưỡng xa, dấu hiệu `EMA23` đè giá, tiêu chí cú phá đột ngột, xác nhận bằng giá đóng trong vùng hay retest, và quyền vào lệnh khi hướng breakout ngược xu hướng `EMA200`. |

`EMA23L` trong mô tả `E05` được hiểu tạm là `EMA23`. Với `E05` và `E06`, mô tả hiện tại ghi nhận hỗ trợ giá cho Buy. Biến thể kháng cự đối xứng cho Sell còn mở. `E03` cần kiểm tra hành vi bám sát theo chuỗi nến, còn `E06` cần kiểm tra nến đỡ tại `EMA200` sau nhịp hồi.

Với cụm “bị `EMA23` đè” trong `E07`, mô tả hiện tại xét bối cảnh `giá < EMA23 < EMA200`. Sau cú phá lên, giá đi vào vùng `EMA23 < giá < EMA200`. S1 cần chốt thời điểm được phép xét Buy trong vùng này.

## Quản lý lệnh bằng trailing stop

Dùng trailing stop để dời Stop Loss của vị thế đang mở khi giá đi theo hướng có lợi và đạt điều kiện kích hoạt. Với Buy, chỉ dời Stop Loss lên. Với Sell, chỉ dời Stop Loss xuống. Khi giá hồi hoặc yêu cầu sửa lệnh bị từ chối, vị thế tiếp tục dùng mức Stop Loss đang có trên broker.

Sprint 1 cần chốt cách phối hợp trailing với Stop Loss ban đầu, Take Profit và hòa vốn nếu có. Cần xác định các chế độ EA được phép dời Stop Loss và liệu cùng một cấu hình áp dụng cho mọi setup hay từng setup có cấu hình riêng.

## Mục tiêu hiệu suất hệ thống

| Chỉ tiêu | Mục tiêu | Cách đo |
| --- | --- | --- |
| Tần suất giao dịch | Trung bình `10 lệnh/ngày giao dịch` | Số giao dịch đã mở chia cho số ngày có dữ liệu hợp lệ trong lịch giao dịch đã chốt, kể cả ngày có `0` lệnh. Gộp các lượt khớp của cùng một giao dịch khi đếm. |
| Win rate | `≥ 70%` | Số giao dịch đã đóng có P&L dương sau chi phí chia cho tổng số giao dịch đã đóng, gồm cả giao dịch hòa vốn. |
| Profit factor (PF) | `≥ 2.0` | Tổng P&L dương chia cho trị tuyệt đối của tổng P&L âm, tính từ P&L ròng của từng giao dịch đã đóng. Nếu tổng lỗ bằng `0`, ghi rõ PF chưa xác định theo công thức này. |

Đối chiếu cả ba chỉ tiêu trên cùng cấu hình hệ thống ở giai đoạn ngoài mẫu và theo dõi lại trên demo. Sprint 1 chốt biên chấp nhận quanh `10 lệnh/ngày`, lịch tính ngày giao dịch và cỡ mẫu tối thiểu. EA chỉ vào lệnh khi setup hợp lệ và đáp ứng các điều kiện thực thi và giới hạn rủi ro.

## Các mục cần chốt

| Hạng mục | Trạng thái | Ảnh hưởng đến triển khai |
| --- | --- | --- |
| Phân loại xu hướng | `OPEN` | Chọn quy tắc đọc `EMA200` bằng vị trí giá, độ dốc, hoặc kết hợp. Xác định chiều Buy/Sell được phép và điều kiện trung tính. |
| Tính EMA và xác nhận tín hiệu | `OPEN` | Chọn giá áp dụng cho EMA và thời điểm xác nhận theo tick hoặc nến `M1` đã đóng. |
| Định nghĩa pullback hợp lệ | `OPEN` | Xác định cách nhận diện chạm hoặc đến gần EMA, dung sai, tín hiệu xác nhận và điều kiện hủy setup. |
| Điều kiện riêng cho `E01`–`E07` | `OPEN` | Chốt cách đo xa, sát và đột ngột, thứ tự sự kiện, dấu hiệu xác nhận, thời hạn và điều kiện vô hiệu của từng setup. |
| Nhiều setup cùng thỏa điều kiện | `OPEN` | Chốt xử lý khi một nến hoặc một nhịp giá khớp nhiều setup, kể cả khi cùng hoặc ngược hướng. Xác định thời hạn tín hiệu, khóa chống lặp và cooldown. |
| Các trường của tín hiệu | `OPEN` | Hoàn thiện signal contract sau khi chốt quy tắc xác nhận, thời hạn và cách xác định giá vào, SL và TP. |
| Vào lệnh và quản lý vị thế | `OPEN` | Chọn loại lệnh, khối lượng, SL, TP, quy tắc thoát, giới hạn số vị thế và cách xử lý vị thế đang mở. |
| Cấu hình trailing stop | `OPEN` | Chốt ngưỡng kích hoạt, cách tính khoảng dời theo khoảng cách cố định hoặc quy tắc động, bước dời tối thiểu và tần suất đánh giá theo tick hoặc nến. |
| Điều khiển và nhận diện lệnh EA | `OPEN` | Chốt chế độ chạy, quyền vào lệnh theo từng trạng thái, hành vi khi khởi động lại và phạm vi magic number. |
| Broker và giới hạn rủi ro | `OPEN` | Xác định mã thực tế tại broker, loại tài khoản, phiên giao dịch, spread, trượt giá, giới hạn lỗ và cách xử lý lỗi thực thi. |

## Tiêu chí kiểm tra tín hiệu

- Cả hai EMA đều lấy dữ liệu từ `US500` trên `M1`.
- Các setup thuận xu hướng dùng quy tắc `EMA200` đã chốt, kể cả khi pullback xảy ra tại `EMA23`. Kiểm tra riêng quyền giao dịch ở `E02` và `E07` khi hướng tín hiệu ngược với hướng đang xác định từ `EMA200`.
- Kiểm tra riêng hai trường hợp pullback hợp lệ tại `EMA200` và tại `EMA23`.
- Với mỗi setup `E01`–`E07`, kiểm tra chuỗi giá đủ điều kiện, chuỗi thiếu xác nhận, thứ tự sự kiện bị đảo và setup hết hạn theo đặc tả đã chốt.
- Kiểm tra trường hợp một nhịp giá khớp nhiều setup, gồm `E05` trùng pullback cơ bản tại `EMA23`, `E06` trùng pullback cơ bản tại `EMA200` và `E07` trùng đảo chiều `E02`.
