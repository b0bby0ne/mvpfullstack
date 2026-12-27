# SP500ema — Kế hoạch cải thiện và kiểm chứng PF 1.5

**Mốc của vòng này là PF ròng ≥ 1,5 trên tick Bid/Ask độc lập.** Đo đồng thời số lệnh/ngày, win rate và drawdown để thấy cái giá của việc lọc tín hiệu. Mục tiêu hệ thống trong brief là trung bình 10 lệnh/ngày, win rate 70% và PF 2,0. Quyết định giao dịch demo dùng tiêu chí phát hành của dự án. [Brief SP500ema](./EA_Development_Brief.md)

Preset Buy pullback EMA23 đạt PF `1,7678` trên 89 lệnh phát triển, `0,6414` trên 164 lệnh ở kỳ đối chứng 84 ngày và `1,8510` trên 8 lệnh trong hai ngày mới. Độ trễ `200 ms` cho kết quả `0,6483` ở kỳ đối chứng. Bộ lọc độ dốc 30 phút và các biến thể E07 đã thử cũng chưa đạt mốc trên hai kỳ dài. Ưu tiên xác định thất bại đến từ tín hiệu, cách thoát hay chi phí trước khi thêm biến thể. [Báo cáo 89 lượt chạy](../tests/US500m_PF_Research_v1.008.md)

## Lộ trình và đầu ra

| Bước | Việc thực hiện | Đầu ra | Ước tính công kỹ thuật |
| --- | --- | --- | ---: |
| 1. Tái lập và kiểm tra nguồn | Chạy lại preset chuẩn, Buy PB23 gap `2–8 ATR` và E07 retest bằng cùng build `1.008`. Kiểm tra thời gian server, vùng thiếu tick, spread và chi phí. | Danh mục nguồn, báo cáo tái lập và tập tick được đánh dấu theo kỳ. | 1 ngày |
| 2. Phân tích từng lệnh | Bổ sung log nghiên cứu và đối chiếu theo `signal_id`/ID vị thế. So sánh tháng 1–8 với tháng 9–12, xác định nguồn suy giảm P&L và nhóm có số mẫu đáng kể. | Bảng P&L theo tháng, setup, phiên, hướng, spread/ATR, MAE/MFE và nguyên nhân thoát. | 1–2 ngày |
| 3. Thử từng thay đổi | Mỗi lượt giữ nguyên cấu hình đối chứng và thay một cơ chế. Kiểm tra theo thứ tự thời gian; chỉ ghép các thay đổi đã có bằng chứng riêng. | Nhật ký mọi biến thể, kết quả từng kỳ, tối đa một preset chính và một preset dự phòng để cân nhắc khóa. | 2–3 ngày |
| 4. Khóa và xác nhận ngoài mẫu | Cố định source/build, `.set`, phạm vi dữ liệu và phép thử chi phí trước khi đọc kết quả. Chạy preset chính trên tick độc lập và đối chiếu với đường cơ sở cùng kỳ. | Báo cáo quyết định kèm số lệnh, PF theo kỳ, độ nhạy chi phí và bằng chứng tái lập. | 1–2 ngày sau khi đủ dữ liệu |

Tổng ước tính `5–8 ngày làm việc` cho phần kỹ thuật. Thời gian xác nhận phụ thuộc số giao dịch thực tế và khả năng lấy được tick độc lập.

## Bước 1–2 — Xác định vì sao PF giảm

Giữ `US500m M1`, `EMA23/EMA200`, rủi ro nghiên cứu `0,25%` equity và cách tính chi phí nhất quán giữa ứng viên với đối chứng. Ghi lại symbol, nguồn tick, thời điểm bắt đầu và kết thúc, giờ server, điều kiện phiên, commission/swap/fee, chế độ khớp và tỷ lệ phút thiếu tick nếu xác định được. Kiểm tra Journal vì MT5 có thể sinh tick từ nến M1 khi thiếu lịch sử tick, kể cả lúc chọn chế độ tick thật. Gắn nhãn riêng cho dữ liệu sinh tick và cho nguồn báo giá khác server demo. [Cách MT5 xử lý tick](https://www.metatrader5.com/en/terminal/help/algotrading/tick_generation) · [Nguồn dữ liệu tick của Exness](https://get.exness.help/hc/en-us/articles/360021547851-Tick-history)

| Chẩn đoán | Dữ liệu và cách đo | Quyết định tiếp theo |
| --- | --- | --- |
| Tín hiệu đi sai ngay sau entry | Ghi setup, phía giao dịch, cấu trúc nến, độ sâu pullback, khoảng cách EMA, ATR, Bid/Ask và spread lúc xác nhận. Theo dõi hướng đi của giá sau `5` và `15` nến cho mọi tín hiệu hợp lệ, kể cả tín hiệu bị chặn do còn vị thế hoặc spread. Dùng báo giá có thể khớp để đo. | Nếu phần lớn tín hiệu yếu ngay cả ở đoạn spread thấp, ưu tiên cải thiện xác nhận entry trước khi đổi trailing. |
| Lệnh từng đi đúng hướng rồi mất lợi thế | Đo `MFE` là mức đi thuận tối đa và `MAE` là mức đi ngược tối đa từ giá khớp đến lúc đóng. Một `R` bằng khoảng cách từ giá khớp tới SL ban đầu của vị thế. Buy dùng Bid để đo khả năng thoát, Sell dùng Ask. Ghi lệnh thoát bằng SL ban đầu, trailing, TP hoặc theo tín hiệu. Đánh dấu lệnh từng đạt `+0,5R` và `+1R` trước khi quay về lỗ hoặc hòa vốn. | Dùng phân bố này để chọn cách thoát. Nếu lệnh lỗ thường chưa đi thuận được `0,5R`, ưu tiên kiểm tra thời hạn giữ lệnh thiếu follow-through. |
| Chi phí hoặc số lệnh thay đổi giữa hai kỳ | Ghi spread lúc vào và thoát, độ lệch giá dự kiến với giá khớp, thời gian giữa xác nhận và khớp, chi phí tiền và mã từ chối. Đối chiếu số tín hiệu, số lệnh khớp, P&L ròng và PF theo tháng, theo phiên server, theo Buy/Sell và theo nhóm spread/ATR. | Chỉ xem xét bộ lọc theo phiên khi nhóm đó có lý do về thanh khoản hoặc chi phí và xu hướng kết quả lặp lại qua nhiều khối thời gian. |

Phân rã PF bằng tổng lãi, tổng lỗ, lãi trung bình và lỗ trung bình. Đối chiếu tổng tiền, số lệnh thắng/thua/hòa và chi phí với Journal trước khi dùng bảng để ra quyết định. Dữ liệu sau xác nhận như MFE 15 nến chỉ phục vụ phân tích hoặc quản lý lệnh sau khi thời gian đó đã trôi qua.

## Bước 3 — Ma trận giả thuyết ưu tiên

Các mức dưới đây là giá trị đề xuất để thử. Xét kết quả chẩn đoán trước khi mở rộng ma trận. Giữ đối chứng và báo cáo cả các lượt thất bại để tránh chọn riêng những lượt may mắn.

| Ưu tiên | Giả thuyết và phép thử | Đối chứng |
| --- | --- | --- |
| 1. PB23 có follow-through | Khi `PB23` hợp lệ trên nến `B0`, đợi tối đa `3` nến M1 đóng. Buy xác nhận khi nến đóng vượt đỉnh `B0` và vẫn trên EMA23, Sell dùng điều kiện đối xứng. Giữ một setup đang chờ mỗi chiều. Hủy nếu giá đóng xuyên EMA23 ngược hướng trước xác nhận hoặc hết hạn. Ghi tỷ lệ setup được xác nhận, độ trễ entry và spread lúc vào. | So với vào ở tick khả dụng sau khi `B0` đóng. Giữ SL, TP và trailing của preset dùng làm đối chứng. |
| 2. Tách pullback nông và xuyên sâu | Kiểm tra trên `PB23` vừa chạm hoặc xuyên EMA23 không quá `0,25 ATR`, đo bằng râu nến ở `B0`. Buy dùng `Low`, Sell dùng `High`. Ghi tỷ lệ mất cơ hội tốt và mức giảm lệnh chạm SL sớm. | So với toàn bộ pullback hiện hành. Chạy riêng trước khi thử ghép với follow-through. |
| 3. Thoát khi giá thiếu tiến triển | So sánh hai biến thể `5` và `10` nến M1 hoàn chỉnh sau khi khớp. Nếu vị thế còn mở và chưa từng đi thuận `+0,5R` theo Bid/Ask, đóng tại tick khả dụng. Giữ SL, TP và trailing hiện hành trong thời gian chờ. | So với cùng entry và cùng trailing, để vị thế thoát theo quy tắc hiện có. |
| 4. E07 có đủ khoảng lời sau retest | Giữ biến thể E07 retest tối đa 5 nến. Dùng EMA200 của nến xác nhận làm TP và giữ công thức SL ban đầu. Tại tick dự kiến vào lệnh, chia lãi dự kiến tại TP cho trị tuyệt đối lỗ dự kiến tại SL, sau chi phí và theo đúng chiều Bid/Ask. Thử ngưỡng tỷ lệ `≥ 1,5` và ghi tỷ lệ bị chặn vì khoảng lời hẹp. | So với cùng tín hiệu, cùng TP EMA200 và cùng trailing, chỉ tắt điều kiện tỷ lệ lời/lỗ. |

Kết quả được chọn theo PF ròng và kỳ vọng ròng trên nhiều kỳ, kèm mức drawdown và tần suất. Nếu hiệu quả chỉ xuất hiện ở một tháng, một nhóm dưới vài chục lệnh hoặc biến mất khi thay nhẹ một tham số, ghi đó là giả thuyết cần thêm mẫu. Có thể tiếp tục nghiên cứu một setup thưa lệnh dù đã đạt PF mục tiêu, đồng thời ghi rõ khoảng cách tới mục tiêu 10 lệnh/ngày. Chỉ xem xét thêm setup vào cấu hình kết hợp sau khi đo trên cùng dòng tick với quy tắc một vị thế, cooldown và chống trùng của EA, vì kết quả từng setup riêng không cộng trực tiếp thành kết quả danh mục.

## Bước 4 — Xác nhận trên dữ liệu mới

1. Dùng dữ liệu đã xem đến hết `09/12/2026` để nghiên cứu hồi cứu. Trong phần này, thử theo thứ tự thời gian, chẳng hạn chọn quy tắc bằng tháng 1–3 rồi kiểm tra tháng 4–5, sau đó dùng tháng 1–5 để kiểm tra tháng 6–8. Kỳ tháng 9–12 đã xem dùng làm đối chiếu căng thẳng lịch sử. Ghi PF cho từng khối. Chỉ dùng dữ liệu trước thời điểm xét lệnh để tính chỉ báo và ngưỡng. [Kiểm định chuỗi thời gian theo điểm gốc cuộn](https://otexts.com/fpptr/tscv.html)
2. Dành một kỳ tick thật chưa dùng để xác nhận. Ưu tiên dữ liệu tiếp theo từ đúng server demo, hoặc lịch sử Bid/Ask chưa dùng có thông tin đầy đủ về symbol và nguồn. Nếu dùng kho công khai Exness, kiểm tra phần giao nhau với server demo về timestamp, spread và giá. Báo cáo mức sai khác và chạy kết quả nguồn này ở mục đối chứng riêng. Khóa tên build, checksum, preset, kỳ kiểm tra và cách tính phí trước khi xem P&L. [Kho tick công khai Exness](https://www.exness.com/tick-history/)
3. **Đề xuất cỡ mẫu** dự kiến khoảng `100 giao dịch đóng` trên kỳ xác nhận, xem thêm theo hai nửa thời gian và theo tháng. Đây là mốc lập kế hoạch cho độ tin cậy. Với `0,43` lệnh/ngày, để có 100 lệnh cần khoảng `233` ngày giao dịch. Với `1,95` lệnh/ngày, cần khoảng `52` ngày. Báo cáo số lệnh thực tế thay vì chốt thời gian dựa trên kỳ hai ngày.
4. Đối chiếu **PF ròng ≥ 1,5** trên preset đã khóa với đường cơ sở trên cùng kỳ. Báo cáo P&L, drawdown, win rate, số lệnh/ngày, tổng lãi/lỗ và PF theo hai nửa thời gian. Chạy lại với độ trễ `200 ms` và một mức độ trễ cao hơn chọn từ dữ liệu kết nối nếu có. Đo độ nhạy khi tăng chi phí trên kết quả có thể khớp, tránh tính spread hai lần. PF dưới `1,5`, phụ thuộc vài lệnh lớn hoặc suy giảm rõ khi có độ trễ đều cần ghi vào quyết định nghiệm thu. [Chế độ độ trễ của MT5 Strategy Tester](https://www.metatrader5.com/en/terminal/help/algotrading/testing)
5. Nếu cần sửa preset sau khi đọc kết quả, đưa kỳ đó vào hồ sơ phát triển và chờ kỳ độc lập tiếp theo để kiểm tra preset mới. Dữ liệu thiếu có thể cản bước xác nhận, còn việc đo MAE/MFE và thử từng giả thuyết vẫn có thể tiến hành trên lịch sử đã có.

**Công việc đầu tiên** là xuất sổ từng lệnh của preset chuẩn, PB23 và E07 theo cùng schema. Tái lập kỳ 84 ngày, phân rã vì sao PF của PB23 giảm từ `1,7678` xuống `0,6414`, rồi chạy phép thử PB23 có follow-through trước.

Đã thực hiện ba bước đầu qua 55 lượt chạy. Kết quả và điều kiện còn thiếu cho bước xác nhận độc lập được ghi trong [báo cáo thực hiện 1.011](../tests/PF_Improvement_Execution_v1.011.md).

### Forward cho preset có vị thế độc lập

Với preset có tính hệ số rủi ro từ các vị thế đã đóng, đối chiếu hai cách khởi tạo tại cùng điểm cắt và độ trễ cố định `200 ms`. Một lượt bắt đầu với số dư mới, một lượt chạy liên tục từ trước điểm cắt để mang theo equity, vị thế và lịch sử setup. Báo riêng lệnh mở trước điểm cắt và lệnh mới trong kỳ. Đối chiếu theo setup, chiều và ngày, kèm MAE/MFE, thời gian giữ, thời điểm chạm giới hạn lỗ ngày và số yêu cầu dưới mức lot phù hợp với ngân sách. Khóa cửa sổ chưa dùng tiếp theo trước khi dùng kết quả nghiên cứu này để xác nhận tham số mới. [Forward v1.043](../tests/Forward_20261210_Research_v1.043.md)
