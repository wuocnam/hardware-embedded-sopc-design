# Pinout đã đối chiếu
Nguồn: SCH.zip → SCH/DB4CE15.pdf, trang 2–4; Example.zip → TCL/CycloneIV/osh_new.tcl và osh_old.tcl. Hai script đồng nhất về clock, reset, LED và SDRAM/SRAM.

| Port lab | Pin | Logic |
|---|---|---|
| clk | R9 | 50 MHz |
| reset_n | M1 | nút nhấn xuống GND, active low |
| led[0] | J1 | active high |
| led[1] | J2 | active high |
| led[2] | K1 | active high |
| led[3] | K2 | active high |

LED schematic trang 3 nối cathode về GND qua cấu hình chung; FPGA cấp mức cao qua điện trở. I/O dùng 3.3-V LVTTL cho các bài LED. Không dùng 5 V trực tiếp vào GPIO. Các chân không sử dụng giữ input tri-state.

## SDRAM (tham chiếu, chưa bật trong project LED)
| Bus | FPGA pin theo thứ tự bit tăng dần |
|---|---|
| DQ[0:15] | A10 B10 A11 B11 A12 B12 A13 B13 A2 B1 C2 D1 F2 F1 G2 G1 |
| A[0:12] | F15 F16 G15 G16 C8 A7 B7 A6 B6 A5 D16 B5 A4 |
| BA[0:1] | C16 D15 |
| DQM[0:1] | A14 B3 |
| CLK / CKE | A3 / B4 |
| CS# / RAS# / CAS# / WE# | C15 / B16 / A15 / B14 |

## SRAM (tham chiếu)
| Bus | FPGA pin theo thứ tự bit tăng dần |
|---|---|
| A[0:17] | L9 P14 N12 N14 M11 L15 K16 K15 J16 J15 T6 R5 T5 R4 T4 T14 R14 T15 |
| DQ[0:15] | L13 K12 R16 P15 P16 N15 N16 L14 R6 T7 R7 T10 R10 T11 R11 T12 |
| LB# / UB# | R12 / T13 |
| OE# / WE# / CS# | R13 / L16 / L11 |

TCL kit cũ ghi RXD=A8, TXD=G5; I2C_SDA=G11, I2C_SCL=C14; SPI LAN MOSI=J14, MISO=J12, SCK=K10, CS=L10. Đây là tín hiệu cấu hình kit mở rộng; không tự động coi là kết nối đúng FT232RL hoặc header trên module nguồn riêng. Kiểm tra continuity, GND, mức điện áp trước khi đấu.
RTC và 7-segment có khác biệt giữa osh_old và osh_new; không áp dụng trước khi biết revision. Parallel flash có chân trùng bus SRAM, không bật song song tùy tiện.

Lưu ý: F16 (SDRAM A[1]) mặc định có thể bị reserve làm nCEO trong Quartus. Khi tạo project SDRAM, kiểm tra cấu hình dual-purpose pin và fitter trước khi nối bus.
