onerror {quit -code 1}
vlib work
vlog -sv rtl.sv tb.sv
vsim -onfinish stop work.tb
run -all
quit -code 0
