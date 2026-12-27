create_clock -name clk -period 20.000 [get_ports {clk}]
derive_clock_uncertainty
# Human reset input is synchronized internally; LEDs are not a synchronous external bus.
set_false_path -from [get_ports {reset_n}]
set_false_path -to [get_ports {led[*]}]
