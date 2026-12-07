module one_pulser_tb ();
    reg clk, send, rst;
    wire valid;
    one_pulser ONE_PULSER(.clk(clk), .send(send), .rst(rst), .valid(valid));

    initial begin
        clk = 1'b0;
        send = 1'b0;
        rst = 1'b1;

        #9;
        rst = 1'b0;

        #9;
        rst = 1'b1;

        #9;
        send = 1'b1;

        #40;
        send = 1'b0;
    end
    always #5 clk = ~clk;
endmodule