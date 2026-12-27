# Nạp JTAG
1. Tắt nguồn, cắm USB-Blaster đúng đầu JTAG 10 pin (không nhầm AS); kiểm tra chiều pin 1.
2. Cấp nguồn core 5 V đúng jack/cực tính; bật công tắc. Module xanh 24 V không cấp vào jack core.
3. Quartus → Tools → Programmer → Hardware Setup → chọn USB-Blaster. Nếu Windows chưa nhận, cài driver chính hãng trong thư mục quartus/drivers.
4. Mode JTAG → Auto Detect; xác nhận EP4CE15. Add File → output_files/project.sof → Program/Configure → Start.
5. Kiểm tra Progress 100% và LED. Nếu không nhận, kiểm tra nguồn, cáp, driver, header và chiều cắm.
SOF là cấu hình volatile, mất khi tắt nguồn. AS/EPCS là thao tác khác, không ghi flash trong bài đầu. Không cắm rút cáp khi cấp nguồn.
