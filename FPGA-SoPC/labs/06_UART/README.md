# 06_UART

UART TX 8N1, LSB trước; 50 MHz / 115200 ≈ 434 clock/bit. Testbench rút xuống 4. Để chạy phần cứng, cần kiểm tra TXD G5/RXD A8 và đường FT232RL bằng schematic/continuity, xác nhận 3.3 V; kết nối TX tới RX và GND chung.

Trong thư mục này, mở Questa và chạy `do run.do`. Testbench tự kiểm tra và báo PASS. Không nạp trực tiếp module này lên FPGA khi chưa có board wrapper, pin và timing constraints phù hợp.
