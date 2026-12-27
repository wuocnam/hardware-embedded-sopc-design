# Pin locations derived from DB4CE15 schematic and both vendor Tcl files.
set_location_assignment PIN_R9 -to clk
set_location_assignment PIN_M1 -to reset_n
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to clk
set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to reset_n
foreach {bit pin} {0 J1 1 J2 2 K1 3 K2} {
    set_location_assignment PIN_$pin -to [format {led[%d]} $bit]
    set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to [format {led[%d]} $bit]
}
set_global_assignment -name RESERVE_ALL_UNUSED_PINS "AS INPUT TRI-STATED"
