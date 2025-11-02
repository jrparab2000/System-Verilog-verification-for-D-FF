module top_tb;
    import agent1_pkg::*;
    import environment_pkg::*;

    logic clk = 0;
    logic rst = 0;

    mailbox #(transaction) mbx;
    mailbox #(transaction) mbx_sb;
    mailbox #(transaction) mbx_moni;
    int count  = 100;

    dff_if if_handle(.clk(clk),.rst(rst));

    test test1;

    dff dut(.clk(clk), .rst(rst), .din(if_handle.din), .dout(if_handle.dout));

    always #5 clk= ~clk;

    initial begin
        rst = 1'b0;
        #113
        rst = 1'b1;
    end

    initial begin
        mbx = new(10);
        mbx_sb = new(10);
        mbx_moni = new(10);
        test1 = new(mbx,mbx_sb, mbx_moni, if_handle,count);
        wait(rst);
        test1.run();
    end

    initial begin
        wait(rst);
        wait(test1.gen.done.triggered)
        $finish;
    end

    initial begin
        #(100000000)
        $fatal("ran till max limit set issue found");
        $finish;
    end
endmodule