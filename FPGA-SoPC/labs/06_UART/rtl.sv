module uart_tx #(parameter integer CLKS=434)(input logic clk,reset_n,start,input logic [7:0] data,output logic tx,busy);
 logic [9:0] frame; integer ticks,index;
 always_ff @(posedge clk) begin
  if(!reset_n) begin tx<=1;busy<=0;frame<=10'h3ff;ticks<=0;index<=0;end
  else if(!busy) begin
   tx<=1;
   if(start) begin frame<={1'b1,data,1'b0};tx<=0;busy<=1;ticks<=0;index<=0;end
  end else if(ticks==CLKS-1) begin
   ticks<=0;
   if(index==9) begin busy<=0;tx<=1;end
   else begin index<=index+1;tx<=frame[index+1];end
  end else ticks<=ticks+1;
 end
endmodule
