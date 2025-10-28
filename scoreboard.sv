class scoreboard;

    transaction t1,t2;
    mailbox ipm2scb;
    mailbox opm2scb;

    function new(mailbox ipm2scb,mailbox opm2scb);
        this.ipm2scb=ipm2scb;
        this.opm2scb=opm2scb;
    endfunction

    task main();
        
        t1=new();
        t2=new();

        forever begin
            ipm2scb.get(t1);
            opm2scb.get(t2);

            if(t1.q==t2.q) begin
                $display("pass");
                end else begin
                $display("fail");
        end
        end
    endtask
    
endclass

