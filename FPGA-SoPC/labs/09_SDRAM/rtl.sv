module init_demo #(parameter integer WAIT_CYCLES=10000, GAP=8)(input logic clk,reset_n, output logic [2:0] cmd,output logic [12:0] addr,output logic done);
 // cmd = {RAS#,CAS#,WE#}; NOP=111, PRE=010, REF=001, MRS=000.
 integer ticks,step;
 always_ff @(posedge clk) begin
  if(!reset_n) begin ticks<=0;step<=0;cmd<=3'b111;addr<=0;done<=0;end
  else begin
   cmd<=3'b111;
   if(!done) begin
    if(ticks==((step==0)?WAIT_CYCLES-1:GAP-1)) begin
     ticks<=0;step<=step+1;
     case(step)
      0:begin cmd<=3'b010;addr<=13'h400;end
      1,2:begin cmd<=3'b001;addr<=0;end
      3:begin cmd<=3'b000;addr<=13'h030;end
      4:done<=1;
      default:done<=1;
     endcase
    end else ticks<=ticks+1;
   end
  end
 end
endmodule
