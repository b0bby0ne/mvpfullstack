# SP500ema · Kế hoạch cải thiện sau Demo RC1

**Quyết định đề xuất** — Giữ nguyên v1.081 trên demo để thu thập kết quả. Phát triển v1.082 trong Strategy Tester riêng. Chỉ thay bản demo sau khi có kết quả so sánh và quyết định triển khai riêng. Không bật tài khoản thật.

## 1. Căn cứ chọn thứ tự

Khi lập kế hoạch, nhật ký demo ghi nhận `entries=1`, `history=1`, chưa có deal. Chưa tính được PF demo. Bảng dưới lấy từ Journal của Strategy Tester v1.081, 08–15/12/2026 theo ngày máy chủ, US500m M1, tick thật, 200 ms. Mỗi vị thế thuộc đúng một hàng chi tiết trong [bảng phân nhóm](../tests/RC1_20261208_15_Exclusive.csv). Lệnh có nhiều tín hiệu được giữ riêng.

| Nhóm thuần | Thắng / tổng | Lãi TB khi thắng | Lỗ TB khi thua | Net USD | PF | Net 2025 | Net kỳ chính 2026 |
|---|---:|---:|---:|---:|---:|---:|---:|
| E01 SELL | 27/48 | 0,40 | 1,74 | −25,94 | 0,2916 | −29,33 | +116,64 |
| E02 SELL | 8/11 | 0,60 | 11,24 | −28,95 | 0,1415 | −3,34 | +122,21 |
| PB23 SELL | 28/31 | 0,53 | 10,94 | −17,89 | 0,4547 | −18,87 | +246,59 |

Ba nhóm này gộp lại có PF 0,2944, lỗ 72,78 USD trên 90 lệnh. 32 lệnh còn lại lãi 1,67 USD, PF 1,0173. Đây là phép tách sổ đã khớp. Nếu thay bộ lọc, chuỗi lệnh và vốn có thể thay đổi. Cần chạy lại toàn EA. Kỳ chính 01/01–07/12/2026, ba nhóm đóng góp 485,44 USD nên không tắt hàng loạt.

- Toàn EA thắng 88/122 lệnh, lãi gộp 128,74 USD, lỗ gộp 199,85 USD. Với mức lãi gộp giữ nguyên, muốn đạt PF 1,50 thì lỗ gộp phải giảm xuống khoảng 85,83 USD. Đây là phép tính độ lớn của mục tiêu, không phải dự báo.
- E04 chỉ xuất hiện trong hai lệnh chung E01+E04, net −13,90 USD. Không quy hai lần khoản lỗ này cho E01 và E04. SWEEP dương 9,87 USD nhưng có ba lệnh SELL lỗ lớn nhất kỳ. Theo dõi riêng trước khi đổi trailing chung.
- Xem [số liệu theo chiều](../tests/PF_All_Net_Lanes.csv) và [năm kỳ đối chứng](../tests/Demo_RC1_Replay.csv). Từ khi dùng 08–15/12 để định hướng thay đổi, kỳ này chỉ còn là dữ liệu chẩn đoán cho RC2.

## 2. Các vòng thử nghiệm đề xuất

### Vòng 0 · Chốt đối chứng và đo nguyên nhân

- Lưu riêng mã, EX5 và preset RC1. Giữ điều kiện so sánh US500m M1, tick thật, 200 ms, vốn mô phỏng 10.000 USD, đòn bẩy 1:100, magic riêng khi chạy demo, tối đa 10 vị thế độc lập. Không tăng ngân sách rủi ro để nâng net.
- Bật ghi đường đi từng vị thế trong bản nghiên cứu. Ghi chiều, nhóm thuần hoặc kết hợp, spread/ATR, khoảng cách EMA23 và EMA200, độ dốc EMA200, giá khớp, khối lượng, SL ban đầu, lý do thoát và số vị thế đồng thời. So sánh mức đi thuận và ngược tối đa ở phút 1, 2, 3, 5 theo R, với 1R là khoảng cách từ giá khớp tới SL ban đầu. Không dùng biến động sau thời điểm ra quyết định làm điều kiện vào lệnh.
- Kiểm tra riêng sáu lệnh thua E02 SELL và PB23 SELL. Đo bao nhiêu lệnh chưa từng có lãi đáng kể, bao nhiêu đã có lãi rồi đảo chiều. So với các lệnh thắng có cùng diễn biến ban đầu để ước lượng phần lãi bị cắt.
- Ghi nhận mỗi ngày demo có dữ liệu và thời gian mất kết nối. Đối chiếu lệnh với History, kể cả đóng thủ công hoặc phí hạch toán riêng. Nếu không có lệnh qua một phiên đủ dữ liệu, so tín hiệu và điều kiện chặn với Tester cùng giờ máy chủ trước khi thay tham số.

### Vòng 1 · Thử độc lập từng nhóm

Mỗi dòng là một ứng viên so với RC1. Chỉ áp dụng cho đúng nhóm thuần và chiều SELL. Các mốc dưới đây là giả thuyết thử nghiệm. Xác nhận trước bằng dữ liệu vòng 0. Dùng nến M1 đã đóng.

| Mã | Thay đổi duy nhất | Điều cần kiểm chứng |
|---|---|---|
| A1 | E01 SELL chỉ vào khi nến thoát EMA23 đóng dưới đáy nến trước | Phá vỡ có xác nhận có giảm 21 lệnh thua mà vẫn giữ phần lớn lợi nhuận hay không |
| A2 | E01 SELL kiểm tra thoát trì trệ sau 2 phút thay vì 3, giữ nguyên điều kiện và giờ hiện có | Đo mức lỗ tránh được và số lệnh thắng bị đóng sớm |
| B1 | E02 SELL chờ một nến nữa đóng dưới EMA23, bỏ nếu tín hiệu bị vô hiệu, khớp sớm nhất ở tick kế tiếp | Đảo chiều giả có phải nguồn lỗ chính hay không |
| B2 | E02 SELL thoát khi nến đã đóng trở lại trên EMA23 trong 3 phút đầu và vị thế đang lỗ | So sánh lỗ trung bình, lệnh xấu nhất và chi phí đóng sớm |
| C1 | PB23 SELL mở rộng quy tắc thoát trì trệ 2 phút hiện có sang mọi giờ, giữ các ngưỡng R | Xem ba lệnh thua có nằm ngoài khung giờ được bảo vệ hay không |
| C2 | PB23 SELL thoát nếu hai nến liên tiếp sau khi vào đóng trên EMA23 và vị thế đang lỗ | Đo tác động lên 28 lệnh thắng và các khoản lỗ lớn |

Chỉ thử phương án hòa vốn hoặc trailing sớm theo setup nếu vòng 0 cho thấy các lệnh lỗ từng đi thuận đủ bù spread và phí. Tách thành vòng riêng. Chưa thêm danh sách cấm theo giờ hoặc thay đổi SWEEP, E04, BUY.

### Vòng 2 · Kiểm tra độ bền và ghép thay đổi

1. Mỗi ứng viên chạy riêng năm kỳ. So cả nhóm bị tác động và toàn EA về PF, net sau phí, số lệnh, lãi/lỗ trung bình, lệnh tệ nhất, drawdown equity và tỷ trọng lợi nhuận từ lệnh tốt nhất. Tổng hợp PF từ tổng lãi chia tổng lỗ tuyệt đối.
2. Chia theo quý liên tiếp để đo mức ổn định. Nửa đầu 2024 chỉ có 7 lệnh, ghi riêng. Mọi giai đoạn đã xem đều là dữ liệu chẩn đoán. Chọn tối đa một phương án mỗi nhóm. Ưu tiên phương án cải thiện được nhiều quý và không phụ thuộc một lệnh thắng.
3. Chạy lại một bản kết hợp và lần lượt bỏ từng thay đổi để đo đóng góp. Báo rõ số lệnh bị giảm. Không ép đạt 10 lệnh/ngày. Không cộng trực tiếp lợi nhuận ước tính của các cấu hình riêng.
4. Điều kiện đề xuất để sang kiểm tra mới gồm kỳ chính 2026 vẫn PF ≥ 1,50 và net dương, năm 2025 và nửa cuối 2024 giữ net dương, PF 2025 không thấp hơn 1,1222, drawdown từng kỳ tinh chỉnh không tăng so với RC1. Báo riêng setup âm và setup chưa đủ mẫu. Nếu không đạt, giữ RC1.

### Vòng 3 · Đánh giá mới và kiểm tra vận hành

- Chốt mã và preset ứng viên trước khi mở kỳ kiểm tra mới. Dùng dữ liệu chưa xem sau thời điểm khóa, ghi rõ giờ máy chủ bắt đầu và kết thúc. Kết quả đang thu của RC1 chỉ là đối chứng. Không cộng mẫu của RC1 cho RC2.
- Đề xuất đánh giá riêng ngoài mẫu và demo RC2, mỗi kỳ ít nhất 20 phiên và 200 vị thế đóng. Chốt mốc trước khi chạy. Với từng kỳ yêu cầu net sau phí dương, PF toàn EA ≥ 1,50, drawdown equity dưới 3%. Ghi riêng equity tài khoản dùng chung và kết quả SP500ema theo magic. 200 ms chỉ là cấu hình Tester. Demo đo độ trễ thực tế.
- Mỗi setup báo cả hai cách tính, gồm tất cả tín hiệu có setup đó và nhóm thuần. Đối với mục tiêu từng setup, theo dõi PF ≥ 1,50 và net dương. Dưới 30 vị thế hoặc chưa có lỗ gộp, ghi chưa đủ bằng chứng. Các ngưỡng cỡ mẫu chỉ dùng sàng lọc.
- Trong môi trường thử riêng, kiểm tra mất kết nối, khởi động lại khi có vị thế, khớp một phần, từ chối lệnh, chặn vị thế thứ 11, bảo vệ SL/TP, trailing từng ticket, tạm dừng và không can thiệp EA khác. Chưa triển khai thay RC1 nếu có lỗi bảo vệ hoặc thiếu kiểm chứng.
- Kết quả cần giao gồm bảng RC1 so với từng ứng viên, báo cáo theo quý và setup, cấu hình đã khóa, nhật ký kiểm tra và quyết định giữ RC1 hay đề nghị chạy RC2 trên demo. Đối chiếu thêm mục tiêu dài hạn 70% thắng, 10 lệnh/ngày, PF 2,00.

## Theo dõi RC1 trong thời gian nghiên cứu

Dùng [công cụ tổng hợp demo](../tests/Get-DemoForward.ps1) và [hướng dẫn vận hành](../releases/SP500ema-1.081-Demo-RC1/README-VI.md). Báo cáo theo mốc 50, 100 và 200 vị thế đóng. Các mốc giữa kỳ phục vụ kiểm tra vận hành. Nếu thay đổi quy tắc hoặc preset, bắt đầu một đợt đánh giá riêng. Không tự động chuyển sang tài khoản thật.
