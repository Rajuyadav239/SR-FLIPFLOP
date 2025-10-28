class environment;

    generator gen;
    driver drv;
    ipmonitor ipm;
    opmonitor opm;
    scoreboard scb;

    mailbox gen2drv;
    mailbox ipm2scb;
    mailbox opm2scb;
    

    virtual intf vif;
    function new(virtual intf vif);
        this. vif=vif;
    endfunction
     function void build ;
           gen2drv=new();
           ipm2scb=new();
           opm2scb=new();

           gen=new(gen2drv);
           drv=new(gen2drv,vif);
           ipm=new(ipm2scb,vif);
           opm=new(opm2scb,vif);
           scb=new(ipm2scb,opm2scb);




    endfunction

    task run();
       build;
        fork
        gen.main();
        drv.main();
        ipm.main();
        opm.main();
        scb.main();
        join
    endtask
endclass


