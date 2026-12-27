`timescale 1ns/1ps
module tb;logic clk=0,reset_n=0,address=0,read=0,write=0;logic [31:0] writedata=0;logic [3:0] byteenable=0;wire [31:0] readdata;wire [3:0] led;
 always #5 clk=~clk;led_mm dut(.*);
 initial begin repeat(2) @(negedge clk);reset_n=1;write=1;byteenable=1;writedata=32'hfffffffA;
 @(negedge clk);write=0;read=1;#1;if(led!==10||readdata!==10) $fatal(1,"read back");
 @(negedge clk);write=1;read=0;byteenable=2;writedata=0;@(negedge clk);if(led!==10) $fatal(1,"byte mask");
 address=1;byteenable=1;@(negedge clk);if(led!==10) $fatal(1,"address");
 $display("PASS Avalon-MM LED");$finish;end
 initial #10000 $fatal(1,"timeout");
endmodule
