# SP500ema — Giao thức forward trên tick 10–11/12/2026

Đóng băng hai build MT5 `1.043` và `1.041` cùng preset đã báo cáo trước khi chạy kỳ giữ lại. Điểm cắt là `10/12/2026 00:00` giờ server. Lịch sử đến hết `09/12/2026` đã được dành cho nghiên cứu. Kỳ này kết thúc trước `12/12/2026 00:00` và thuộc phần tick giữ lại. [Kế hoạch PF](../docs/PF_Improvement_Plan.md) · [Preset 1.043](./SP500ema-PF-Side.set) · [Preset 1.041](./SP500ema-PF-Next-Ten.set)

- Giữ US500m M1, tick thật Exness-MT5Trial7, độ trễ cố định `200 ms`, vốn mô phỏng `10.000 USD`, đòn bẩy `1:100`, trần `10` vị thế độc lập và ngân sách SL tổng `0,25%` equity.
- Chạy hai preset với số dư và trạng thái mới tại điểm cắt. Lặp lại với nhật ký theo ticket để chẩn đoán, dùng các chỉ số của lượt chính để xác nhận thao tác bật log giữ nguyên giao dịch.
- Chạy thêm từ `01/12/2026` để khởi tạo equity, vị thế và lịch sử PF theo cách EA vận hành liên tục. Khi phân tích forward của lượt này, chỉ tính vị thế mở từ `10/12/2026 00:00`. Báo riêng các vị thế mở trước điểm cắt và đóng trong kỳ nếu có. Phần 01–09/12 chỉ dùng để khởi tạo và chẩn đoán sự phụ thuộc trạng thái.
- Đọc lãi/lỗ gộp, PF, lãi ròng, số lệnh, win rate, drawdown của lượt chạy mới, kết quả theo setup và chiều, thời gian giữ và giá đi thuận/ngược trước khi thoát. Tách các lệnh thuần khỏi các lệnh đồng thời có nhiều setup để cộng khớp sổ.
- Hai ngày được dùng để tìm điểm yếu và đối chiếu giữa các bản. Mốc xác nhận dài hơn vẫn là PF `≥ 1,50`, net dương và trung bình ít nhất `10` lệnh/ngày trên dữ liệu chưa dùng để tinh chỉnh. Sau khi đã đọc kết quả 10–11/12, khóa kỳ tiếp theo trước khi dùng nó xác nhận một thay đổi mới.
