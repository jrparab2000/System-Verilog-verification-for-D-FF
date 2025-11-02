module dff (
    input logic clk,
    input logic rst,
    input logic din,
    output logic dout
);
    always @(posedge clk) begin
        if(rst == 1'b0)
            dout <= 1'b0;
        else
            dout <= din;
    end
endmodule
