# 07_SPI

SPI master mode 0 (CPOL=0, CPHA=0), MSB first, SCK = fclk/2/HALF, gửi/nhận 8 bit. Mô phỏng loopback MOSI→MISO. Muốn thử ngoại vi thật phải chọn GPIO đã xác minh và dùng CS riêng; không mặc định có ENC28J60.

Trong thư mục này, mở Questa và chạy `do run.do`. Testbench tự kiểm tra và báo PASS. Không nạp trực tiếp module này lên FPGA khi chưa có board wrapper, pin và timing constraints phù hợp.
