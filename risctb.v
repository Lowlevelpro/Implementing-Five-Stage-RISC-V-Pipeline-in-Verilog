`include "risc.v"

module risctb;
    reg clk,rst;
    top risc_v(.clk(clk),.rst(rst));

    initial begin
        clk=0;
        rst=1;
        #5;
        rst=0;
        #400;
    end

    always #10 clk=~clk;
endmodule