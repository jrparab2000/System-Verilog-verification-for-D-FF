class transaction;
    rand bit din;
    bit dout;

    function transaction copy();
        transaction copy_t = new();
        copy_t.din = this.din;
        copy_t.dout = this.dout;
        return copy_t;
    endfunction

    function string convert2string(string call_from);
        return $sformatf("[%s] | DIN = %0b | DOUT = %0b",call_from,din,dout);
    endfunction

    function void display(string call_from);
        $display(convert2string(call_from));
    endfunction
endclass //transaction