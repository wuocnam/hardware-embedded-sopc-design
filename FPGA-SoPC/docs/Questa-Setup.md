# Questa Altera Starter FPGA Edition 2025.2
Cần giấy phép chính thức do Altera cấp cho bản Starter. Đặt file .dat tại thư mục cá nhân có quyền ghi và đặt SALT_LICENSE_SERVER trỏ đến đường dẫn file. Không commit file license, MAC hoặc dữ liệu kích hoạt.
Mở Questa từ Start menu. File → Change Directory đến thư mục lab. Tại Transcript chạy:
```tcl
do run.do
```
Script tạo work, compile SystemVerilog và chạy testbench self-checking. Kết quả PASS phải xuất hiện. Để xem waveform tương tác, chạy vlib work; vlog -sv các file cần thiết; vsim work.tb; add wave -r /*; run -all.
CLI: vsim -c -do run.do (chạy trong thư mục lab). Nếu lỗi license, kiểm tra biến User trong Environment Variables, mở lại Questa; không tải license không rõ nguồn.
