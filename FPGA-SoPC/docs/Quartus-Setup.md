# Quartus Prime Lite 25.1
1. Cài Quartus Lite và Cyclone IV device support; kiểm tra EP4CE15F17C8 trong Device selector (N là mã đặt hàng, không nhập N trong Quartus).
2. Mở file project.qpf ở Lab 01–05. Synthesis top: top. File QSF dùng pin_assignments.tcl dùng chung; SDC 20 ns.
3. Processing → Start Compilation. Kiểm tra Fitter và Timing Analyzer; kiểm tra Pin Planner, không được có pin tự gán ngoài các port đã định.
4. File nạp: output_files/project.sof. Xem [JTAG](JTAG-Programming.md).
5. Nếu dùng CLI, cd vào thư mục lab, chạy quartus_sh --flow compile project. Không chạy từ thư mục khác.

Lab 06–10 chưa có pin project phần cứng hoàn chỉnh; xem README riêng.
