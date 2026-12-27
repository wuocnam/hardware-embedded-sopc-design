`timescale 1ns/1ps
module tb;
 logic clk=0, reset_n=0; wire [3:0] led;
 always #10 clk=~clk;
 top #(.N(4)) dut(.*);
 initial begin
 repeat(3) @(negedge clk); reset_n=1;
 repeat(2) @(negedge clk); // synchronized release
 repeat(4) @(negedge clk); if(led!==2) $fatal(1,"enable"); repeat(4) @(negedge clk); if(led!==0) $fatal(1,"period");
 $display("PASS 02_Clock_Divider"); $finish;
 end
 initial #100000 $fatal(1,"timeout");
endmodule
