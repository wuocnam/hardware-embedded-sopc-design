module spi_master #(parameter integer HALF=25)(input logic clk,reset_n,start,input logic [7:0] data,input logic miso,output logic mosi,sck,cs_n,busy,output logic [7:0] rx);
 logic [7:0] shift; integer ticks,bit_index;
 always_ff @(posedge clk) begin
  if(!reset_n) begin mosi<=0;sck<=0;cs_n<=1;busy<=0;rx<=0;shift<=0;ticks<=0;bit_index<=0;end
  else if(!busy) begin
   if(start) begin shift<=data;mosi<=data[7];cs_n<=0;busy<=1;sck<=0;ticks<=0;bit_index<=7;end
  end else if(ticks==HALF-1) begin
   ticks<=0;
   if(!sck) begin sck<=1;rx<={rx[6:0],miso};end
   else begin sck<=0;
    if(bit_index==0) begin busy<=0;cs_n<=1;end
    else begin bit_index<=bit_index-1;mosi<=shift[bit_index-1];end
   end
  end else ticks<=ticks+1;
 end
endmodule
