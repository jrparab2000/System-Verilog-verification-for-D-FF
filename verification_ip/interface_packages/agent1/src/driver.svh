class driver;
    mailbox #(transaction) mbx;
    transaction tr;
    virtual dff_if vif;

    function new(mailbox #(transaction) mbx, virtual dff_if vif);
        this.mbx = mbx;
        this.vif = vif;
    endfunction //new()

    virtual task run();
    $display("[DRV] Running");
        forever begin
            mbx.get(tr);
            vif.din <= tr.din;
            $display("writen to dut");
            @(posedge vif.clk)
            vif.din <= tr.din;
            tr.dout = vif.dout;
            @(posedge vif.clk)
            tr.display("DRV");
        end
    endtask
endclass //driver