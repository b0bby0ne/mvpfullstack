# SP500ema

Các script kiểm thử Day, Replay và Holdout của RC6, RC13 và RC14 kiểm tra số tài khoản demo từ `build/tester-login.txt` trên máy chạy MT5. Tệp này chứa một số tài khoản duy nhất và được Git bỏ qua. Các script dừng nếu tệp thiếu, sai định dạng hoặc tài khoản không khớp.

Từ 21:00 ngày 24/12/2026, Official Demo 1.096 chạy cùng BVsetup Official 6.2 trong profile `BV62-SP500ema1096-Demo`. Xem [trạng thái và cách mở lại cả hai EA](../BVsetup/live/DEPLOYMENT_STATUS.md). Không chạy thêm bản riêng khi phiên chung đang hoạt động.

## Official Demo 1.096 · 24/12/2026

Đã triển khai RC14 Late trên US500m M1, Exness-MT5Trial7 Demo Hedge. Lúc 20:48:01 giờ Việt Nam, Experts xác nhận mode=DEMO, rules=8, protected=1, history=1 và entries=1. Tối đa 10 vị thế độc lập, magic 5023200. Không gắn thêm EA thứ hai. Bản 1.095 bên dưới là bản nghiên cứu. Bản 1.096 giữ nguyên tham số Late, bổ sung chế độ demo và chặn tài khoản tiền thật.

[Gói Official Demo](./releases/SP500ema-1.096-Official-Demo.zip) · [Vận hành, tạm dừng và khởi động lại](./releases/SP500ema-1.096-Official-Demo/README-VI.md) · [Nhật ký khởi động](./releases/SP500ema-1.096-Official-Demo/Startup.txt) · [Đối chiếu 29 lệnh](./releases/SP500ema-1.096-Official-Demo/Replay.txt)

## Nghiên cứu v1.095 · RC14

**Kỳ kiểm chứng lịch sử 19–23/12/2026** · RC13 và RC14 Late có cùng 29 lệnh, 22 lệnh thắng, net −58,12 USD và PF 0,2432. Cả bảy lệnh thua thuộc PB23 SELL, E02 SELL và SWEEP SELL. Chưa thay bản demo.

[Kết quả](./tests/RC14/Results.md) · [Bảng tương tác](./tests/RC14/Report.html) · [Lịch khớp lệnh](./tests/RC14/Replay.md) · [Kiểm chứng 18–23/12](./tests/RC14/Day/Review.md) · [Phương pháp](./research/RC14/README.md) · [Kỳ tiếp theo](./tests/RC14/Forward.md) · [Gói Strategy Tester](./releases/SP500ema-1.095-Tester-RC14.zip)

RC14 Late lọc E01 SELL khi giá đã đi xa EMA23 và EMA200 giảm chậm. Cùng phiên Tester US500m M1 200 ms đến hết 17/12/2026, Late đạt PF 2,8690 và net 1.740,76 USD với 1.863 lệnh. Net cao hơn RC13 chạy lại 15,55 USD nhưng thấp hơn 2,93 USD khi bỏ ba ngày đóng góp lớn nhất. Năm 2025 mô phỏng có PF 1,3586. Phiên 24/12 không khớp lệnh thứ Sáu trong kỳ 2026, trong khi RC13 lưu trước đó có 443 lệnh. Chỉ dùng RC14 trong Tester.

## Nghiên cứu v1.094 · RC13

[Kết quả](./tests/RC13/Results.md) · [So sánh các cấu hình](./tests/RC13/Report.html) · [Kiểm chứng riêng ngày 18/12](./tests/RC13/Day/Review.md) · [Phương pháp](./research/RC13/README.md) · [Kế hoạch kiểm chứng](./tests/RC13/Forward.md) · [Gói Strategy Tester](./releases/SP500ema-1.094-Tester-RC13.zip)

RC13 Blend bổ sung thoát sớm E04 BUY sau một phút và lọc E03, PB23 SELL, SWEEP SELL. Trên US500m M1 ở 200 ms từ 01/01 đến hết 17/12/2026, Blend đạt PF 2,6819, net 2.192,11 USD và DD equity 0,6625% với 2.410 lệnh. Giả định tăng chi phí 0,05 USD mỗi vị thế, PF còn 2,5748. Khi bỏ ba ngày đóng góp nhiều nhất, net kém RC12 Soft. Năm 2025 dùng tick mô phỏng, PF 1,3659 và E04 BUY thuần còn âm. Giữ cấu hình trong Strategy Tester đến khi có thêm dữ liệu kiểm chứng.

## Nghiên cứu v1.093 · RC12

[Kết quả](./tests/RC12/Results.md) · [So sánh theo setup và chi phí](./tests/RC12/Report.html) · [Phương pháp](./research/RC12/README.md) · [Kỳ kiểm chứng](./tests/RC12/Forward.md) · [Gói Strategy Tester](./releases/SP500ema-1.093-Tester-RC12.zip)

RC12 Soft lọc E04 BUY thuần và PB23+E04 SELL theo spread và độ dốc EMA200. Vị thế E04 BUY đi ngược mạnh sau ba phút có thể được đóng sớm. Từ 01/01 đến hết 17/12/2026 trên US500m M1 ở 200 ms, Soft đạt PF 2,5083, net 2.135,67 USD, DD equity 0,7350% sau 2.447 lệnh. Bỏ ba ngày tăng net nhiều nhất, Soft còn hơn RC11 Entry 8,63 USD. Nếu phát sinh thêm 0,01 USD trên mỗi vị thế đóng, PF tính lại trên sổ lệnh là 2,4884. Năm 2025 mô phỏng đạt PF 1,3451. Chưa có forward độc lập.

## Nghiên cứu v1.092 · RC11

[Kết quả](./tests/RC11/Results.md) · [So sánh theo setup](./tests/RC11/Report.html) · [Phương pháp](./research/RC11/README.md) · [Kỳ kiểm chứng](./tests/RC11/Forward.md) · [Gói Strategy Tester](./releases/SP500ema-1.092-Tester-RC11.zip)

RC11 Entry giữ dừng lỗ của Pause, lọc E01 BUY đã đi xa EMA23 và PB23+E04 BUY khi biến động cao mà EMA200 tăng chậm. Trên US500m M1 từ 01/01 đến hết 17/12/2026, 200 ms, Entry đạt PF 2,4298, net 2.082,40 USD và DD equity 0,7345% sau 2.460 lệnh. PF 2025 trên tick mô phỏng là 1,3277. Bỏ ba ngày đóng góp nhiều nhất trong từng năm, chênh lệch net so với Pause chuyển sang âm ở cả hai năm. Chưa đạt PF 2,50 và net trên 2.100 USD. Chưa có forward độc lập.

## Nghiên cứu v1.090 và v1.091 · RC10

[Kết quả](./tests/RC10/Results.md) · [Đối chiếu theo setup](./tests/RC10/Report.html) · [Phương pháp](./research/RC10/README.md) · [Kỳ kiểm chứng](./tests/RC10/Forward.md) · [Gói Strategy Tester](./releases/SP500ema-1.091-Tester-RC10.zip)

RC10 phát triển từ Stack, giữ Pair làm đối chứng bổ sung. Gate lọc E04 SELL có spread cao khi EMA23 cách xa EMA200. Pause thêm 30 phút chờ sau khi E07 BUY đóng hết với net âm. Giai đoạn 01/01–17/12/2026 đạt PF 2,3334 ở Gate và 2,3584 ở Pause, với độ trễ 200 ms. Quy tắc chờ dựa trên rất ít lần tái nhập. Các kết quả là backtest, chưa có forward độc lập.

## Nghiên cứu v1.089 · RC9

[Kết quả](./tests/RC9/Results.md) · [So sánh theo setup và tháng](./tests/RC9/Report.html) · [Quy tắc và tái lập](./research/RC9/README.md) · [Kế hoạch kiểm chứng](./tests/RC9/Forward.md) · [Gói Strategy Tester](./releases/SP500ema-1.089-Tester-RC9.zip)

RC9 phát triển từ Duo, dùng Broad làm đối chứng bổ sung. Stack lọc PB23 SELL, E07 BUY và SELL trùng E01 với E04. Từ 01/01 đến hết 17/12/2026, Stack đạt PF 2,2797, net +1.988,21 USD và drawdown 0,7363% ở độ trễ 200 ms. Khi bỏ tháng 9, Stack vẫn hơn Duo 89,55 USD. PF năm 2025 trên tick mô phỏng là 1,2995. Chưa có forward độc lập. Chỉ chạy trong Strategy Tester.

## Nghiên cứu v1.088 · RC8

[Kết quả](./tests/RC8/Results.md) · [So sánh theo setup và tháng](./tests/RC8/Report.html) · [Phương pháp](./research/RC8/README.md) · [Kế hoạch kiểm chứng](./tests/RC8/Forward.md) · [Gói Strategy Tester](./releases/SP500ema-1.088-Tester-RC8.zip)

RC8 kiểm tra hai bộ lọc SWEEP SELL và một quy tắc thoát sớm. Trên kỳ liên tục 01/01–17/12/2026, Broad đạt PF cao nhất 2,1375, còn Duo có net cao nhất +1.884,35 USD. Cả hai giữ hơn 98% số lệnh của RC7. Mức tăng net phụ thuộc vào tháng 9. Chưa có forward độc lập. Bản nghiên cứu chỉ chạy trong Strategy Tester.

## Nghiên cứu v1.087 · RC7

[Kết quả và giới hạn](./tests/RC7/Results.md) · [So sánh theo setup](./tests/RC7/Report.html) · [Quy tắc và cách tái lập](./research/RC7/README.md) · [Gói Strategy Tester](./releases/SP500ema-1.087-Tester-RC7.zip)

RC7 chọn [Trio](./tests/RC7/Selection.json) sau 48 lượt kiểm thử. Ba bộ lọc nhắm vào SWEEP BUY, E02 SELL và PB23 SELL. Kỳ liên tục 01/01–17/12/2026 đạt PF 1,9255, net +1.825,56 USD với 2.642 lệnh ở độ trễ 200 ms. Dữ liệu 16–17/12 đã dùng khi thiết kế bộ lọc. Bản này chỉ chạy trong Strategy Tester.

## Nghiên cứu v1.086 · RC6

[Kết quả và preset](./tests/RC6/Results.md) · [So sánh theo setup](./tests/RC6/Report.html) · [Tổ hợp tín hiệu](./tests/RC6/ExactSignals.csv) · [Quy tắc và cách tái lập](./research/RC6/README.md) · [Gói Strategy Tester](./releases/SP500ema-1.086-Tester-RC6.zip).

RC6 kiểm tra riêng BUY trùng PB23 và PB200, cùng BUY trùng PB23 và E04. Bản nghiên cứu chỉ chạy trong Strategy Tester, giữ độ trễ 200 ms và tối đa 10 vị thế độc lập. [Cấu hình đã chọn](./tests/RC6/Selection.json) được lưu trước khi đo kỳ bổ sung.

## Nghiên cứu v1.085 · RC5

[Kết quả và preset](./tests/RC5/Results.md) · [So sánh theo setup và khoảng 20 ngày](./tests/RC5/Report.html) · [Từng tổ hợp tín hiệu](./tests/RC5/ExactSignals.csv) · [Mã và cách tái lập](./research/RC5/README.md) · [Gói Strategy Tester](./releases/SP500ema-1.085-Tester-RC5.zip).

RC5 giữ giới hạn 10 vị thế độc lập, kiểm tra PB23 và trailing SWEEP SELL ở độ trễ 200 ms. Dữ liệu 2024–2025 dùng tick mô phỏng. Hai kỳ 2026 đều đã tham gia nghiên cứu. RC5 chỉ khởi tạo trong Strategy Tester.

## Nghiên cứu v1.084 · RC4

[Kết quả RC4](./tests/RC4/Results.md) · [Tra cứu theo setup và quý](./tests/RC4/Report.html) · [Quy tắc và cách chạy](./research/RC4/README.md) · [Gói Strategy Tester](./releases/SP500ema-1.084-Tester-RC4.zip).

RC4 chỉ dùng trong Strategy Tester ở 200 ms. [Preset Mid](./tests/RC4/Tester/US500m-M1-1.084-Mid.set) đạt PF 1,8098 kỳ chính và 1,5386 trong kỳ 08–15/12/2026 đã dùng để chọn quy tắc. PF năm 2025 chưa đạt ngưỡng sàng lọc. Xem [độ nhạy khi loại từng tháng và ngày](./tests/RC4/Stability.csv).

## Nghiên cứu v1.083 · RC3

Đã chạy riêng trong Strategy Tester ở 200 ms. [Kết luận RC3](./tests/RC3/Results.md) · [So sánh theo setup](./tests/RC3/Report.html) · [Mã nghiên cứu](./research/RC3/README.md) · [Gói Tester và kết quả](./releases/SP500ema-1.083-Tester-RC3.zip).

Journal xác nhận lịch sử tick thật của US500m tại terminal này bắt đầu từ 01/01/2026. Các kỳ 2024 và 2025 dùng tick sinh từ dữ liệu nến M1 dù chọn chế độ dựa trên tick thật. Đã cập nhật [báo cáo RC2](./releases/SP500ema-1.082-Research-Report-Corrected.zip). Trạng thái demo khi thực hiện RC3 là RC1 đã được gỡ khỏi biểu đồ sau khi hai lệnh hoàn tất. Không tự bật lại.

## Nghiên cứu v1.082 · RC2

Vòng RC2 chạy riêng trong Strategy Tester với độ trễ 200 ms. [Kết luận](./tests/RC2/Results.md) · [So sánh theo setup và quý](./tests/RC2/Report.html) · [Mã nghiên cứu và hướng dẫn tái lập](./research/RC2/README.md)

## Demo RC1 · v1.081

Đã khởi chạy kiểm thử tiến trên US500m M1, Exness-MT5Trial7, tài khoản demo hedging. Chế độ giao dịch thật bị khóa. Bản chia sẻ mặc định quan sát. Khi khởi chạy, MT5 xác nhận đã sẵn sàng nhận tín hiệu. Kết quả forward cần theo dõi riêng.

- [Gói Demo RC1](./releases/SP500ema-1.081-Demo-RC1.zip) · [Hướng dẫn](./releases/SP500ema-1.081-Demo-RC1/README-VI.md) · [Tạm dừng và khôi phục](./releases/SP500ema-1.081-Demo-RC1/ROLLBACK.md)
- [Đối chiếu năm kỳ Tester](./tests/Demo_RC1_Replay.csv) · [Đối chiếu vị thế](./tests/Demo_RC1_Positions.csv) · [Tiêu chí phát hành](./docs/Official_Release_Plan.md)
- [Gói v1.080 chỉ dành cho Tester](./releases/SP500ema-1.080-Tester.zip)

## Chiến lược và lịch sử nghiên cứu

Dự án TradingTeam cho chiến lược pullback trên `US500` khung `M1`.

| Hạng mục | Thiết lập |
| --- | --- |
| Mã giao dịch | `US500` |
| Khung chuẩn | `M1` |
| Chỉ báo | `EMA200` và `EMA23`, cùng tính trên `M1` |
| Xu hướng | `EMA200` xác định hướng giao dịch |
| Entry | Pullback về `EMA200` hoặc `EMA23`, cùng các setup mở rộng về phá biên vùng giữa hai EMA, đảo chiều và tiếp diễn xu hướng |
| Quản lý lệnh | Trailing stop để dời Stop Loss theo hướng có lợi sau khi vị thế được mở |
| Mục tiêu hệ thống | Trung bình `10 lệnh/ngày giao dịch`, win rate `≥ 70%`, profit factor `≥ 2.0` |

Preset nghiên cứu `1.080` đã nạp trong Strategy Tester. Mọi setup có giao dịch đều dương ròng trên ba kỳ tinh chỉnh. Net toàn EA là `+82,62 USD` trong nửa cuối 2024, `+304,42 USD` trong cả năm 2025 và `+1.761,22 USD` trên kỳ chính 2026. Kỳ chính 292 ngày US500m M1, tick thật và độ trễ cố định `200 ms` có `3.063` lệnh và PF toàn EA `1,7905`. [Báo cáo theo setup và kỳ kiểm tra riêng](./tests/PF_All_Net_Research.md) · [Preset v1.080](./tests/SP500ema-PF-All-Net.set)

Vòng nghiên cứu `1.079` đạt PF toàn EA `1,8362`, `4.114` lệnh và net `+2.377,56 USD` trên kỳ chính. PB23 đạt PF `1,5310`, cùng tám setup khác có PF hữu hạn từ 1,50. E05 dương ròng và có lỗ gộp bằng 0. [Báo cáo v1.079](./tests/PF_150_PB23_All_Research.md) · [Preset v1.079](./tests/SP500ema-PF-150-PB23-All.set)

Vòng nghiên cứu `1.078` cho E03 PF `3,0980`, lãi ròng `+1,07 USD` và E06 PF `2,5629`, lãi ròng `+59,92 USD` khi chạy liên tục cả năm 2025. Kỳ chính cùng điều kiện đạt PF toàn EA `1,5563`, `6.519` lệnh và net `+2.045,22 USD`. [Báo cáo thoát âm E03/E06](./tests/PF_150_Recover_Research.md) · [Preset v1.078](./tests/SP500ema-PF-150-Recover.set)

Vòng nghiên cứu `1.075` đạt PF `2,0538` cho E03, `3,1126` cho E06 và `1,5638` cho toàn EA trên kỳ chính, với `6.557` lệnh và lãi ròng `+2.073,79 USD`. [Báo cáo v1.075](./tests/PF_150_Pair_Research.md) · [Preset v1.075](./tests/SP500ema-PF-150-Pair.set)

Vòng nghiên cứu `1.072` đạt PF toàn EA `1,5358`, net `+2.005,07 USD` và `6.497` lệnh trên cùng kỳ. Preset ưu tiên tần suất đạt PF `1,5071` với `6.677` lệnh. [Báo cáo v1.072](./tests/PF_150_Whole_Research.md) · [Preset ưu tiên tần suất](./tests/SP500ema-PF-150-Whole-Frequency.set)

Đối chứng nghiên cứu `1.070` đạt `6.844` lệnh trên 292 ngày, net `+1.877,74 USD` và PF `1,3910`. [Báo cáo v1.070](./tests/PF_150_Priority_Research.md)

Đối chứng nghiên cứu `1.057` đạt `6.495` lệnh trong `292` ngày ở độ trễ `200 ms`, net `+1.411,48 USD`, PF `1,2060` và drawdown equity `2,4184%`. E01 Sell, SWEEP Buy và PB23 Sell đồng thời dương trong kỳ 01–11/12 và cả hai lượt 10–11/12. Trên kỳ 292 ngày, 10 setup và mọi nhóm Buy/Sell có lệnh đều dương. [Báo cáo v1.057](./tests/PF_RecentLanes_Research.md) · [Preset v1.057](./tests/SP500ema-PF-RecentLanes.set)

Đối chứng Strategy Tester `1.054` đạt `6.290` lệnh trong `292` ngày ở độ trễ `200 ms`, net `+1.345,02 USD`, PF `1,1995` và drawdown equity `2,5465%`. Cả 10 setup có lệnh và mọi nhóm Buy/Sell của kỳ 292 ngày đều có net dương. Kỳ 01–11/12 đạt `+31,53 USD`. [Báo cáo v1.054](./tests/PF_LaneClean_Research_v1.054.md) · [Preset v1.054](./tests/SP500ema-PF-LaneClean.set)

Đối chứng Tester MT5 `1.046` dùng trailing SWEEP Buy `1,50 / 1,15 ATR`. Backtest liên tục ở `200 ms` đạt `6.201` lệnh trong `292` ngày (`21,2363` lệnh/ngày), net `+1.402,48 USD`, PF `1,2018` và drawdown equity `2,8077%`. E01 thuần lãi `0,15 USD`, còn kỳ 01–11/12 lãi `0,85 USD`. [Báo cáo v1.047](./tests/PF_December_Research_v1.047.md) · [Preset đối chứng](./tests/SP500ema-PF-December.set) · [Báo cáo trường hợp v1.046](./tests/PF_Recovery_Research_v1.046.md)

Vòng nghiên cứu v1.048 đạt cao nhất `PF 1,2357`, `6.385` lệnh và net `+1.712,62 USD`. Kỳ chẩn đoán 01–11/12 của cấu hình này âm `52,05 USD`. [Báo cáo mục tiêu PF 1,50](./tests/PF_Target_Research_v1.048.md) · [Preset nghiên cứu](./tests/SP500ema-PF-Target-Research.set)

Vòng v1.049 có biến thể đạt `PF 1,2118`, `6.474` lệnh, E01 thuần `+5,80 USD` và kỳ 01–11/12 `+2,84 USD`. E04 thuần còn âm `10,91 USD`. PF cao nhất vòng là `1,2412`. [Báo cáo v1.049](./tests/PF_Joint_Research_v1.049.md) · [Preset nghiên cứu v1.049](./tests/SP500ema-PF-Joint-Research.set)

Vòng v1.050 thử ATR tham chiếu từng ticket. PF cao nhất là `1,2563` ở `6.016` lệnh, còn mức cao nhất đủ sàn `6.201` lệnh là `1,2412`. Preset cân bằng v1.050 có PF `1,2083`, `6.471` lệnh và net kỳ 01–11/12 `+1,50 USD`. [Báo cáo v1.050](./tests/PF_Trail150_Research_v1.050.md) · [Preset nghiên cứu cân bằng](./tests/SP500ema-PF-Trail150-Balanced.set)

Vòng v1.051 thử giảm lot theo chất lượng PB23/E01 Sell. Phối hợp theo độ dốc EMA23 đạt `6.840` lệnh và net 01–11/12 `+24,17 USD`, với PF toàn kỳ `1,1916`. PF cao nhất đủ sàn vẫn là `1,2412`. [Báo cáo v1.051](./tests/PF_Entry151_Research_v1.051.md)

- [Brief phát triển EA](./docs/EA_Development_Brief.md) và [kế hoạch phát triển](./docs/EA_Development_Plan.md)
- [Đặc tả bản kiểm thử và hợp đồng tín hiệu](./docs/Tester_Spec_v0.1.md)
- [Mã nguồn EA](./src/SP500ema.mq5) và [preset US500m cho Tester](./tests/SP500ema-US500m.set)
- [Báo cáo nghiên cứu PF 1.5](./tests/US500m_PF_Research_v1.008.md) và [preset nghiên cứu EMA23](./tests/SP500ema-PB23-Gap2to8.set)
- [Kế hoạch cải thiện và kiểm chứng PF 1.5](./docs/PF_Improvement_Plan.md) và [kết quả thực hiện trên bản 1.011](./tests/PF_Improvement_Execution_v1.011.md)
- [Kết quả thử giới hạn giá vào và retest PB23 trên bản 1.012](./tests/PF_PB23_Entry_Round_v1.012.md)
- [Kết quả thử cách thoát lệnh PB23 Follow3 trên bản 1.013](./tests/PF_PB23_Exit_Round_v1.013.md)
- [Kết quả thử thời điểm xác nhận và khoảng trống giá PB23 trên bản 1.014](./tests/PF_PB23_Context_Round_v1.014.md)
- [Kết quả thử quản lý lệnh PB23 ở độ trễ cố định 200 ms trên bản 1.015](./tests/PF_PB23_Fixed200_Round_v1.015.md)
- [Báo cáo mốc PF 1,5 ở 200 ms](./tests/PF_PB23_Target150_v1.017.md) và [preset ứng viên](./tests/SP500ema-PB23-Target150-Research.set)
- [Báo cáo tần suất và lãi ròng ở 200 ms](./tests/Frequency_Net_Research_v1.021.md) và [preset hồi cứu đạt 10 lệnh/ngày](./tests/SP500ema-Frequency-Research.set)
- [Báo cáo vùng đệm tần suất cho vòng tăng PF](./tests/Trade_Buffer_Research_v1.023.md) và [preset vùng đệm](./tests/SP500ema-Trade-Buffer.set)
- [Báo cáo net lệnh bổ sung](./tests/Net_Recovery_Research_v1.024.md) và [preset vòng 1.024](./tests/SP500ema-Net-Recovery.set)
- [Báo cáo vòng tăng PF 1.026](./tests/PF_Next_Research_v1.026.md) và [preset PF đã kiểm thử](./tests/SP500ema-PF-Next.set)
- [Báo cáo vòng tăng PF 1.027](./tests/PF_Continuation_Research_v1.027.md) và [preset PF 1.027](./tests/SP500ema-PF-Continuation.set)
- [Báo cáo vòng ATR 1.028](./tests/PF_Advance_Research_v1.028.md) và [preset PF 1.028](./tests/SP500ema-PF-Advance.set)
- [Báo cáo vòng entry 1.030](./tests/PF_Entry_Research_v1.030.md) và [preset PF 1.030](./tests/SP500ema-PF-Entry.set)
- [Báo cáo vòng phân bổ rủi ro 1.031](./tests/PF_Setup_Research_v1.031.md) và [preset PF 1.031](./tests/SP500ema-PF-Setup.set)
- [Báo cáo vòng hai quy tắc giảm rủi ro 1.032](./tests/PF_Paired_Research_v1.032.md) và [preset PF 1.032](./tests/SP500ema-PF-Paired.set)
- [Báo cáo vòng điều chỉnh ngân sách theo giờ 1.033](./tests/PF_Session_Research_v1.033.md) và [preset PF 1.033](./tests/SP500ema-PF-Session.set)
- [Báo cáo vị thế độc lập và net từng setup 1.037](./tests/PF_Independent_Research_v1.037.md) và [preset độc lập](./tests/SP500ema-PF-Independent.set)
- [Báo cáo tối đa 10 vị thế và cải thiện PF 1.040](./tests/PF_Ten_Research_v1.040.md) và [preset 10 vị thế](./tests/SP500ema-PF-Ten.set)
- [Báo cáo lọc E01 và phân bổ rủi ro 1.041](./tests/PF_Next_Ten_Research_v1.041.md) và [preset 1.041](./tests/SP500ema-PF-Next-Ten.set)
- [Báo cáo trailing theo chiều và E01 theo giờ 1.043](./tests/PF_Side_Research_v1.043.md) và [preset 1.043](./tests/SP500ema-PF-Side.set)
- [Báo cáo giảm rủi ro SWEEP trong ngày 1.044](./tests/PF_Resilience_Research_v1.044.md) và [preset 1.044](./tests/SP500ema-PF-Resilience.set)
- [Báo cáo cải thiện PF từ đối chứng v1.059, gồm kỳ 292 ngày và kiểm tra riêng năm 2025](./tests/PF_150_December_Research.md)
- [Vòng sàng lọc nhanh PF trên tick thật ở 200 ms](./tests/PF_150_Fast_Research.md)
- [Báo cáo kiểm thử 1.002](./tests/US500m_Tick_Backtest_v1.002.md) và [báo cáo lịch sử 1.001](./tests/US500m_Tick_Backtest_v1.001.md)
