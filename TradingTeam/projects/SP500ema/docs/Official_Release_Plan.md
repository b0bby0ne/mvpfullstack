# SP500ema · Kế hoạch phát hành đầu tiên

**Trạng thái hiện tại** — Đã lưu v1.080 làm đối chứng và khởi chạy [v1.081 Demo RC1](../releases/SP500ema-1.081-Demo-RC1/reports/acceptance.md) trên tài khoản demo. Đã đối chiếu 5 kỳ Tester và 6.512 vị thế. Đang thu thập bằng chứng forward, chưa nghiệm thu Official. Bản demo khóa giao dịch thật.

Ngưỡng tạm dừng mở mới trong RC1 được đặt ở mức giảm 3% equity toàn tài khoản tính từ đỉnh theo dõi của EA. Các mục dưới đây ghi lại kế hoạch gốc. [Biên bản RC1](../releases/SP500ema-1.081-Demo-RC1/reports/acceptance.md) phân biệt kết quả đã kiểm chứng và phần còn phải kiểm tra trên máy chủ.

## 1. Căn cứ quyết định

Preset [SP500ema-PF-All-Net.set](../tests/SP500ema-PF-All-Net.set), cấu hình `FinalE02Buy11Sell4`, US500m M1, EMA23/200, tick thật, độ trễ cố định 200 ms trong Tester, tối đa 10 vị thế độc lập. Ngày trong bảng tính theo giờ máy chủ, gồm cả ngày cuối.

| Kỳ | Mục đích | Lệnh đóng | PF | Net USD | Drawdown equity |
| --- | --- | ---: | ---: | ---: | ---: |
| 07–12/2024 | Tinh chỉnh | 439 | 1,2748 | +82,62 | 0,6469% |
| 2025 | Tinh chỉnh | 2.881 | 1,1222 | +304,42 | 2,1956% |
| 01/01–07/12/2026 | Tinh chỉnh | 3.063 | 1,7905 | +1.761,22 | 1,6825% |
| 01–06/2024 | Kiểm tra riêng | 7 | 0,3784 | −9,33 | 0,1711% |
| 08–15/12/2026 | Kiểm tra riêng | 122 | 0,6442 | −71,11 | 1,0248% |

Kỳ chính đạt 10,49 lệnh/ngày, tỷ lệ thắng 88,08% và đỉnh 6 vị thế. Kỳ kiểm tra gần nhất thắng 72,13% nhưng vẫn lỗ. Bốn setup âm là E01, E02, E04 và PB23. Tổng EA chỉ đếm mỗi vị thế một lần vì các setup có thể trùng tín hiệu. E05 kỳ chính chỉ có 4 lệnh và chưa có lỗ gộp để tính PF. Không thể kết luận cả 10 setup đều đạt PF 1,50.

Đối chiếu [báo cáo](../tests/PF_All_Net_Research.md), [tổng hợp các lượt](../tests/PF_All_Net_Runs.csv) và [số liệu từng setup](../tests/PF_All_Net_Lanes.csv). Cả năm kỳ đều là mô phỏng lịch sử. Không có kết quả demo từ v1.080 trong bảng này.

Hai điểm phải xử lý trước khi chạy demo

- [EA v1.080](../build/SP500ema-1.080.mq5) dòng 652 chỉ bật thực thi khi có cả `InpTradeInTester` và `MQL_TESTER`. Dòng 1046 và 1473 chặn vào lệnh và trailing bên ngoài Tester. [Module thực thi](../build/SP500emaExecution-1.076.mqh) còn kiểm tra riêng khi cấu hình, đặt, đóng và dời SL. Một số bộ lọc tín hiệu cũng phụ thuộc `simulateOrders`. Bật Algo Trading trên biểu đồ chưa thể tái tạo kết quả Tester. Xem [thuộc tính MQL5](https://www.mql5.com/en/docs/constants/environment_state/mql5_programm_info).
- [Mã chính trong src](../src/SP500ema.mq5) còn ở 1.065. Nếu đóng gói trực tiếp từ thư mục này sẽ lấy sai phiên bản.

## 2. Trình tự phát hành

### A. Lưu bản đối chứng — SP500ema-1.080-Tester.zip

- [ ] Lưu riêng EX5, preset, báo cáo năm kỳ, nhật ký biên dịch, kết quả 182 ca kiểm thử và thông số môi trường. Ghi phiên bản terminal, MetaEditor, broker, múi giờ máy chủ, nguồn tick, vốn mô phỏng, đòn bẩy, chi phí và thời gian từng kỳ. Không đưa thông tin đăng nhập vào gói.
- [ ] Chụp lại mã nguồn nội bộ đúng với thư mục biên dịch `build/mt5/MQL5/Experts/SP500ema`. Dùng `build/SP500ema-1.080.mq5` làm `SP500ema.mq5`, `build/SP500emaExecution-1.076.mqh` làm `SP500emaExecution.mqh` và năm header còn lại từ `src/`. Giữ nguyên bản đối chứng khi đồng bộ mã phát triển về `src/`.
- [ ] Biên dịch lại trong thư mục sạch, yêu cầu 0 lỗi, 0 cảnh báo và 182/182 ca tín hiệu. Chạy lại năm kỳ với cùng môi trường và độ trễ 200 ms. Đối chiếu lệnh, PF, net, drawdown và đỉnh vị thế. Nếu lệch, xác định nguyên nhân trước khi gắn nhãn. Mỗi bản biên dịch có checksum riêng.

SHA-256 đã đối chiếu cho hai tệp gốc

| Tệp | SHA-256 |
| --- | --- |
| `build/SP500ema-1.080.ex5` | `84D4AD1F2520F6BCB46E416DA3E749EB3DC76216DFB4E7AA3A91ACADD8A87B34` |
| `tests/SP500ema-PF-All-Net.set` | `541E86CC003701E3B0CDC6E62DB5E5045CF546EA8DFB0BD491857F6083A143B0` |

### B. Phát triển ứng viên demo — SP500ema-1.081-Demo-RC1

- [ ] Tách tính tín hiệu, bộ lọc giờ, quản trị rủi ro và thoát lệnh khỏi quyền gửi lệnh. Dùng chung các quy tắc ở Tester, quan sát và demo. Mặc định chỉ quan sát. Chỉ cho gửi lệnh khi chọn demo và xác nhận đúng loại tài khoản demo, server, symbol US500m, M1 và quyền giao dịch. Từ chối tài khoản thật trong bản demo.
- [ ] Kiểm tra tài khoản hedging, thông số hợp đồng, bước lot, tick size, stop/freeze level, spread và phương thức khớp. Xác nhận magic `5023200` không trùng EA đang chạy. Lọc theo symbol và magic, sửa hoặc đóng từng ticket. Kiểm thử hai EA trên cùng symbol. Xem [quy tắc PositionModify của MetaQuotes](https://www.mql5.com/en/docs/standardlibrary/tradeclasses/ctrade/ctradepositionmodify).
- [ ] Kiểm thử vị thế thứ 10 và lần yêu cầu thứ 11, lệnh chờ, khớp một phần, bị từ chối, tín hiệu lặp, mất kết nối, khởi động lại và đổi ngày máy chủ. Phục hồi trạng thái từng vị thế, SL, trailing, giới hạn ngày và lịch sử tính rủi ro. Không được bỏ sót hoặc quản lý nhầm lệnh của EA khác.
- [ ] Kiểm tra thực tế cách tính `InpRiskPercent=0.25` và `InpDailyLossPercent=1.0` cùng các hệ số preset. Đo tổng rủi ro của các vị thế đang mở và ảnh hưởng của EA chạy chung. Ghi rõ giới hạn vốn, drawdown và điều kiện ngừng mở lệnh trước khi thử demo. Các giá trị đầu vào trên không bảo đảm mức lỗ tối đa.
- [ ] Chạy lại năm kỳ với bản mới. So khớp từng tín hiệu và quyết định quản lý lệnh với v1.080 trước khi thay đổi chiến lược. Ghi riêng chênh lệch do môi trường hoặc dữ liệu. Chỉ chuyển sang demo khi đã giải thích được các chênh lệch.

### C. Kiểm chứng trước khi chốt bản demo chính thức

1. Điều tra E01, E02, E04 và PB23 theo chiều, giờ máy chủ, spread, giá khớp và lý do thoát trong 08–15/12. Khi sử dụng kỳ này để sửa luật, chuyển nó sang nhóm tinh chỉnh. Dành một kỳ mới chưa dùng để chọn tham số cho lần [kiểm tra ngoài mẫu](https://www.metatrader5.com/en/terminal/help/algotrading/testing) tiếp theo.
2. Khóa mã, preset và tiêu chí trước khi đo. Giữ 200 ms cho mọi lần so sánh trong Tester. Chạy demo trên tài khoản đã xác định và đo độ trễ, trượt giá, phí thực tế. Lưu nhật ký riêng của SP500ema. Nếu đổi logic hoặc preset, tạo ứng viên mới và bắt đầu lại kỳ đánh giá.
3. Đề xuất quan sát demo ít nhất **20 phiên và 200 vị thế đã đóng**, kéo dài đến khi đủ cả hai. Báo cáo số lệnh/ngày, tỷ lệ thắng, PF, net sau chi phí, drawdown, đỉnh vị thế và kết quả từng setup. Không cộng gộp demo với backtest để xét đạt.

| Tiêu chí đề xuất | Cách quyết định |
| --- | --- |
| An toàn vận hành | Không có lệnh trùng, can thiệp EA khác, vượt 10 vị thế, bỏ quản lý sau khởi động lại hoặc lỗi bảo vệ chưa xử lý. Có bằng chứng từng ca. |
| Hiệu quả toàn EA | Từng kỳ đánh giá mới gồm ngoài mẫu và demo phải có net dương, PF ≥ 1,50 và drawdown trong giới hạn đã chốt trước. |
| Từng setup | Theo dõi net dương và PF ≥ 1,50 riêng. Đề xuất tối thiểu 30 lệnh đóng mỗi setup để sàng lọc. Thiếu mẫu hoặc không có lỗ gộp thì ghi chưa đủ bằng chứng. Nếu đổi danh sách setup bật, kiểm thử lại cấu hình mới. |
| Mục tiêu dài hạn | Báo cáo thêm khoảng cách tới 10 lệnh/ngày, tỷ lệ thắng 70% và PF 2,00. Đã chấp nhận giảm số lệnh để cải thiện PF. |

Các cỡ mẫu đề xuất là mốc rà soát ban đầu. Không dùng chúng để khẳng định lợi nhuận tương lai. Nếu còn setup chưa đủ bằng chứng, tiếp tục theo dõi trên demo. Nếu hiệu quả không đạt, giữ bản ứng viên và mở vòng nghiên cứu mới.

### D. Đóng gói và khôi phục

Sau nghiệm thu, phát hành đúng EX5 và preset đã đo, giữ nguyên checksum. Tên gói đề xuất là `releases/SP500ema-1.081-Demo.zip`.

```text
SP500ema-1.081-Demo/
  MQL5/Experts/SP500ema/SP500ema.ex5
  presets/US500m-M1-Demo.set
  README-VI.md
  CHANGELOG.md
  ROLLBACK.md
  manifest.json
  SHA256SUMS.txt
  reports/
    tester.csv
    out-of-sample.csv
    forward-demo.csv
    setup-summary.csv
    acceptance.md
```

- [ ] Ghi phiên bản, mã định danh nguồn, môi trường, preset, loại tài khoản được phép và giới hạn đã biết vào manifest. Lưu mã nguồn và log gốc riêng để tái lập. Kiểm tra checksum, giải nén trên terminal thử nghiệm sạch và xác nhận mặc định chỉ quan sát.
- [ ] Diễn tập dừng riêng SP500ema. Khóa lệnh mới, xử lý lệnh chờ thuộc EA, kiểm tra SL từng ticket và tiếp tục quản lý vị thế đang mở. Chỉ tháo EA sau khi hết vị thế hoặc xác nhận bàn giao. Tránh tắt Algo Trading toàn terminal khi EA khác đang hoạt động.
- [ ] Bản đầu chưa có bản demo ổn định trước đó. Không dùng v1.080 Tester để tiếp quản lệnh demo. Nếu có sự cố, lưu nhật ký, xác nhận trạng thái với máy chủ và quay về quan sát sau khi xử lý vị thế.

**Tài khoản thật là một quyết định riêng.** Cần một bản có quyền giao dịch thật được kiểm thử lại, giới hạn rủi ro được phê duyệt và xác nhận triển khai riêng. Hoàn tất gói demo không tự bật giao dịch thật.
