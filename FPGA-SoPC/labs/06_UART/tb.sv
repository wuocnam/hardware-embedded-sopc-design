`timescale 1ns/1ps
module tb; logic clk=0,reset_n=0,start=0;logic [7:0] data=8'ha5;wire tx,busy;
 always #5 clk=~clk; uart_tx #(.CLKS(4)) dut(.*);
 initial begin repeat(2) @(negedge clk); reset_n=1; start=1; @(negedge clk);start=0;
  if(tx!==0||!busy) $fatal(1,"start");
  for(integer i=0;i<8;i++) begin repeat(4) @(negedge clk); if(tx!==data[i]) $fatal(1,"data"); end
  repeat(4) @(negedge clk);if(tx!==1||!busy) $fatal(1,"stop");
  repeat(4) @(negedge clk);if(busy||tx!==1) $fatal(1,"idle");
  $display("PASS UART");$finish;end
 initial #10000 $fatal(1,"timeout");
endmodule
