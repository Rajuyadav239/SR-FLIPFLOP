class transaction;
    rand bit s,r;
    bit clk,reset,q,qn;

    function void display(input string msg);
        $display("%s,s=%b,r=%b,q=%b,qn=%b",msg,s,r,q,qn);
    endfunction

endclass
