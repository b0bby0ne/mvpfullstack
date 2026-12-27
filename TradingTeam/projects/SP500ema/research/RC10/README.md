# SP500ema · RC10

[Kết quả](../../tests/RC10/Results.md) · [Báo cáo tương tác](../../tests/RC10/Report.html) · [Lựa chọn](../../tests/RC10/Selection.json) · [Kế hoạch kiểm chứng](../../tests/RC10/Forward.md)

## Phạm vi

Bản nghiên cứu dành riêng cho MT5 Strategy Tester. Dùng US500m M1, Every tick based on real ticks, độ trễ cố định 200 ms, số dư đầu kỳ 10.000 USD, đòn bẩy 1/100, tối đa 10 vị thế quản lý độc lập. Giữ trailing stop và cấu hình RC9 Stack với InpRC2Rules bằng 89824259, InpRC7Rules bằng 7, InpRC8Rules bằng 3 và InpRC9Rules bằng 7. Bản 1.090 và 1.091 đều từ chối khởi chạy ngoài Tester và từ chối bật giao dịch demo.

54 lượt chạy gồm sáu kỳ của Stack 1.089 có ghi nhật ký chi tiết, bảy cấu hình 1.090 và một cấu hình bổ sung 1.091. Trace là lượt chạy lại Stack. Đã đối chiếu ID, giờ mở, tổ hợp setup, chiều và net từng vị thế với sổ gốc. RC9 Pair là đối chứng lưu từ vòng trước, có kiểm lại net, PF và số lệnh. Không tính Pair vào 54 lượt.

## Quy tắc

Tên tệp EX5 phải trùng phiên bản trong preset. Chỉ đổi các tín hiệu thuần E04 SELL và E07 BUY. Giá và spread tại thời điểm quyết định được lấy trước độ trễ khớp lệnh, dùng EMA của nến vừa đóng và ATR trước nến tín hiệu.

| Cấu hình | InpRC10Rules | Thay đổi so với Stack |
| --- | --- | --- |
| Gate | 1 | Bỏ E04 SELL khi spread từ 0,24 ATR và EMA200 cao hơn EMA23 từ 5 ATR. |
| Buffer | 2 | SL E07 BUY bằng 1,75 ATR. |
| Deep | 4 | SL E07 BUY bằng 2,00 ATR. |
| Tight | 8 | SL E07 BUY bằng 1,25 ATR. |
| Blend | 3 | Gate và SL E07 BUY bằng 1,75 ATR. |
| Soft | 17 | Hai ngưỡng Gate đổi thành 0,25 và 6 ATR. |
| Wide | 5 | Gate và SL E07 BUY bằng 2,00 ATR. |
| Pause | 33 | 1.091 bổ sung thời gian chờ 30 phút trên Gate sau khi đóng hết E07 BUY lỗ ròng. |

SL E07 BUY gốc là 1,50 ATR. Khi thay đổi SL, tính khối lượng cho lệnh chính dựa trên khoảng cách lớn hơn giữa mức gốc và mức thử nghiệm. Các giới hạn về khoảng trống tới mục tiêu và tỷ lệ lời/lỗ của EA vẫn có hiệu lực. Vì vậy thay đổi SL có thể thay cả tập lệnh. Không suy ra rủi ro thực tế cố định từ một khoảng SL.

Pause chỉ chặn E07 BUY mới trong 1.800 giây sau khi đóng hết lệnh cùng loại. EA kiểm tra đúng mã giao dịch, magic, loại vị thế, khối lượng đóng và net sau chi phí ghi nhận. Các vị thế đã mở vẫn được quản lý riêng. Thử nghiệm này được bổ sung sau khi quan sát hai lần vào lại nhanh có lỗ, mỗi năm một lần. Kết quả mang tính thăm dò.

## Sàng lọc

Mốc nghiên cứu RC10 được chọn để đánh giá mức cải thiện so với RC9. Dùng PF cao nhất trong nhóm đạt đủ điều kiện. Nếu không có ứng viên đạt, báo cáo mở cấu hình mới có PF cao nhất để phân tích, tiếp tục giữ Stack làm chuẩn.

- Kỳ liên tục từ 01/01 đến hết 17/12/2026 cần PF từ 2,30, net vượt Stack, drawdown equity dưới 1% và giữ ít nhất 97% số lệnh. Tổng số USD mất do các khoản lỗ từ 10 USD phải giảm. Xét PF đo được từ 1,50 ở mỗi setup khi tính cả tín hiệu trùng. Báo riêng trường hợp PF chưa xác định.
- Kỳ yếu cố định 09/02–05/03/2026 cần net cao hơn Stack. Yêu cầu mức lỗ của cửa sổ trượt 20 ngày có lệnh yếu nhất không vượt 35,65 USD. Cửa sổ dùng tập ngày có ít nhất một cấu hình trong vòng mở lệnh. Tập ngày có thể khác RC9 nên phải kiểm tra riêng kỳ cố định.
- Bỏ lệnh mở tháng 9 khỏi cả hai sổ, net và PF phải cao hơn Stack. Yêu cầu net dương nửa cuối 2024 và năm 2025, PF 2025 từ 1,2995 và PF chạy riêng 08–15/12/2026 từ 1,50. Kỳ 16–17/12 dùng chẩn đoán.

Theo nhật ký, tick thực bắt đầu ngày 01/01/2026. MT5 sinh tick từ M1 cho hai năm trước. Nửa đầu 2024 chỉ có 4 lệnh. Các ngày kết thúc trong Periods.csv là cận trên loại trừ theo máy chủ. Các kỳ tháng 12 chạy lại từ đầu và trùng dữ liệu với lượt liên tục. Toàn bộ dữ liệu đến 17/12 đã được xem trong quá trình phát triển. Chưa có forward độc lập.

## Dữ liệu kèm theo

- Benchmark.csv và Screen.csv đối chiếu kết quả, tiêu chí và phép bỏ tháng 9. StressDetails.csv so các nhóm trong cửa sổ yếu nhất với Stack trên cùng ngày. FixedStress.csv dùng đúng giai đoạn 09/02–05/03 cho mọi cấu hình.
- Lanes.csv phân tách lệnh tín hiệu thuần (exclusive) và nhóm COMBINED. Các dòng contains ghi mọi lệnh mang tín hiệu đang xét, không cộng trực tiếp các dòng. ExactSignals.csv tách đúng tổ hợp và chiều. EntryChanges.csv ghép lệnh theo phút mở trong từng nhóm E07 BUY và E04 SELL, tách phần mất đi, phát sinh mới và thay đổi net ở các điểm vào chung.
- Slices.csv, MonthlyDelta.csv và Concentration.csv loại từng phần khỏi sổ, giữ nguyên lệnh còn lại. Resampling.csv lấy mẫu lại 10.000 lần theo khối 5 và 20 ngày có lệnh, ghép cùng chuỗi ngày ở Stack và cấu hình so sánh, có hoàn lại và nối vòng cuối kỳ. StopImpact.csv áp dụng phép so sánh này giữa Blend và Gate. Tính riêng tổng lãi và tổng lỗ trước khi tính PF. Phân vị 5 và 95 cho thấy độ nhạy theo mẫu. Các phép tính này không mô phỏng lại quy mô vị thế và không loại bỏ thiên lệch chọn cấu hình trên cùng lịch sử.

## Tái lập tại thư mục dự án

1. Mã nguồn 1.090 ở research/RC10/SP500ema.mq5, 1.091 ở research/RC10/SP500emaPause.mq5. Cả hai dùng research/RC10/SP500emaExecution.mqh. Các bộ lọc nằm ở src/SP500emaRC10.mqh và src/SP500emaRC10Pause.mqh.
2. Dùng Build-Research.ps1 trong build với Version, ExpertSource và ExecutionSource tương ứng. Bộ kiểm thử lúc biên dịch 1.090 có 385 ca. Sau phần bổ sung, bộ hiện hành có 399 ca.
3. Khi Strategy Tester trên terminal demo đích rảnh, dùng Run.ps1 trong research/RC10 với các cặp Matrix và Version lần lượt là RC10-Base 1.089, RC10-Rules 1.090, RC10-Extra 1.091. Bỏ qua lượt đã có log.
4. Dùng Node 24 chạy `node research/RC10/audit.mjs <journal>` với nhật ký Tester UTF-16LE, INI, log từng lượt và dữ liệu RC9. Chạy lần lượt windows.mjs, contribution.mjs, blocks.mjs, compare.mjs, robustness.mjs, stress.mjs, results.mjs, report.mjs và check.mjs trong research/RC10.
5. Chạy `./research/RC10/Package.ps1` để kiểm tra tham số, tạo cấu hình cho kỳ sau, nén và xác minh SHA-256 sau giải nén. PrepareForward.ps1 chỉ ghi tệp cục bộ.
