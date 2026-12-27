# 09_SDRAM

Mô hình học tập lệnh khởi tạo SDR SDRAM: sau thời gian đợi, PRECHARGE ALL, hai AUTO REFRESH, LOAD MODE REGISTER, NOP. Không phải controller hoàn chỉnh; chưa có CKE, refresh định kỳ, read/write, timing tRP/tRFC/tMRD hay PLL/clock phase. Không nối trực tiếp vào SDRAM. Để thực hiện trên core, chọn controller phù hợp HY57V561620, timing theo datasheet, bus 16 bit, 4 bank; geometry 13 hàng x 9 cột chỉ dùng khi xác nhận chip 256 Mbit. Biến thể 64 Mbit trong schematic không dùng A12.

Trong thư mục này, mở Questa và chạy `do run.do`. Testbench tự kiểm tra và báo PASS. Không nạp trực tiếp module này lên FPGA khi chưa có board wrapper, pin và timing constraints phù hợp.

