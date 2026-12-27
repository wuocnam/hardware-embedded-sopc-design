module top #(parameter integer N=50_000)(input logic clk,reset_n,output logic [3:0] led);
 logic run; reset_sync rs(clk,reset_n,run); integer count;
 always_ff @(posedge clk) if(!run) count<=0; else count<=(count==N-1)?0:count+1;
 always_comb begin
  led[0]=run && count<N/4; led[1]=run && count<N/2;
  led[2]=run && count<(3*N)/4; led[3]=run;
 end
endmodule
