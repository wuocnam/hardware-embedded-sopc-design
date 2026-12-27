module top #(parameter integer N=12_500_000)(input logic clk,reset_n,output logic [3:0] led);
 logic run; reset_sync rs(clk,reset_n,run); integer count;
 typedef enum logic [1:0] {S0,S1,S2,S3} state_t; state_t state;
 always_ff @(posedge clk) if(!run) begin state<=S0;count<=0;end
 else if(count==N-1) begin count<=0; case(state)
 S0:state<=S1; S1:state<=S2; S2:state<=S3; default:state<=S0;
 endcase end else count<=count+1;
 assign led=run?(4'b0001<<state):4'b0;
endmodule
