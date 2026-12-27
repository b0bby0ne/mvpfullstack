# SP500ema — Kế hoạch phát triển EA MT5

Mục tiêu là một EA MQL5 cho `US500` trên `M1`, có thể nhận diện các setup đã chốt, giải thích mỗi quyết định qua log và được kiểm chứng bằng Strategy Tester và tài khoản demo. `EMA200` xác định xu hướng. `EMA200` và `EMA23` là hai đường dùng để tìm entry. Phạm vi Sprint 1 gồm hai setup pullback cơ bản và các [ý tưởng entry bổ sung](./EA_Development_Brief.md#ý-tưởng-entry-bổ-sung). Đích của kế hoạch là bản phát hành demo có thể cấu hình và tái kiểm thử.

## Lộ trình

| Sprint | Mục tiêu | Vai trò phụ trách | Nghiệm thu và đầu ra |
| --- | --- | --- | --- |
| S1 — Đặc tả | Chốt bối cảnh, thứ tự sự kiện, xác nhận, hướng lệnh và điều kiện hủy cho từng setup. Chốt phạm vi bản đầu, vòng đời tín hiệu, lệnh, SL/TP, khối lượng, broker và giới hạn rủi ro. | EA Requirements | Brief và signal contract có version. Có ví dụ nến và kết quả mong đợi cho từng setup trong phạm vi bản đầu, trường hợp trùng và trường hợp không vào lệnh. |
| S2 — Nhận diện tín hiệu | Xây mô-đun đọc dữ liệu `M1`, tính hai EMA, nhận diện setup và ghi log ở chế độ quan sát. | MQL5 Developer | EA compile và chạy được trên Strategy Tester. Đối chiếu log với chart theo các ví dụ S1. Thiếu dữ liệu hoặc lỗi buffer không sinh tín hiệu. |
| S3 — Thực thi trong Tester | Nối tín hiệu đã xác nhận với kiểm tra rủi ro, gửi lệnh, quản lý vị thế bằng trailing stop và khôi phục trạng thái. | Signal Integration và MQL5 Developer | Test đúng SL/TP, khối lượng và trailing stop cho Buy/Sell. Kiểm tra lệnh trùng, spread cao, mất kết nối, broker từ chối và restart. Có log của cả nhánh chấp nhận và từ chối. |
| S4 — Backtest và demo | So sánh từng setup đã triển khai và cấu hình kết hợp, đối chiếu mục tiêu hiệu suất trên dữ liệu ngoài mẫu, theo dõi khớp lệnh trên demo và đóng gói bản phát hành. | EA QA & Release | Có báo cáo backtest tái lập được, kết quả demo so với log, đối chiếu cả ba chỉ tiêu hiệu suất, mã nguồn và bản build cùng version, preset `.set`, giới hạn đã biết và hướng dẫn khôi phục bản trước. |

S1 là hạng mục đầu tiên. S2 cần đặc tả tín hiệu đã chốt. S3 chỉ bắt đầu tích hợp lệnh khi quy tắc thực thi và rủi ro đã có trong brief. S4 cần bản tích hợp đã qua kiểm thử chức năng. Thời lượng và ngưỡng nghiệm thu demo được chốt sau khi kiểm tra dữ liệu broker và xác định số tín hiệu cần quan sát. Sprint Manager cập nhật thứ tự công việc và theo dõi bằng chứng nghiệm thu.

Các công việc nghiên cứu sau build `1.008` nằm trong [kế hoạch cải thiện và kiểm chứng PF 1.5](./PF_Improvement_Plan.md).

## Quy tắc đề xuất để chốt ở S1

Các quy tắc dưới đây là phương án cho pullback cơ bản. Các setup `E01`–`E07` cần đặc tả riêng trước khi áp dụng vào bộ tín hiệu. [Brief phát triển EA](./EA_Development_Brief.md) lưu trạng thái của từng quyết định.

1. **Dữ liệu và thời điểm đánh giá.** Tính EMA theo giá đóng cửa `M1`. Đánh giá một lần khi có nến `M1` mới, dùng nến vừa đóng và dữ liệu đã có tại thời điểm đó. Khi đọc buffer với `CopyBuffer`, vị trí `0` là nến đang chạy. [MQL5 Reference](https://www.mql5.com/en/docs/series/copybuffer)
2. **Hướng giao dịch.** Dùng nến đóng liền trước nến pullback để xác định hướng. `Close > EMA200` cho phép xét Buy, `Close < EMA200` cho phép xét Sell. Khi hai giá trị bằng nhau hoặc thiếu dữ liệu, bỏ qua. Phương án này cần được chốt cùng quyết định có thêm điều kiện độ dốc hay vùng trung tính quanh `EMA200` hay không.
3. **Pullback Buy.** Với từng EMA mục tiêu, nến liền trước đóng phía trên EMA đó. Biên độ `Low–High` của nến pullback giao với vùng EMA, rồi nến đóng phía trên cả EMA mục tiêu và `EMA200`.
4. **Pullback Sell.** Với từng EMA mục tiêu, nến liền trước đóng phía dưới EMA đó. Biên độ `Low–High` của nến pullback giao với vùng EMA, rồi nến đóng phía dưới cả EMA mục tiêu và `EMA200`.
5. **Vùng chạm và tín hiệu trùng.** Đề xuất dùng vùng đối xứng quanh EMA mục tiêu trên nến pullback, với dung sai tính theo tick size của symbol. Giá trị dung sai cần chốt. Nếu cả hai setup hợp lệ trên cùng nến và cùng hướng, đề xuất phát một tín hiệu và log cả hai setup. S1 cần chốt khi nào một nhịp pullback qua nhiều nến được tính là setup mới và cách ghi nhận nguồn khi hai setup cùng khớp.
6. **Thời điểm vào lệnh.** Đề xuất dùng lệnh market từ tick khả dụng kế tiếp sau xác nhận, trong thời hạn của tín hiệu và sau khi qua kiểm tra rủi ro. S1 cần chốt thời hạn, quy tắc bỏ qua hoặc thử lại khi điều kiện thực thi tạm thời không đạt, và trường hợp hủy khi xu hướng đổi.

| Quyết định cần chốt | Nội dung |
| --- | --- |
| Điều kiện entry theo setup | Chốt cách đo khoảng cách, mức đột ngột và dấu hiệu xác nhận nến. Xác định quyền giao dịch theo hướng mới ở `E02`, quyền Buy trong vùng giữa hai EMA ở `E07` và biến thể Sell cho các setup nến đỡ. |
| Tín hiệu trùng hoặc ngược hướng | Chốt cách xử lý khi một nhịp khớp nhiều setup, cách ghi nhận nguồn và điều kiện phát tín hiệu mới. |
| Thoát lệnh | Công thức và đơn vị cho SL/TP, thời điểm đặt bảo vệ và quy tắc thoát hoặc quản lý sau entry. |
| Trailing stop | Chốt ngưỡng kích hoạt, cách tính SL mới, bước dời tối thiểu, tần suất cập nhật, phạm vi vị thế và cách phối hợp với SL/TP ban đầu. |
| Đánh giá hiệu suất | Chốt biên chấp nhận quanh `10 lệnh/ngày giao dịch`, lịch tính ngày và cỡ mẫu tối thiểu cho báo cáo ngoài mẫu và demo. |
| Khối lượng và vị thế | Lot cố định hoặc tính theo mức rủi ro và khoảng cách SL, giới hạn vị thế, cách xử lý lệnh đang mở và tài khoản netting/hedging. |
| Môi trường thực thi | Tên symbol chính xác tại broker, lịch theo giờ server, mức spread và trượt giá cho phép, cách xử lý market đóng và lệnh bị từ chối. |
| Điều khiển EA | Chế độ quan sát, quyền mở lệnh và quản lý vị thế, giới hạn lỗ, cooldown, hành vi khi khôi phục và phạm vi magic number. |

## Thiết kế triển khai

- **Dữ liệu và tín hiệu** dùng cùng chuỗi `M1` cho OHLC và hai EMA. Mỗi bản ghi có thời gian nến, hướng, giá, EMA, ID của các setup hợp lệ và lý do chấp nhận hoặc bỏ qua. Với setup theo chuỗi sự kiện, ghi thêm mốc thời gian của bối cảnh và xác nhận. Cho phép chạy riêng từng setup trong Strategy Tester để đối chiếu kết quả.
- **Signal contract** ghi version, `signal_id`, nguồn, mã giao dịch, timeframe, hướng, setup hợp lệ, thời điểm tạo, hết hạn và quy tắc giá vào, SL, TP. Khóa chống lặp dựa trên định danh tín hiệu đã chốt, được khôi phục khi EA khởi động lại.
- **Rủi ro và thực thi** kiểm tra quyền giao dịch, spread, volume, margin và giới hạn broker trước khi gửi lệnh. Chuẩn hóa giá theo tick size, kiểm tra kết quả `CTrade` qua retcode và đối chiếu order/deal/position thực tế trước khi thử lại hoặc cập nhật trạng thái. Chỉ quản lý vị thế thuộc phạm vi đã chốt.
- **Trailing stop** lấy SL hiện tại của vị thế làm mốc, kiểm tra SL đề xuất theo tick size và giới hạn stops/freeze của broker trước khi gửi yêu cầu sửa. Giữ TP hiện tại khi chỉ dời SL. Ghi log SL cũ, SL đề xuất và kết quả. Khi EA khởi động lại, đối chiếu SL đang có trên broker trước khi tiếp tục trailing.

## Kiểm thử và quyết định phát hành

| Kiểm thử | Tiêu chí |
| --- | --- |
| Giá và tín hiệu | Xác minh Buy/Sell cho từng EMA, nến chạm cả hai EMA, pullback ngược hướng, chạm nhưng đóng xuyên EMA, thiếu lịch sử và tín hiệu hết hạn. Nếu chốt dùng nến đóng, biến động nội nến không được kích hoạt lệnh sớm. |
| Lệnh và khôi phục | Tín hiệu hợp lệ chỉ sinh một lệnh theo contract. Tick lặp, restart trước và sau khi gửi lệnh, mất kết nối và kết quả gửi chưa rõ phải được đối chiếu với trạng thái terminal trước khi thử lại. Lệnh hoặc vị thế ngoài phạm vi EA được giữ nguyên. |
| Trailing stop | Kiểm tra trước và sau ngưỡng kích hoạt, hướng dời SL cho Buy/Sell, bước dời tối thiểu, giá hồi, mức SL vi phạm giới hạn broker và yêu cầu sửa bị từ chối. Sau restart, mức SL đang có tiếp tục là mốc bảo vệ. Xác minh TP và vị thế ngoài phạm vi trailing được giữ nguyên. |
| Backtest | Giữ ba cấu hình pullback cơ bản làm mốc gồm `EMA23`, `EMA200` và cả hai. Chạy riêng từng setup mới đã triển khai và cấu hình kết hợp được chọn trên cùng dữ liệu và giả định chi phí. Dùng `Every tick based on real ticks` khi lịch sử broker có đủ, ghi lại khoảng dữ liệu, spread, commission, độ trễ hoặc giả định trượt giá và khoảng thiếu dữ liệu. Chốt cấu hình trước khi đánh giá giai đoạn ngoài mẫu theo thứ tự thời gian. [MT5 Strategy Tester](https://www.metatrader5.com/en/terminal/help/algotrading/testing) |
| Báo cáo | Đối chiếu cùng một cấu hình trên dữ liệu ngoài mẫu với ba mục tiêu `10 lệnh/ngày giao dịch` trung bình, win rate `≥ 70%` và PF `≥ 2.0`. Ghi số ngày, phân bố số lệnh theo ngày, số giao dịch đóng, chi phí, kỳ vọng trung bình mỗi lệnh và drawdown tối đa. Báo cáo theo setup, Buy/Sell và phiên. Đếm mỗi lệnh một lần trong tổng và ghi đủ các ID setup cùng khớp. [Cách đo trong brief](./EA_Development_Brief.md#mục-tiêu-hiệu-suất-hệ-thống) |
| Forward demo | Đối chiếu tín hiệu, giá khớp, SL/TP, các lần dời SL và lý do bỏ qua với log thực tế. Theo dõi lại cả ba chỉ tiêu hiệu suất theo cùng cách đo. Chốt trước số phiên, cỡ mẫu và ngưỡng rủi ro chấp nhận. Chỉ nghiệm thu sau khi qua kiểm tra chống lặp, bảo vệ vị thế và khôi phục khi gián đoạn. |

### Tình huống kiểm thử cho các setup bổ sung

| ID | Ca kiểm thử cần có sau khi chốt quy tắc |
| --- | --- |
| `E01` | Giá trong vùng rồi thoát qua `EMA23`, chỉ chạm `EMA23`, hoặc thoát qua phía `EMA200`. |
| `E02` | Giá cùng phía cả hai EMA rồi đảo chiều đủ xác nhận, hồi ngắn chưa xác nhận, hoặc đảo chiều khi bối cảnh ban đầu nằm giữa hai EMA. |
| `E03` | Từ xa về gần rồi bám sát `EMA200`, chỉ chạm thoáng qua, hoặc bám sát mà thiếu bối cảnh từng ở xa. |
| `E04` | Khoảng cách mở rộng nhanh với cả hai EMA, mở rộng chậm, hoặc chỉ xa một EMA. |
| `E05` | Từ xa cả hai EMA rồi xuyên `EMA23` và xuất hiện nến đỡ, xuyên mà thiếu nến đỡ, hoặc nến đỡ xuất hiện trước khi xuyên. |
| `E06` | Từ xa `EMA200` rồi hồi về có nến đỡ, chạm mà xuyên tiếp, hoặc có nến đỡ khi trước đó chưa ở xa. |
| `E07` | Giá ở xa `EMA200`, bị `EMA23` đè rồi phá lên và được xác nhận trong vùng giữa hai EMA. Kiểm tra thêm cú phá hụt quay lại dưới `EMA23`, cú phá vượt luôn `EMA200` trước khi có xác nhận trong vùng và trường hợp cùng nhịp khớp `E02`. |

Lưu mã nguồn trong `src/`, ma trận kiểm thử và bằng chứng trong `tests/`, bản build trong `build/` và gói demo đồng bộ version trong `releases/`. Việc triển khai demo cần xác định terminal, server và tài khoản đích trước khi chạy. Tài khoản thật là quyết định riêng sau khi có kết quả demo.
