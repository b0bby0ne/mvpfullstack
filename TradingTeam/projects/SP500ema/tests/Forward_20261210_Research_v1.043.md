# SP500ema — Điểm yếu trên forward 10–11/12/2026

Hai preset đã khóa chạy trên `1.812.507` tick US500m M1 cùng server Exness-MT5Trial7 và độ trễ cố định `200 ms`. Chạy từ 00:00 ngày 10/12 đến trước 00:00 ngày 12/12 giờ server. Đây là lần kiểm tra ngoài mẫu bằng Strategy Tester với hai ngày đủ dữ liệu. [Giao thức đã chốt](./Forward_20261210_Protocol.md)

| Phiên bản | Trạng thái tại điểm cắt | Lệnh mở trong kỳ | Lệnh/ngày | Net (USD) | PF | Win rate |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| v1.043 | Khởi tạo ngày 10/12 | 82 | 41,0 | −65,77 | 0,6007 | 82,93% |
| v1.041 | Khởi tạo ngày 10/12 | 84 | 42,0 | −73,18 | 0,5699 | 82,14% |
| v1.043 | Giữ trạng thái từ 01/12 | 111 | 55,5 | +40,25 | 1,2104 | 83,78% |
| v1.041 | Giữ trạng thái từ 01/12 | 113 | 56,5 | +33,54 | 1,1703 | 84,07% |

Mỗi lượt giữ trạng thái có thêm một vị thế mở trước 10/12 và đóng trong kỳ với net `+0,78 USD`. Con số này được ghi riêng. Drawdown equity của lượt khởi tạo tại điểm cắt là `1,1506%` cho v1.043 và `1,2010%` cho v1.041. Drawdown của lượt chạy từ đầu tháng đo cho cả kỳ khởi tạo và forward, nên bảng tập trung vào P&L của các vị thế mới trong đúng kỳ. [Sổ từng ticket](./Forward_20261210_Trades.csv) · [CSV tổng hợp](./Forward_20261210_Summary.csv)

## Điểm yếu đã thấy

**1. Cụm lỗ trong ngày làm kết quả nhạy với trạng thái khởi tạo.** Ngày 10/12, v1.043 khởi tạo mới có `22` lệnh và net `−103,05 USD`. Tại yêu cầu đầu tiên bị chặn lúc `13:59`, P&L đã đóng trong ngày đã dưới ngưỡng lỗ `1%` của vốn mô phỏng `10.000 USD`. Sau đó Journal ghi `96` lần bị chặn tại bước kiểm tra lỗ ngày, từ `13:59` đến `23:58`. Trong lượt giữ trạng thái, P&L đã đóng trước `13:59` là `−83,72 USD`. Sau mốc này EA mở `30` lệnh với net `+89,57 USD`, trong khi lượt khởi tạo mới đã dừng entry. Kết quả thể hiện ảnh hưởng kết hợp của equity, vị thế đang mở và lịch sử PF tại điểm cắt. [Log quyết định](./Forward_20261210_Decisions.csv)

**2. Stop của SWEEP tạo đuôi lỗ lớn.** Năm lệnh lỗ lớn nhất của v1.043 khởi tạo mới đều thuộc SWEEP, cộng `−100,62 USD`, bằng khoảng `61%` lỗ gộp. Cả chín lệnh SWEEP thua trong lượt này có MAE quan sát ít nhất `0,95R`, với `R` là khoảng cách từ giá khớp đến SL ban đầu. Hai SWEEP Buy thua ở `00:03` và `00:26` ngày 10/12 lần lượt mất `19,76` và `20,67 USD`. SWEEP Sell đổi từ `−22,98 USD` khi khởi tạo mới lên `+76,01 USD` khi giữ trạng thái. SWEEP Buy âm trong cả hai trạng thái với mẫu chỉ `2–3` lệnh. [Sổ từng ticket](./Forward_20261210_Trades.csv)

**3. E01 Sell âm trong cả hai trạng thái.** Lệnh chỉ có E01 Sell của v1.043 lỗ `17,14 USD` trên `20` lệnh khi khởi tạo mới và lỗ `17,39 USD` trên `23` lệnh khi giữ trạng thái. Ba khoản lỗ E01 lớn nhất trong lượt khởi tạo mới đều có MFE dưới `0,075R` và được giữ khoảng `50–239` phút. Cửa sổ rủi ro E01 Sell ghi đúng `20` kết quả trong lượt khởi tạo mới và chưa giảm ngân sách cho lệnh mới nào trong kỳ này. [CSV theo setup và chiều](./Forward_20261210_Summary.csv)

**4. Ngân sách và bước lot tiếp tục giới hạn tần suất thực thi.** Lượt v1.043 giữ trạng thái ghi `206` lần bỏ yêu cầu với mã `VOLUME_BELOW_RISK_LIMIT`. Theo mã thực thi, EA chỉ đặt lệnh khi tính được khối lượng phù hợp với ngân sách và bước lot. Chỉ số này cần theo dõi cùng số lệnh, vì thay đổi cách giữ lệnh và quy mô vị thế có thể thay đổi cả tập entry được khớp. [Log quyết định](./Forward_20261210_Decisions.csv)

V1.043 nhỉnh hơn v1.041 trong cả hai trạng thái kiểm tra. PF cao nhất của v1.043 là `1,2104`, vẫn dưới mục tiêu `1,50`. Hai ngày đủ để phát hiện độ nhạy với trạng thái và nhóm lệnh cần theo dõi thêm. Tại vòng sau, dùng kỳ này để chẩn đoán và khóa kỳ tick tiếp theo trước khi xác nhận preset đã điều chỉnh.

## Đối chiếu tái lập

Đã đối chiếu `8` lượt với Journal. Bốn lượt khởi tạo tại điểm cắt xác nhận preset gốc và lượt bật log cho cùng kết quả. Hai lượt bắt đầu từ 01/12 cung cấp trạng thái đầu kỳ, và hai lượt bật log lý do xác nhận kết quả nguyên vẹn khi kiểm tra điều kiện từ chối entry. Khớp đủ đầu vào với hai preset đã khóa và đối chiếu toàn bộ lệnh forward của cả hai cách khởi tạo. [Công cụ đối chiếu](../build/Audit-PFForward.ps1)
