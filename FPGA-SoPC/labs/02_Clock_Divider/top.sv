module top #(parameter integer N=12_500_000)(input logic clk,reset_n,output logic [3:0] led);
 logic run; reset_sync rs(clk,reset_n,run);
 integer count; wire tick=(count==N-1);
 always_ff @(posedge clk) if(!run) begin count<=0; led<=0; end
 else begin count<=tick?0:count+1; if(tick) led[1]<=~led[1]; end
endmodule
