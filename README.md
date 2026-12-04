# Hardware Embedded and SoPC Design

## Mục tiêu

Giúp người học nối kiến thức về mạch điện và logic số với việc thiết kế phần cứng nhúng và tích hợp hệ thống trên FPGA (SoPC). Tài liệu bao quát từ analog, nguồn và clock đến vi điều khiển, firmware, RTL và kiểm tra timing.

## Vì sao có bộ tài liệu này

Mình mới bắt đầu học phần cứng nhúng và SoPC, nên lập repo này để gom những tài liệu mình định đọc vào một chỗ. Mình chọn một số tài liệu từ kho Minh Ú và thêm datasheet, hướng dẫn của hãng cho những phần mình muốn thực hành.

## Ai có thể tiếp cận

Repo công khai. Ai cũng có thể đọc README và mở các liên kết từ đây mà không cần đăng nhập GitHub. Danh mục dành cho sinh viên điện tử, người tự học phần cứng nhúng và người mới làm quen với FPGA hoặc SoPC.

## Bắt đầu với bo EP4CE6E22C8N Type-C

Xem hình bo, bảng chân, bài mẫu và cách nạp JTAG. Đối chiếu PCB trước khi gán chân. [Hướng dẫn EP4CE6 Type-C của KMUTNB](https://iot-kmutnb.github.io/blogs/fpga/fpga_ep4ce6_board/)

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

### SoPC và firmware

- [Altera AN 985 – Nios V Processor Tutorial](https://docs.altera.com/r/docs/784468/current)
- [Nios V Embedded Processor Design Handbook](https://docs.altera.com/r/docs/726952/current)
- [Avalon Interface Specifications](https://docs.altera.com/r/docs/683091/current)

### EP4CE6 và Cyclone IV

- [Cyclone IV FPGA Product Table](https://docs.altera.com/api/khub/documents/MyZkIjsVBjCUCNhGUQeMWQ/content)
- [Cyclone IV Device Datasheet](https://docs.altera.com/api/khub/documents/TI9w47~717aTVZL8JYtv5Q/content)
- [Cyclone IV Device Handbook, Volume 1](https://docs.altera.com/api/khub/documents/3srzmTgxxMHVsaxzQUGqXg/content)
- [EP4CE6 Pin Information – PDF, tra cột E144](https://docs.altera.com/v/u/docs/655835/pin-information-for-the-cyclone-iv-ep4ce6-device-pdf-format)
- [EP4CE6 Pin Information – Excel, tra cột E144](https://docs.altera.com/v/u/resources/655762/pin-information-for-the-cyclone-iv-ep4ce6-device-xls-format)
- [Cyclone IV Pin Connection Guidelines](https://docs.altera.com/api/khub/documents/vXvSl9BlOsGmN_9HYOW1oA/content)
- [Altera AN 592 – Cyclone IV Design Guidelines](https://docs.altera.com/v/u/docs/654795/an-592-cyclone-iv-design-guidelines)
- [Cyclone IV Errata](https://docs.altera.com/api/khub/documents/OcPdsNJq~_KoE_H4BY1Gvg/content)

### Nạp FPGA và đối chiếu hỗ trợ SoPC

- [USB-Blaster – Hướng dẫn cáp nạp](https://docs.altera.com/r/docs/683076/current)
- [Altera AN 370 – Serial Flash Loader](https://docs.altera.com/r/docs/683299/current)
- [Altera AN 980 – Hỗ trợ Nios V theo dòng FPGA và bản Quartus](https://docs.altera.com/r/docs/778829/current)

### Sơ đồ bo Type-C

- [Sơ đồ nguyên lý bo Type-C mẫu của KMUTNB](https://iot-kmutnb.github.io/blogs/fpga/fpga_ep4ce6_board/schematic.pdf)
