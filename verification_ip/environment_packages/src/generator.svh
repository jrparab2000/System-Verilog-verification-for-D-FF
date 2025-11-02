class generator;
    transaction tr;
    mailbox #(transaction) mbx;
    mailbox #(transaction) mbx_sb;
    event scorenext;
    event done;
    int run_for;

    function new(mailbox #(transaction) mbx, mailbox #(transaction) mbx_sb, int run_for);
        this.mbx = mbx;
        this.mbx_sb = mbx_sb;
        this.run_for = run_for;
    endfunction //new()

    virtual task run();
        repeat(run_for) begin
            tr = new();
            assert(tr.randomize()) else $error("[GEN] : randomization error occured");
            mbx.put(tr);
            mbx_sb.put(tr);
            tr.display("GEN");
            @(scorenext);
        end
        ->done;
    endtask
endclass //generator