module reset_sync(input logic clk, reset_n, output logic running);
    logic stage;
    always_ff @(posedge clk or negedge reset_n)
        if (!reset_n) begin stage <= 0; running <= 0; end
        else begin stage <= 1; running <= stage; end
endmodule
