# SP500ema — Lãi ròng theo từng setup qua các kỳ

Vòng kiểm thử dùng US500m M1, tick thật và độ trễ cố định 200 ms, tối đa 10 vị thế độc lập. Ba kỳ dùng để điều chỉnh là nửa cuối 2024, cả năm 2025 và 01/01–07/12/2026. Mục tiêu là tổng EA dương trên cả ba kỳ, từng setup có lệnh hết âm và các setup trên kỳ chính giữ PF từ 1,50 khi có lỗ gộp dương.

| Đối chứng v1.079 | Lệnh | PF toàn EA | Lãi/lỗ ròng (USD) | Setup âm |
| --- | ---: | ---: | ---: | --- |
| Nửa cuối 2024 | 576 | 0,7372 | −159,54 | PB23, E02, E03, E04 |
| Cả năm 2025 | 3.551 | 0,8832 | −424,52 | PB23, PB200, E01, E04, E05, SWEEP |
| Kỳ chính 2026 | 4.114 | 1,8362 | +2.377,56 | Không có |

Journal được đối chiếu theo tổ hợp setup, chiều giao dịch và giờ máy chủ. Phép tính trên các lệnh đã khớp tạo ứng viên dùng chung cho cả ba kỳ. Strategy Tester chạy lại từng cấu hình vì lệnh khớp, khối lượng và vị thế đồng thời có thể thay đổi sau khi lọc. Số liệu theo setup có thể chồng nhau khi một vị thế mang nhiều tín hiệu. Tổng EA đếm mỗi vị thế một lần.

Lượt lọc đầu tiên đưa kết quả năm 2025 lên tối đa +186,38 USD, còn nửa cuối 2024 vẫn âm. Sau khi cập nhật sổ lệnh đã khớp, hai cấu hình đưa mọi setup có giao dịch về lãi ròng không âm trên cả ba kỳ. Nửa cuối 2024 có 7 setup phát sinh lệnh ở cả hai cấu hình. Các lượt điều chỉnh E01/E02 tiếp theo kiểm tra khả năng giữ ngưỡng PF 1,50 của kỳ chính.

| Kết quả vòng lọc thứ hai | Net nửa cuối 2024 (USD) | Net 2025 (USD) | Net kỳ chính (USD) | PF còn dưới mốc ở kỳ chính |
| --- | ---: | ---: | ---: | --- |
| Cấu hình ưu tiên lãi ròng các kỳ cũ | +82,62 | +276,93 | +1.719,98 | E02 1,4837 |
| Cấu hình ưu tiên lãi ròng kỳ chính | +59,31 | +240,23 | +1.808,75 | E01 1,4822 |

## Preset v1.080 đã nạp vào Strategy Tester

Cấu hình cuối bỏ thêm hai nhóm E02 thuần, Buy lúc 11h và Sell lúc 4h theo giờ máy chủ. Tất cả các setup có giao dịch đều dương ròng trên ba kỳ dùng để chọn điều kiện. Trong bốn cấu hình đạt chuẩn, preset đã chọn có kết quả kết hợp tốt nhất trên hai kỳ cũ. Khi hai cấu hình cho cùng lãi ròng ở hai kỳ đó, cấu hình có lãi ròng kỳ chính cao hơn được chọn.

| Setup | Net nửa cuối 2024 (USD) | Net cả năm 2025 (USD) | Net kỳ chính 2026 (USD) | PF kỳ chính |
| --- | ---: | ---: | ---: | ---: |
| PB23 | +12,62 | +44,74 | +358,04 | 1,6946 |
| PB200 | +0,47 | +124,55 | +85,66 | 1,5107 |
| E01 | +41,33 | +36,65 | +246,39 | 1,5247 |
| E02 | +2,84 | +19,75 | +154,60 | 1,6607 |
| E03 | 0 lệnh | +0,92 | +6,94 | 3,4698 |
| E04 | +44,19 | +117,99 | +340,44 | 2,0277 |
| E05 | 0 lệnh | +7,51 | +4,36 | Lỗ gộp bằng 0 |
| E06 | +11,92 | +85,89 | +28,78 | 3,7700 |
| E07 | +22,73 | +93,25 | +106,79 | 1,6484 |
| SWEEP | 0 lệnh | +47,71 | +648,34 | 1,9104 |
| **Toàn EA** | **+82,62** | **+304,42** | **+1.761,22** | **1,7905** |

Nửa cuối 2024 có 439 lệnh và PF 1,2748. Cả năm 2025 có 2.881 lệnh và PF 1,1222. Kỳ chính 2026 có 3.063 lệnh, trung bình 10,49 lệnh/ngày và đỉnh 6 vị thế mở cùng lúc. So với v1.079, kỳ chính giảm 1.051 lệnh và giảm lãi ròng 616,34 USD.

### Kỳ kiểm tra riêng

| Kỳ chạy | Lệnh | PF toàn EA | Net toàn EA (USD) | Setup còn âm |
| --- | ---: | ---: | ---: | --- |
| Nửa đầu 2024 | 7 | 0,3784 | −9,33 | PB23 −15,00 USD |
| 08–15/12/2026 | 122 | 0,6442 | −71,11 | PB23 −12,19 USD, E01 −39,84 USD, E02 −28,95 USD, E04 −13,90 USD |

Hai kỳ này được chạy sau khi chọn preset và chưa được dùng để chọn điều kiện trong vòng này. Mẫu 7 lệnh nửa đầu 2024 đặc biệt nhỏ. Bản nghiên cứu v1.080 biên dịch 0 lỗi, 0 cảnh báo, qua 182 kiểm thử tín hiệu. Đầu vào và số liệu của preset nạp vào Tester đã được đối chiếu với Journal.

- [Preset v1.080](./SP500ema-PF-All-Net.set).
- [Số liệu từng lượt](./PF_All_Net_Runs.csv) và [chi tiết từng setup, từng chiều giao dịch](./PF_All_Net_Lanes.csv).
