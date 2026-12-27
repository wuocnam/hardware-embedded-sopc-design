`timescale 1ns/1ps
module tb;
 logic clk=0, reset_n=0; wire [3:0] led;
 always #10 clk=~clk;
 top #(.N(4)) dut(.*);
 initial begin
 repeat(3) @(negedge clk); reset_n=1;
 repeat(2) @(negedge clk); // synchronized release
 if(led!==1) $fatal(1,"initial"); for(integer i=1;i<=4;i++) begin repeat(4) @(negedge clk); if(led!==(1<<(i%4))) $fatal(1,"state"); end
 $display("PASS 05_FSM"); $finish;
 end
 initial #100000 $fatal(1,"timeout");
endmodule
