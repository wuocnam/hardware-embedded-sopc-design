# Hardware Embedded and SoPC Design

## Thực hành FPGA/SoPC — EP4CE15F17C8N

**[Bắt đầu với bộ 10 bài thực hành FPGA/SoPC](FPGA-SoPC/README.md)** dành cho board Cyclone IV E DB4CE15, dùng Quartus Prime Lite 25.1std và Questa Starter FPGA Edition 2025.2.

- [Board, nguồn và kết nối](FPGA-SoPC/board/EP4CE15F17C8N/README.md) · [Pinout đã đối chiếu sơ đồ gốc và TCL](FPGA-SoPC/board/EP4CE15F17C8N/PINOUT.md)
- [Cài đặt Quartus](FPGA-SoPC/docs/Quartus-Setup.md) · [Questa](FPGA-SoPC/docs/Questa-Setup.md) · [Nạp JTAG](FPGA-SoPC/docs/JTAG-Programming.md)
- [Lab 01 — LED Blinker](FPGA-SoPC/labs/01_LED_Blink/) · [Toàn bộ bài thực hành](FPGA-SoPC/labs/) · [Platform Designer](FPGA-SoPC/docs/Platform-Designer.md) · [Tài liệu gốc và công cụ cũ](FPGA-SoPC/docs/References.md)

| Phạm vi | Nội dung | Trạng thái |
|---|---|---|
| Lab 01–05 | LED blink, clock divider, counter, PWM, FSM | Có project Quartus; 5/5 biên dịch thành công, timing đạt |
| Lab 06–10 | UART, SPI, I²C, SDRAM (minh họa trình tự lệnh), Avalon-MM | RTL và testbench; chưa xác nhận chân ngoại vi hoặc tích hợp phần cứng |
| Mô phỏng | Questa | 10/10 testbench PASS |

Clock R9 (50 MHz), RESET M1 (active low), LED0–3 J1/J2/K1/K2 (active high theo sơ đồ gốc); các bài LED dùng 3.3-V LVTTL. Chưa kiểm thử trên board vật lý, vì vậy vẫn cần đối chiếu phiên bản PCB, nguồn và kết nối trước khi nạp. Không đưa license, bộ cài cũ hoặc sản phẩm biên dịch lên repo.


## Mục tiêu

Giúp người học nối kiến thức về mạch điện và logic số với việc thiết kế phần cứng nhúng và tích hợp hệ thống trên FPGA (SoPC). Tài liệu bao quát từ analog, nguồn và clock đến vi điều khiển, firmware, RTL và kiểm tra timing.

## Vì sao có bộ tài liệu này

Mình mới bắt đầu học phần cứng nhúng và SoPC, nên lập repo này để gom những tài liệu mình định đọc vào một chỗ. Mình chọn một số tài liệu từ kho Minh Ú và thêm datasheet, hướng dẫn của hãng cho những phần mình muốn thực hành.

## Ai có thể tiếp cận

Repo công khai. Ai cũng có thể đọc README và mở các liên kết từ đây mà không cần đăng nhập GitHub. Danh mục dành cho sinh viên điện tử, người tự học phần cứng nhúng và người mới làm quen với FPGA hoặc SoPC.

## Bắt đầu với bo EP4CE15F17C8N

Bo thực hành sử dụng Altera Cyclone IV E, mã chip EP4CE15F17C8N. Bố trí linh kiện tương đồng với core board Heijin DB4CE15; phiên bản PCB cụ thể vẫn cần đối chiếu trước khi nạp.

| Thông số | Giá trị |
| --- | --- |
| Device trong Quartus | EP4CE15F17C8 |
| Package | FBGA 256 chân (F17) |
| Logic elements | 15.408 |
| RAM nội bộ | 504 Kbit |
| Bộ nhân 18 × 18 bit | 56 |
| PLL | 4 |
| Toolchain thực hành | Quartus Prime Lite 25.1std + Questa Starter FPGA Edition 2025.2 |

- [Giới thiệu core board Heijin Cyclone IV](https://www.cnblogs.com/kingst/archive/2011/12/05/2277288.html)
- [Sơ đồ nguyên lý tham khảo DB4CE15, phiên bản 3.0](https://www.scribd.com/document/699430135/FPGA-%E9%BB%91%E9%87%91%E5%BC%80%E5%8F%91%E6%9D%BF%E6%A0%B8%E5%BF%83%E6%9D%BF)
- [Cyclone IV Device Handbook — tài nguyên và kiến trúc](https://docs.altera.com/api/khub/documents/WUnE5wNXdXB09oRM~1MRpw/content)

### Đối chiếu chân bo trước khi nạp

Bảng sau là **tham khảo từ sơ đồ DB4CE15**, chưa xác nhận bằng kiểm tra thực tế trên PCB. Không dùng nguyên file gán chân của bo EP4CE6 Type-C.

| Tín hiệu | Chân FPGA tham khảo | Ghi chú |
| --- | --- | --- |
| CLK_50M | R9 | Clock 50 MHz |
| RESET | M1 | Reset tích cực mức thấp theo sơ đồ tham khảo |
| LED0 | J1 | Kiểm tra cực tính LED |
| LED1 | J2 | Kiểm tra cực tính LED |
| LED2 | K1 | Kiểm tra cực tính LED |
| LED3 | K2 | Kiểm tra cực tính LED |

Xác nhận phiên bản bo, nguồn cấp, VCCIO, đường clock, cực tính LED và cổng JTAG trước khi áp dụng pin assignment. Đặt các chân chưa sử dụng ở trạng thái input tri-stated khi phù hợp. Thực hành với file .sof qua JTAG trước; chỉ lập trình Flash khi đã xác định đúng chip và phương thức cấu hình.

## Tài liệu chọn từ repo Minh Ú

17 tài liệu tham khảo được dẫn về từng tệp trong kho do Phùng Quang Minh (Minh Ú) tổng hợp. [Kho tài liệu gốc của Minh Ú](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents)

### Cảm ơn và ủng hộ Minh Ú

Cảm ơn anh Minh Ú (Phùng Quang Minh) đã dành thời gian biên soạn, tổng hợp và chia sẻ tài liệu. Kho của anh giúp mình có chỗ để bắt đầu tìm hiểu.

Nếu thấy tài liệu hữu ích, bạn có thể bấm **Star** trên GitHub để ủng hộ anh. [Repo gốc của Minh Ú](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents)

### Analog và ADC

- [Data Conversion Handbook](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Dien_Tu_Tuong_Tu/CMOS_OPAMP/_data-conversion-handbook.pdf)
- [Microelectronic Circuits](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Dien_Tu_Can_Ban/_Microelectronics_circuits.pdf)
- [Op Amps for Everyone](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Dien_Tu_Tuong_Tu/CMOS_OPAMP/_op-amp-for-everyone.pdf)

### Nguồn, clock và reset

- [Fundamentals of Power Electronics](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Dien_Tu_Tuong_Tu/Power_Electronics/_Fundamentals%20of%20Power%20Electronics.pdf)
- [LDO](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Dien_Tu_Tuong_Tu/Power_Electronics/_LDO.pdf)
- [Signal and Power Integrity – Simplified, 3rd Edition](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Dien_Tu_Can_Ban/_Signal-and-Power-Integrity-Simplified-3rd-Edition.pdf)

### Vi điều khiển và firmware

- [Embedded C Programming and the Atmel AVR](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Firmware_and_Scripting/C/_Embedded%20C%20Programming%20and%20the%20Atmel%20AVR.pdf)
- [I²C](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/MCTP_SMBus_I2C_CRC/_I2C.pdf)
- [Making Embedded Systems](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Firmware_and_Scripting/C/_Making%20Embedded%20Systems.pdf)

### RTL, mô phỏng và timing

- [Clock Domain Crossing Techniques](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/RTL_DE__Testbench_DV/RTL_for_synthesis/_Clock_Domain_Crossing_Techniques.pdf)
- [Static Timing Analysis](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Synthesis_STA_PD/_STA.pdf)
- [SystemVerilog for Verification](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/RTL_DE__Testbench_DV/DV/Starter/_SystemVerilog%20for%20Verification.pdf)
- [Verilog Digital System Design](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/RTL_DE__Testbench_DV/RTL_for_synthesis/_VerilogDigitalSystemDesign.pdf)

### Vi xử lý và SoPC

- [AMBA APB Architecture Specification](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/AMBA_protocols/_apb_architecture_spec.pdf)
- [AMBA AXI Protocol Specification](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/AMBA_protocols/_axi_protocol_spec.pdf)
- [Computer Organization and Embedded Systems, 6th Edition](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/Arch_and_uArch/_Computer-Organization-and-Embedded-Systems-6th.pdf)
- [Principles of Verifiable RTL Design](https://github.com/Quang-Minh-Phung/DienTu_TKVM_Documents/blob/b29bf44fb607a2eab8f60f4a9b3b039733a31a02/Tai_Lieu_Tham_Khao/RTL_DE__Testbench_DV/RTL_for_synthesis/_Principles_of_Verifiable_RTL_Design.pdf)

## Tài liệu kỹ thuật bổ sung

### Thiết kế phần cứng STM32G0

- [ST AN5096 – Thiết kế phần cứng STM32G0](https://www.st.com/resource/en/application_note/an5096-getting-started-with-stm32g0-series-hardware-development-stmicroelectronics.pdf)
- [ST STM32G0B1 – Datasheet](https://www.st.com/resource/en/datasheet/stm32g0b1cb.pdf)
- [ST RM0444 – Thanh ghi và ngoại vi STM32G0x1](https://www.st.com/resource/en/reference_manual/rm0444-stm32g0x1-advanced-armbased-32-bit-mcus-stmicroelectronics.pdf)

### Đưa RTL lên FPGA

- [Quartus Prime Standard – Getting Started](https://docs.altera.com/r/docs/683068/current)
- [Quartus Prime Standard – Timing Analyzer](https://docs.altera.com/api/khub/maps/hXL9Z89oeO6ylaFbZarl9A/attachments/QyP03HI1gcWYZVU2aCyUtA-hXL9Z89oeO6ylaFbZarl9A/content?download=true&locationValue=reader)
- [Quartus Prime Standard – Debug Tools và Signal Tap](https://docs.altera.com/r/docs/683552/current)
- [Quartus Prime Standard/Lite 25.1std – Release Notes](https://docs.altera.com/r/docs/683593/25.1std/quartus-prime-standard-and-lite-editions-version-25.1std-software-and-device-support-release-notes/new-features-and-enhancements)
- [Questa – Altera FPGA Edition và Starter Edition](https://www.altera.com/products/software-tools/quartus-prime/questa)
- [Tài liệu, hỗ trợ và license Questa](https://www.altera.com/developers/software/modelsim)
- [Altera Self-Service Licensing Center](https://www.altera.com/sslc)

Questa Starter cần license miễn phí riêng. Với Questa 2025.2, cấu hình biến môi trường SALT_LICENSE_SERVER trỏ đến file license tại vị trí người dùng có quyền đọc. Không đưa file license, thông tin máy hoặc khóa cấp phép lên GitHub.

### EP4CE15 và Cyclone IV

- [Cyclone IV FPGA Product Table](https://docs.altera.com/api/khub/documents/MyZkIjsVBjCUCNhGUQeMWQ/content)
- [Cyclone IV Device Datasheet](https://docs.altera.com/api/khub/documents/TI9w47~717aTVZL8JYtv5Q/content)
- [Cyclone IV Device Handbook, Volume 1](https://docs.altera.com/api/khub/documents/3srzmTgxxMHVsaxzQUGqXg/content)
- [EP4CE15 Pin Information – PDF (tra cột F256/U256/M256)](https://docs.altera.com/api/khub/documents/IvTSsJpWk0GBt5FsP82~EA/content)
- [FPGA Pin-Out Files – chọn EP4CE15 để tải PDF/XLS](https://www.altera.com/developers/device-resources/pinouts)
- [Cyclone IV Pin Connection Guidelines](https://docs.altera.com/api/khub/documents/vXvSl9BlOsGmN_9HYOW1oA/content)
- [Altera AN 592 – Cyclone IV Design Guidelines](https://docs.altera.com/v/u/docs/654795/an-592-cyclone-iv-design-guidelines)
- [Cyclone IV Errata](https://docs.altera.com/api/khub/documents/OcPdsNJq~_KoE_H4BY1Gvg/content)

### SoPC và firmware

- [Altera AN 985 – Nios V Processor Tutorial (Platform Designer, BSP và firmware)](https://docs.altera.com/r/docs/784468/current)
- [Nios V Embedded Processor Design Handbook](https://docs.altera.com/r/docs/726952/current)
- [Avalon Interface Specifications](https://docs.altera.com/r/docs/683091/current)
- [Altera AN 980 – hỗ trợ Nios V theo dòng FPGA và bản Quartus](https://docs.altera.com/r/docs/778829/current)
- [Nios V Processor Licensing – license IP miễn phí](https://docs.altera.com/r/docs/726952/25.1/nios-v-embedded-processor-design-handbook/nios-v-processor-licensing)
- [Quartus 25.1std – Removed Features and Functions](https://docs.altera.com/r/docs/683593/25.1std/quartus-prime-standard-and-lite-editions-version-25.1std-software-and-device-support-release-notes/removed-features-and-functions)

Ưu tiên Nios V/c hoặc V/m với RAM nội bộ, PIO, Timer và JTAG UART. Cyclone IV E có trong bảng hỗ trợ Nios V của Quartus Standard; cần kiểm tra IP Catalog, license IP riêng và kết quả Fitter trên bản Lite 25.1 đang dùng. Nios II đã bị loại khỏi bộ Quartus Standard từ 24.1std, nên tài liệu Nios II cũ chỉ dùng để tham khảo lịch sử hoặc chuyển đổi. Với 25.1std, khi cần tích hợp hệ thống Platform Designer, dùng tệp .qip được sinh ra thay cho việc thêm trực tiếp .qsys; xem [lưu ý từ Altera Community](https://community.altera.com/discussions/quartus-prime/nios-v-sysnthesis-fails-with-quartus-25-1-lite/337686).

### Nạp FPGA

- [USB-Blaster – Hướng dẫn cáp nạp](https://docs.altera.com/r/docs/683076/current)
- [Altera AN 370 – Serial Flash Loader](https://docs.altera.com/r/docs/683299/current)

### Lộ trình thực hành đề xuất

| Giai đoạn | Bài thực hành |
| --- | --- |
| RTL cơ bản | LED blink, counter, LED chạy, nút nhấn và chống dội |
| RTL ngoại vi | PWM, UART, SPI, I²C, FSM, FIFO |
| Kiểm chứng | Testbench, Questa waveform, SDC 50 MHz, Timing Analyzer, Signal Tap |
| SoPC | Avalon-MM, Platform Designer, Nios V, on-chip RAM, PIO và JTAG UART |
| Firmware | BSP, chương trình C, GPIO, Timer và interrupt |
| Ngoại vi bộ nhớ | SDRAM/SRAM ngoài sau khi xác nhận IC và sơ đồ chân thực tế |

Mỗi bài nên lưu RTL, testbench, pin assignment đã xác minh và constraint timing; mô phỏng trước, tổng hợp và kiểm tra timing sau, cuối cùng mới nạp lên board.
