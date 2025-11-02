class environment;
    agent agt1;
    scoreboard scrb1;
    
    function new(mailbox #(transaction) mbx, mailbox #(transaction) mbx_sb, mailbox #(transaction) mbx_moni,virtual dff_if vif);
        agt1 = new(mbx,mbx_moni,vif);
        $display("[env] agent created");
        scrb1 = new(mbx_sb, mbx_moni);
        $display("[env] scoreboard created");    
    endfunction

    virtual task run();
        fork
            agt1.run();
            scrb1.run();
        join
    endtask
endclass