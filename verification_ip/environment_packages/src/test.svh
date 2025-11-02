class test;
    environment env;
    generator gen;
    event next;
    function new(mailbox #(transaction) mbx, mailbox #(transaction) mbx_sb, mailbox #(transaction) mbx_moni, virtual dff_if vif, int num_count);
        env = new(mbx,mbx_sb, mbx_moni, vif);
        $display("[TEST] environment created");
        gen = new(mbx,mbx_sb, num_count);
        $display("[TEST] generator created");
        gen.scorenext = next;
        env.scrb1.scorenext = next;
    endfunction

    virtual task run();
        fork
            env.run();
            gen.run();
        join
    endtask

endclass