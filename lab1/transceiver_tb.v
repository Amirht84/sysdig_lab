module transceiver_tb ();

    reg clk, rst, valid;
    reg [7:0] data;

    transceiver TEST_MODULE(
        .clk(clk),
        .rst(rst),
        .valid(valid),
        .data(data),
        .ser(ser)
    );

    initial begin
        clk = 1'b1;
        rst = 1'b1;
        valid = 1'b0;
    end

    always #5 clk = ~clk;

    initial begin
        #11;
        rst = 1'b0;

        #10;
        rst = 1'b1;
        vaild = 1'b1;
        data = 8'b10101010;
        #10;
        valid = 1'b0;

        #110;
        valid = 1'b1;
        data = 8'b00110011;
        #10;
        valid = 1'b0;

        #110;
        $finish;
    end

endmodule