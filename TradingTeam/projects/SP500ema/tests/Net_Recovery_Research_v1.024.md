# SP500ema — Vòng đưa net lệnh bổ sung lên dương

**Bản `1.024` đưa net lệnh bổ sung lên `+21,64 USD` ở `200 ms`.** Toàn EA lãi `+411,00 USD`, PF `1,0674` và trung bình `10,6370` lệnh/ngày. Net của cả nhóm bổ sung và toàn EA đều dương ở hai kỳ chạy riêng.

Đối chứng `1.023` có `1.077` lệnh bổ sung với net `−120,38 USD`. Toàn EA có `3.890` lệnh, tương đương `13,3219` lệnh/ngày, net `+285,04 USD` và PF `1,0345`. Vòng này xét net của nhóm bổ sung riêng, đồng thời giữ net toàn EA dương và trung bình ít nhất `10` lệnh/ngày trên kỳ liên tục. [Báo cáo vùng đệm](./Trade_Buffer_Research_v1.023.md)

## Điều kiện chạy

Dùng `US500m M1`, tick thật của `Exness-MT5Trial7`, độ trễ cố định `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100`, ngân sách SL tổng `0,25%` equity và ngưỡng chặn entry khi lỗ đã thực hiện trong ngày đạt `1%`. Tần suất tính theo số vị thế đóng trên số ngày đủ dữ liệu tín hiệu. Các kỳ chạy riêng khởi tạo lại vốn và trạng thái của EA. [Đặc tả Tester](../docs/Tester_Spec_v0.1.md)

## Kết quả sàng lọc

Trên đối chứng chạy lại bằng `1.024`, `474` lệnh Buy bổ sung có net `−128,80 USD`. `603` lệnh Sell bổ sung có net `+8,42 USD`. Dùng kết quả này để thử bộ lọc chiều riêng cho lệnh bổ sung. Hai chiều vẫn được xét cho vị thế đầu.

| Cấu hình toàn kỳ | Lệnh/ngày | Net toàn EA | Net lệnh bổ sung | PF toàn EA |
| --- | ---: | ---: | ---: | ---: |
| Đối chứng `1.023` tái lập bằng `1.024` | 13,3219 | +285,04 USD | −120,38 USD | 1,0345 |
| SL nhóm setup chuẩn `14 ATR`, trailing `1,25 / 0,85 ATR` | 12,6507 | +533,53 USD | −10,33 USD | 1,0852 |
| Như trên, vị thế đang mở cần lãi giá `0,90 ATR` | 10,7466 | +356,28 USD | −1,67 USD | 1,0583 |
| Như cấu hình SL `14 ATR`, SL vị thế đang mở phải ở giá vốn hoặc tốt hơn | 10,6370 | +411,00 USD | +21,64 USD | 1,0674 |
| Như cấu hình SL `14 ATR`, chỉ Sell bổ sung | 11,6678 | +461,63 USD | +33,74 USD | 1,0738 |
| Như cấu hình SL `14 ATR`, TP `1 ATR` cho lệnh bổ sung | 12,7808 | +376,70 USD | +47,02 USD | 1,0594 |

TP `1 ATR` giữ được nhiều lệnh nhất trong các ứng viên lãi ở nhóm bổ sung toàn kỳ. Khi chạy riêng kỳ cuối, nhóm này lỗ `35,80 USD`. Bộ lọc chỉ Sell bổ sung lỗ `0,92 USD` ở cùng kỳ. Các biến thể kế tiếp theo setup Sell, mức giá có lãi tối thiểu và TP riêng vẫn âm ở nhóm bổ sung trong kỳ cuối. Cấu hình yêu cầu SL đã về giá mở hoặc tốt hơn là ứng viên duy nhất trong vòng này giữ net nhóm bổ sung dương ở cả hai kỳ riêng và đạt sàn tần suất toàn kỳ.

## Cấu hình chốt

Giữ cả Buy và Sell. EA chỉ bổ sung khi có tín hiệu mới cùng chiều, giá đóng theo Bid/Ask của vị thế đang mở từ mức hòa vốn theo giá và SL đã về giá mở hoặc tốt hơn. Ngân sách SL chia `70/30` trong tổng `0,25%` equity. SL/TP của nhóm setup chuẩn là `14 / 5 ATR`, của `SWEEP` là `3 / 6 ATR`. Cả hai dùng trailing `1,25 / 0,85 ATR` với bước `0,25 ATR` và khoảng nghỉ một nến. [Preset MT5 đã kiểm thử](./SP500ema-Net-Recovery.set)

| Kỳ backtest | Lệnh đóng | Lệnh/ngày | Net toàn EA | Lệnh bổ sung | Net bổ sung | PF toàn EA |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 01/01–31/08/2026 | 1.678 | 8,0673 | +183,15 USD | 109 | +20,90 USD | 1,0741 |
| 01/09–07/12/2026 | 1.425 | 16,9643 | +214,57 USD | 49 | +7,67 USD | 1,0601 |
| **01/01–07/12/2026, chạy liên tục** | **3.106** | **10,6370** | **+411,00 USD** | **159** | **+21,64 USD** | **1,0674** |

PF của nhóm bổ sung toàn kỳ đạt `1,2603`, drawdown equity toàn EA là `3,95%` và win rate là `88,28%`. Tần suất toàn kỳ còn dư `186` lệnh so với mốc trung bình `10` lệnh/ngày. Kỳ tháng 1–8 đạt trung bình `8,07` lệnh/ngày. Các kỳ là dữ liệu hồi cứu đã dùng trong nghiên cứu. Tick độc lập chưa được dùng để xác nhận cấu hình.

## Xác minh

- Đối chiếu `31` lượt hoàn tất và `87.252` vị thế đóng qua các lượt với Journal. Các vị thế bổ sung bản `1.024` được đối chiếu từng ID và net, rồi kiểm tra tổng nhóm. [CSV kết quả](./Net_Recovery_Runs.csv)
- EA và bộ kiểm thử biên dịch với `0` lỗi, `0` cảnh báo. MQL5 đạt `150/150` ca. SHA-256 EX5 là `CF79EAE1F36F721A3E42AEFCCDD1E4B9683EF8B95ACCA8F2FF21152626BFAA98`.
- Preset có `66` input lấy từ đúng lượt chạy toàn kỳ. SHA-256 preset là `C5C1C161A04FA6FB07435D36D8DD1F8C1F4DA2A7C9E6B6FBAF8FF9DFAD402513`.
