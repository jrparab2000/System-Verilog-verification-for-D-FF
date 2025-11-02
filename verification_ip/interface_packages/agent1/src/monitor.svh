class monitor;
    mailbox #(transaction) mbx_sb;
    transaction tr;
    virtual dff_if vif;

    function new(mailbox #(transaction) mbx_sb, virtual dff_if vif);
        this.mbx_sb = mbx_sb;
        this.vif = vif;
    endfunction //new()

    virtual task run();
        $display("[Moni] Running");
        forever begin
            tr = new();
            wait(vif.rst)
            repeat(2) @(posedge vif.clk)
            tr.dout = vif.dout;
            mbx_sb.put(tr);
            tr.display("MONI");
        end
    endtask
endclass //monitor