interface dff_if(input logic clk, input logic rst);
    logic din;
    logic dout;
    logic clk_i;
    logic rst_i;
    assign clk_i = clk;
    assign rst_i = rst;
endinterface //dff_if(bit clk, bit rst)