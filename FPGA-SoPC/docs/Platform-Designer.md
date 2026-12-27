# Platform Designer / SoPC
SoPC = hệ thống gồm CPU mềm, bus, RAM và ngoại vi trên FPGA; khác với thiết kế RTL thuần. Tài liệu gốc dùng SOPC Builder + Nios II, không nhập nguyên project Quartus II vào 25.1 mà không migrate.
- Bước 1: thiết kế clock 50 MHz và reset đồng bộ; tạo hệ thống Platform Designer.
- Bước 2: chọn CPU/IP thực sự hiện diện và được hỗ trợ cho Cyclone IV trong IP Catalog; ưu tiên Nios V/c hoặc V/m theo IP catalog và support matrix, xác minh license/device trên Lite. Nios II đã bị loại khỏi Standard từ 24.1std; dùng tài liệu Nios II để tham khảo lịch sử, không mặc định toolchain cũ chạy được.
- Bước 3: dùng on-chip RAM, JTAG UART, PIO output 4 bit, timer; kết nối clock/reset, Avalon-MM, assign base addresses và interrupt nếu cần.
- Bước 4: Generate HDL; add .qip hoặc file sinh theo hướng dẫn tool; nối LED export tới led[3:0]. Áp pin board, compile và nạp .sof.
- Bước 5: dùng toolchain tương ứng CPU để tạo BSP và chương trình firmware; base address lấy từ header sinh tự động, không hard-code theo manual cũ.
- Lab 10 mô phỏng register Avalon-MM đơn giản. Đây chưa phải hệ Nios đã generate; có thể thay register bằng PIO IP hoặc đóng gói custom component, khai báo data width, address/byteenable theo RTL, zero wait state, read latency 0, clock/reset.

Không triển khai SDRAM trước khi kiểm tra controller, PLL, SDRAM timing và pin. Bắt đầu với on-chip RAM.

