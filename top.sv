module top;

    bit clk,reset;
    intf intff(clk,reset);
    test tst(intff);

    sr_f utt(
    .s(intff.s),
    .r(intff.r),
    .clk(clk),
    .reset(reset),
    .q(intff.q),
    .qn(intff.qn)
    );


     always #8 clk=~clk;


    initial begin
        reset=0;
        #5;
        reset=1;
    end
    initial #300 $finish;
endmodule
