module top #(parameter integer N=25_000_000)(input logic clk,reset_n,output logic [3:0] led);
 logic run; reset_sync rs(clk,reset_n,run);
 integer count;
 always_ff @(posedge clk) if(!run) begin count<=0; led<=0; end
 else if(count==N-1) begin count<=0; led[0]<=~led[0]; end
 else count<=count+1;
endmodule
