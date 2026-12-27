`timescale 1ns/1ps
module tb; logic clk=0,reset_n=0,start=0;logic [7:0] data=8'hA6;tri1 sda,scl;wire busy,ack;logic slave_low=0;assign sda=slave_low?1'b0:1'bz;
 always #5 clk=~clk; i2c_byte #(.DIV(3)) dut(.*);
 integer bits=0;logic [7:0] got=0;
 always @(posedge scl) if(busy && bits<8) begin got={got[6:0],sda};bits++;end
 initial begin repeat(2) @(negedge clk);reset_n=1; start=1;@(negedge clk);start=0;
  wait(bits==8);@(negedge scl); slave_low=1;@(posedge scl);@(negedge scl);slave_low=0;
  wait(!busy); @(negedge clk);if(!ack||got!==data||sda!==1||scl!==1) $fatal(1,"I2C");
  $display("PASS I2C");$finish;end
 initial #10000 $fatal(1,"timeout");
endmodule
