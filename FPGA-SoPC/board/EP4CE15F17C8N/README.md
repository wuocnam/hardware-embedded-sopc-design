# DB4CE15 — EP4CE15F17C8N
- Cyclone IV E, 15.408 LE, FBGA 256, speed grade 8.
- Clock board: 50 MHz (R9); tài liệu cũng thể hiện oscillator 40 MHz.
- SDRAM: manual ghi HY57V561620 256 Mbit (32 MiB), schematic DB4CE15 trang 4 còn liệt kê biến thể HY57V641620ET-7 64 Mbit (8 MiB), không dùng A12. Xác nhận marking U5 trên board thật trước khi chọn geometry; SRAM IS61LV25616 256K×16 (512 KiB); EPCS64 64 Mbit (8 MiB). Schematic có parallel flash, nhưng không mặc định rằng chip này đã được lắp trên mẫu thực.
- 4 LED user, RESET, JTAG và AS. LED POWER / CONFIG DONE không phải LED user.
- Nguồn core: 5 V DC theo DB4CE15.pdf trang 2. Manual khuyến nghị adapter 5 V/2 A, kiểm tra cực tính trước khi cắm.
- Module xanh FPGA-power-v1.1-0516 có LM2576S-5.0 và FT232RL. Không đưa 24 V vào jack 5 V của board lõi. Không nối đồng thời nhiều nguồn khi chưa xác định jumper và đường cấp nguồn; không suy diễn sơ đồ expansion BOTTOM.pdf là sơ đồ chính xác của module xanh.
- Board mẫu có SDRAM/SRAM/EPCS nhìn thấy trên ảnh. Các cổng LAN, LCD, VGA, RTC, USB CH376 trong manual là cấu hình kit mở rộng, không mặc định có sẵn trên core.

Xem [pinout](PINOUT.md) và [nguồn tham chiếu](../../docs/References.md).

