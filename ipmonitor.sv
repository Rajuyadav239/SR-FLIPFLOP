class ipmonitor;

    transaction trans;
    mailbox ipm2scb;
    virtual intf vif;

    function new(mailbox ipm2scb,virtual intf vif);

        this.ipm2scb=ipm2scb;
        this.vif=vif;

    endfunction

    task main();

    trans=new();
    wait(vif.reset);

    forever begin

    
        @(posedge vif.clk)

        trans.s=vif.s;
        trans.r=vif.r;
        bfm();
        ipm2scb.put(trans);
        trans.display("ipm");

    end
    endtask

    task bfm();

     if(vif.reset)
        trans.q<=1'b0;
       
    else if(vif.s && vif.r)
        trans.q<=1'bx;

        else if(vif.s && !vif.r)
            trans.q<=1'b1;

        else if(!vif.s && vif.r)
            trans.q<=1'b0;

   // end


    endtask

endclass
