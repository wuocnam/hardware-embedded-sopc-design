`timescale 1ns/1ps
module tb;
 logic clk=0, reset_n=0; wire [3:0] led;
 always #10 clk=~clk;
 top #(.N(4)) dut(.*);
 initial begin
 repeat(3) @(negedge clk); reset_n=1;
 repeat(2) @(negedge clk); // synchronized release
 begin integer a,b,c,d; a=0;b=0;c=0;d=0; repeat(4) begin a+=led[0];b+=led[1];c+=led[2];d+=led[3]; @(negedge clk); end if(a!=1||b!=2||c!=3||d!=4) $fatal(1,"duty"); end
 $display("PASS 04_PWM"); $finish;
 end
 initial #100000 $fatal(1,"timeout");
endmodule
