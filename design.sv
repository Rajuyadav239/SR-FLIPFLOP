module sr_f(s,r,clk,reset,q,qn);

    input logic s,r,reset,clk;
    output logic q;
    output logic qn;

    always@(posedge clk) begin
    if(!reset) begin
        q<=1'b0;
        end
       
    else if(s && r) begin
        q<=1'bx;
        end

        else if(s && !r)begin
            q<=1'b1;
            end

         else if(!s && r)begin
            q<=1'b0;
            end

    end

    assign qn=~q;


endmodule
