module led_mm(input logic clk,reset_n,input logic address,read,write,input logic [31:0] writedata,input logic [3:0] byteenable,output logic [31:0] readdata,output logic [3:0] led);
 always_ff @(posedge clk) if(!reset_n) led<=0;else if(write&&!address&&byteenable[0]) led<=writedata[3:0];
 always_comb readdata=(read&&!address)?{28'b0,led}:32'b0;
endmodule
