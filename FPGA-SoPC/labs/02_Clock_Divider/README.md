# 02_Clock_Divider
Tạo clock enable mỗi N chu kỳ; LED đảo ở mỗi enable, không tạo clock fabric.

Mở project.qpf, compile, nạp qua JTAG theo [hướng dẫn](../../docs/JTAG-Programming.md). Nhấn RESET để trở về trạng thái đầu. Mô phỏng: `do run.do` trong Questa; N=4 để rút ngắn thời gian, không đổi giá trị mặc định khi nạp.
