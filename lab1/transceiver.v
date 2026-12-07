module transceiver (clk, rst, valid, data, ser);
    input clk;
    input rst;
    input valid;
    input [7:0] data;
    output ser;

    wire cnte, ldC, shift, ldSh, sd;
    wire cout;
    wire shOut, initSer;
    wire [3:0] counterData;
    wire [9:0] shifterData;
    assign counterData = 4'b0110; // start from 6 to 16, so 10 count
    assign shifterData = {1'b1, data, 1'b0};
    assign initSer = 1'b1;

    counter_data COUNTER(
        .clk(clk),
        .rst(rst),
        .cnte(cnte),
        .ldC(ldC),
        .data(counterData),
        .count(cout)
    );
    shift_reg SHIFT_REG(
        .clk(clk),
        .rst(rst),
        .shift(shift),
        .load(ldSh),
        .data(shifterData),
        .out(shOut)
    );
    tx_controller TX_CONTROLLER(
        .clk(clk),
        .rst(rst),
        .valid(valid),
        .cout(cout),
        .shift(shift),
        .cnte(cnte),
        .ldC(ldC),
        .ldSh(ldSh),
        .sd(sd)
    );
    
    mux MUX(.a(initSer), .b(shOut), .sel(sd), .y(ser));

endmodule