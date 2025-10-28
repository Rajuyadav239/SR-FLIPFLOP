class opmonitor;

    transaction trans;
    mailbox opm2scb;
    virtual intf vif;

    function new(mailbox opm2scb,virtual intf vif);

        this.opm2scb=opm2scb;
        this.vif=vif;

    endfunction

    task main();

    trans=new();
      wait(vif.reset)


    forever begin

      
     wait(vif.reset)
        @(posedge vif.clk)

        trans.q=vif.q;
              
        opm2scb.put(trans);
      trans.display("opm");

    end
    endtask

   
endclass
