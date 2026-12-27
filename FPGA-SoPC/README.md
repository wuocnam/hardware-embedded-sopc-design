# FPGA / SoPC — Cyclone IV DB4CE15
Lộ trình thực hành cho **EP4CE15F17C8N** (board lõi đen và module nguồn xanh của người học).
- [Board và nguồn](board/EP4CE15F17C8N/README.md) · [Pinout](board/EP4CE15F17C8N/PINOUT.md)
- [Quartus](docs/Quartus-Setup.md) · [Questa](docs/Questa-Setup.md) · [JTAG](docs/JTAG-Programming.md) · [Platform Designer](docs/Platform-Designer.md) · [Tài liệu gốc và tools cũ](docs/References.md)

| Lab | Nội dung | Phạm vi |
|---|---|---|
| [01](labs/01_LED_Blink/) | LED nhấp nháy 1 Hz | Board |
| [02](labs/02_Clock_Divider/) | Clock enable | Board |
| [03](labs/03_Counter/) | Đếm nhị phân 4 bit | Board |
| [04](labs/04_PWM/) | Điều chế độ sáng LED | Board |
| [05](labs/05_FSM/) | LED chạy tuần tự | Board |
| [06](labs/06_UART/) | UART TX 8N1 | Mô phỏng trước |
| [07](labs/07_SPI/) | SPI mode 0 | Mô phỏng trước |
| [08](labs/08_I2C/) | I2C open-drain, START/STOP/ACK | Mô phỏng trước |
| [09](labs/09_SDRAM/) | Trình tự lệnh SDRAM | Mô phỏng minh họa, chưa phải controller |
| [10](labs/10_SoPC/) | Avalon-MM LED register | Mô phỏng + tích hợp Platform Designer |

Lab 01–05 có project Quartus, RTL, testbench. Lab 06–10 có RTL/testbench riêng; không cấp pin tùy tiện cho ngoại vi chưa xác minh. Mỗi bài xem README riêng. Tất cả mã bài tập được viết mới; không phát hành lại bộ tài liệu thương mại hay file cấp phép.
