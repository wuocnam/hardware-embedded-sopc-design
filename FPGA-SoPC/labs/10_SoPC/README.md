# 10_SoPC

Thanh ghi LED memory-mapped Avalon-MM đơn giản, địa chỉ word 0, data 32 bit, byteenable 4, không waitrequest, read latency 0. CPU ghi giá trị 0–15 để điều khiển LED. Testbench giả lập bus master. Xem [Platform Designer](../../docs/Platform-Designer.md) để tích hợp PIO hoặc custom component; đây chưa phải hệ CPU đã generate.

Trong thư mục này, mở Questa và chạy `do run.do`. Testbench tự kiểm tra và báo PASS. Không nạp trực tiếp module này lên FPGA khi chưa có board wrapper, pin và timing constraints phù hợp.
