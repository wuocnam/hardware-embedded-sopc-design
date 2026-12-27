# 08_I2C

Mô hình giao dịch I2C write một byte (byte dữ liệu hoặc address+R/W), open drain và ACK. Testbench giả lập slave bằng pull-low; không có clock stretching, arbitration hay transaction nhiều byte. Cần pull-up ngoài lên 3.3 V và xác minh chân khi triển khai thực tế.

Trong thư mục này, mở Questa và chạy `do run.do`. Testbench tự kiểm tra và báo PASS. Không nạp trực tiếp module này lên FPGA khi chưa có board wrapper, pin và timing constraints phù hợp.
