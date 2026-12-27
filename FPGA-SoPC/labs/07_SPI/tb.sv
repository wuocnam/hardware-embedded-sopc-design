`timescale 1ns/1ps
module tb; logic clk=0,reset_n=0,start=0;logic [7:0] data=8'h96;wire mosi,sck,cs_n,busy;wire [7:0] rx;wire miso=mosi;
 always #5 clk=~clk; spi_master #(.HALF(3)) dut(.*);
 integer edges=0; always @(posedge sck) if(!cs_n) edges++;
 initial begin repeat(2) @(negedge clk);reset_n=1;start=1;@(negedge clk);start=0;
  wait(!busy); @(negedge clk);if(rx!==data||edges!=8||!cs_n||sck) $fatal(1,"SPI");
  $display("PASS SPI");$finish;end
 initial #10000 $fatal(1,"timeout");
endmodule
