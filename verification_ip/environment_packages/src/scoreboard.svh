class scoreboard;

    transaction tr_gen;
    transaction tr_moni;
    mailbox #(transaction) from_gen;
    mailbox #(transaction) from_moni;
    event scorenext;

    function new(mailbox #(transaction) from_gen1, mailbox #(transaction) from_moni1);
        this.from_gen = from_gen1;
        this.from_moni = from_moni1;
    endfunction

    virtual task run();
        $display("[SCRB] Running");
        forever begin
            from_gen.get(tr_gen);
            $display("[SCRB] got from generator");
            from_moni.get(tr_moni);
            $display("[SCRB] got from monitor");
            assert(tr_gen.din == tr_moni.dout) else $error("[SCRB] there is issue while matching input and output");
            ->scorenext;
        end
    endtask
endclass //scoreboard
