module i2c_byte #(parameter integer DIV=125)(input logic clk,reset_n,start,input logic [7:0] data,inout wire sda,scl,output logic busy,ack);
 logic sd_low,sc_low; assign sda=sd_low?1'b0:1'bz; assign scl=sc_low?1'b0:1'bz;
 integer ticks,bit_index;logic [7:0] hold;
 typedef enum logic [3:0] {IDLE,START,LOWBIT,HIGHBIT,ACKLOW,ACKHIGH,STOPLOW,STOPHIGH,STOPREL,STOPRISE,STOPDONE} st;
 st state;
 always_ff @(posedge clk) begin
  if(!reset_n) begin state<=IDLE;ticks<=0;bit_index<=0;hold<=0;sd_low<=0;sc_low<=0;busy<=0;ack<=0;end
  else if(state==IDLE) begin
   if(start) begin hold<=data;busy<=1;ack<=0;sd_low<=1;ticks<=0;bit_index<=7;state<=START;end
  end else if(ticks==DIV-1) begin
   ticks<=0;
   case(state)
    START: begin sc_low<=1; state<=LOWBIT;end
    LOWBIT: begin sd_low<=!hold[bit_index]; state<=HIGHBIT;end
    HIGHBIT: begin sc_low<=0; state<=ACKLOW;end
    ACKLOW: begin sc_low<=1;
     if(bit_index==0) state<=ACKHIGH; else begin bit_index<=bit_index-1;state<=LOWBIT;end
    end
    ACKHIGH: begin sd_low<=0;state<=STOPLOW;end
    STOPLOW: begin sc_low<=0;state<=STOPHIGH;end
    STOPHIGH: begin ack<=!sda;sc_low<=1;state<=STOPREL;end
    STOPREL: begin sd_low<=1;state<=STOPRISE;end
    STOPRISE: begin sc_low<=0;state<=STOPDONE;end
    STOPDONE: begin sd_low<=0;busy<=0;state<=IDLE;end
    default:state<=IDLE;
   endcase
  end else ticks<=ticks+1;
 end
endmodule
