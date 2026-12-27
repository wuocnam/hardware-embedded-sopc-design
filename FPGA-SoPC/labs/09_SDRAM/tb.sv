`timescale 1ns/1ps
module tb; logic clk=0,reset_n=0;wire [2:0] cmd;wire [12:0] addr;wire done;
 always #5 clk=~clk;init_demo #(.WAIT_CYCLES(4),.GAP(3)) dut(.*);
 integer n=0;always @(negedge clk) if(reset_n&&cmd!==3'b111) begin
  case(n) 0:if(cmd!==3'b010||!addr[10]) $fatal(1,"PRE");
  1,2:if(cmd!==3'b001) $fatal(1,"REF");
  3:if(cmd!==3'b000) $fatal(1,"MRS"); default:$fatal(1,"extra");endcase n++;end
 initial begin repeat(2) @(negedge clk);reset_n=1;wait(done);@(negedge clk);if(n!=4) $fatal(1,"commands");
 $display("PASS SDRAM command demo");$finish;end
 initial #10000 $fatal(1,"timeout");
endmodule
