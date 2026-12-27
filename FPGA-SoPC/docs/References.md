# Nguồn tham khảo / bộ tools gốc
Tài liệu gốc CSUN / 日昇テクノロジー (2012), sơ đồ có www.heijin.org. Không phân phối lại manual, file nhị phân hoặc IP bên thứ ba khi chưa có quyền.

| Tệp gốc (giữ riêng trên máy) | Công dụng |
|---|---|
| CycloneII_IV_EP2C8Q208_EP4CE15_Manual.pdf | trang 10–12 cấu hình, trang 80 CLOCK R9, trang 121–124 SoPC PIO LED |
| SCH.zip | DB4CE15.pdf core, DB2C8.pdf board khác, BOTTOM.pdf carrier, FPGA_EXT_II_SCH(CAMERA).pdf kit camera |
| Example.zip | TCL/CycloneIV/osh_new.tcl & osh_old.tcl; project Quartus II, Verilog và SoPC cũ; một số ví dụ không phải Altera |
| DATASHEET.zip | cyclone4-handbook, Avalon, HY57V561620, IS61LV25616, EPCS/M25P64 và linh kiện mở rộng |
| FPGA-guide.zip | HDL, testbench, Nios II, Avalon, SDRAM, FSM |
| Modelsim-beginner.pdf | mô phỏng GUI đời cũ, vẫn hữu ích về nguyên lý |
| Tools/Readme.txt | mục lục bộ kit cũ |
| Tools/bintoc/Bin2C.exe | utility chuyển binary sang C, không cần cho HDL |
| Tools/USB-Debug/CH376-Driver.zip, Host-PG.zip, IDE.zip | bộ CH376/USB debug đời cũ; không phải USB-Blaster driver |
| Tools/uCLinux/nios2gcc.tar.bz2, uClinux-dist-20070130.tar.gz, uClinux-dist-20070130-nios2-02.diff.gz | toolchain/kernel lịch sử Nios II; không dùng làm môi trường hiện đại |

Không chạy các executable legacy chưa kiểm chứng; không giải nén toolchain vào hệ thống hiện hành. Khi học Linux nhúng, dùng VM riêng và chỉ dùng nếu có lý do.
Tài liệu chính thức: https://www.altera.com/ ; https://docs.altera.com/ ; https://licensing.altera.com/sslc .
