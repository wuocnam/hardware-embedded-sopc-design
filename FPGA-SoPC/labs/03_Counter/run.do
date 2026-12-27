onerror {quit -code 1}
vlib work
vlog -sv ../../board/EP4CE15F17C8N/reset_sync.sv top.sv tb.sv
vsim -onfinish stop work.tb
run -all
quit -code 0
