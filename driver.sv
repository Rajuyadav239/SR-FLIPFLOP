class driver;

    transaction trans;
    mailbox gen2drv;
    virtual intf vif;

    function new(mailbox gen2drv,virtual intf vif);

        this.gen2drv=gen2drv;
        this.vif=vif;

    endfunction

    task main();

    trans=new();
      wait(vif.reset);
    forever begin

        gen2drv.get(trans);

        @(posedge vif.clk)

        vif.s<=trans.s;
        vif.r<=trans.r;
    trans.display("drv");
    end
    endtask
endclass
