class agent;

    driver dr;
    monitor moni;

    function new(mailbox #(transaction) mbx, mailbox #(transaction) mbx_sb, virtual dff_if vif);
        dr = new(mbx, vif);
        $display("[AGN] driver created");
        moni = new(mbx_sb, vif);
        $display("[AGN] monitor created");
    endfunction

    virtual task run();
        $display("[agent] Running");
        fork
            dr.run();
            moni.run();    
        join
    endtask
endclass