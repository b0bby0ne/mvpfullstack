# SP500ema v1.084 · RC4

[Đọc kết quả](../../tests/RC4/Results.md) · [Tra cứu theo setup](../../tests/RC4/Report.html)

Bản này chỉ chạy trong Strategy Tester. Dùng preset theo đúng số phiên bản trong tên tệp. EA yêu cầu US500m M1 và tài khoản hedging. Giới hạn 10 vị thế độc lập. Mỗi vị thế dùng giá khớp, thời gian mở, ATR và ticket riêng. Không thay đổi bản demo RC1.

## Thiết kế

Mốc Trace là ConfirmTaper v1.083 với InpRC2Rules = 7171, bật ghi đường đi của lệnh. Các cấu hình còn lại dùng v1.084, giữ 7171 và cộng các cờ dưới đây. Những ngưỡng này được chọn sau khi xem dữ liệu lịch sử. Mức rủi ro theo giá tính bằng ATR của nến trước nến tín hiệu. MFE là khoảng giá thuận lợi lớn nhất ghi nhận từ lúc mở. EA xét thoát sớm tại nến M1 mới theo giá có thể đóng vị thế, theo Bid cho BUY và Ask cho SELL.

| Tên | Cờ cộng thêm | Quy tắc |
|---|---:|---|
| Lock | 8192 | SWEEP SELL thuần dời SL về giá mở khi giá thuận lợi 0,5 ATR hiện hành và mức dừng hợp lệ |
| LateLock | 262144 | Như Lock, ngưỡng 0,9 ATR. Không bật cùng Lock |
| Reject | 16384 | SWEEP SELL thuần từ 60 đến dưới 180 giây, MFE dưới 0,1 ATR và lỗ từ 0,75 ATR |
| Fail | 32768 | Chỉ BUY có đúng hai tín hiệu E01 và E04, từ 60 đến dưới 120 giây, lỗ từ 1,5 ATR |
| Fade | 65536 | E01 SELL thuần từ 180 đến dưới 300 giây, MFE dưới 0,5 ATR và lỗ từ 1,5 ATR |
| Shallow | 131072 | Sau xác nhận E02 SELL thuần, chỉ mở nếu Bid thấp hơn EMA23 ít nhất 0,25 ATR |

| Tổ hợp | InpRC2Rules | Khác biệt |
|---|---:|---|
| Core | 236547 | Fail + Fade + Shallow |
| Trail | 236547 | Core với khoảng trailing SWEEP SELL 1,00 ATR thay cho 1,45 ATR. Giữ điểm kích hoạt 1,90 ATR |
| Wick | 236547 | Core với stop SWEEP SELL theo đỉnh nến cộng spread và 0,50 ATR, tối thiểu 0,75 ATR, tối đa bằng mức cũ. Khối lượng tính theo rủi ro của mức cũ |
| PairTrail | 171011 | Trail bỏ Fade |
| Balance | 171011 | PairTrail áp dụng hệ số rủi ro 0,70 cho E01 SELL thuần khi độ phá EMA23 dưới 0,75 ATR hoặc thân nến yếu. Hệ số cho thân yếu đã có sẵn và chỉ nhân một lần |
| Cap | 171011 | PairTrail đặt SL E01 SELL thuần ở 12 ATR và tính khối lượng theo 14 ATR |
| Mid | 171011 | Cap với khoảng trailing SWEEP SELL 1,25 ATR |

## Đọc số liệu

- Tài khoản kiểm thử 10.000 USD, đòn bẩy 1:100, Model 4, trễ 200 ms. Sources.csv ghi ngày kết thúc loại trừ theo giờ máy chủ. Journal xác nhận tick thật có từ 01/01/2026. Các kỳ 2024–2025 dùng tick tạo từ M1. Không giả định mọi phút năm 2026 đều đủ tick.
- Runs.csv và Deltas.csv ghi các lượt chạy và thay đổi so với Trace. Screen.csv xét riêng hai tiêu chí. Cột screen yêu cầu các kỳ nửa cuối 2024, 2025 và kỳ chính 2026 có net dương, DD từng kỳ không cao hơn RC1, PF 2025 ≥ 1,1222 và PF kỳ chính ≥ 1,50. Cột goal yêu cầu PF kỳ chính > 1,80, PF 08–15/12 ≥ 1,50 cùng net dương cho toàn tuần và từng nhóm E01 thuần, E02 thuần, tín hiệu trùng. Một nhóm không phát sinh lệnh không đạt điều kiện net dương.
- Lanes.csv có nhóm thuần (exclusive) và nhóm gồm tín hiệu trùng (contains). Chỉ cộng các nhóm thuần và COMBINED một lần. PF trống khi không có lỗ gộp. Positions.csv và Matching.csv ghép theo phút mở, chiều và bộ tín hiệu. Các lệnh ghép vẫn có thể khác giá khớp và khối lượng.
- Paths.csv và Excursions.csv lấy từ Trace. Quarters.csv, Blocks.csv và Stability.csv phân nhóm theo ngày mở lệnh. Thử loại từng tháng có lệnh trong kỳ dài và từng ngày có lệnh trong tuần 08–15/12. Tháng 12 kỳ chính chỉ tính đến hết ngày 07. Sensitivity.csv loại ngày tốt nhất hoặc nhóm SWEEP khỏi sổ lệnh. Các phép loại này giữ nguyên mọi giao dịch khác, chỉ đo độ nhạy.
- Kỳ 08–15/12 đã dùng để chọn quy tắc. Cần dữ liệu mới để đánh giá ngoài mẫu. Kết quả demo được ghi riêng.

## Tái lập trong thư mục dự án

1. Biên dịch bằng `./build/Build-Research.ps1 -Version 1.084 -Cases 250 -ExpertSource research/RC4/SP500ema.mq5 -ExecutionSource research/RC4/SP500emaExecution.mqh`. Header mới nằm trong src/SP500emaRC4.mqh.
2. Dùng các tệp RC4-Base.csv, RC4-Rules.csv, RC4-Mix.csv, RC4-Check.csv và RC4-Cap.csv từ gói kiểm thử trong thư mục build. Dùng bộ chạy trên terminal demo đích khi Strategy Tester rảnh. Chạy `./research/RC4/Run.ps1 -Matrix RC4-Base -Version 1.083`, sau đó với từng ma trận RC4-Rules, RC4-Mix, RC4-Check, RC4-Cap và phiên bản 1.084. Bộ chạy bỏ qua các lượt đã có log.
3. Dùng Node 24 chạy `node research/RC4/audit.mjs <Journal>` với Journal UTF-16LE, INI và log Tester của từng lượt trong build. Dùng thêm các tệp đối chứng tests/RC3 và tests/Demo_RC1_Replay.csv. Chạy lần lượt compare.mjs, contribution.mjs, blocks.mjs, report.mjs và check.mjs trong research/RC4. Tạo báo cáo bằng `node research/RC4/results.mjs Mid` rồi đóng gói bằng Package.ps1.
