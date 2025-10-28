class generator;

    transaction trans;
    mailbox gen2drv;

    function new( mailbox gen2drv);
        this.gen2drv=gen2drv;
    endfunction

    task main();
        trans=new();
        repeat(8) begin
            if(trans.randomize());
            
            gen2drv.put(trans);
            trans.display("gen");
               #9;

        end


    endtask
endclass
