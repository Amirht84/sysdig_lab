module tx_controller (clk, rst, valid, cout, shift, cnte, ldC, ldSh, sd);
    input clk;
    input rst;
    input valid;
    input cout;
    output shift;
    output cnte;
    output ldC;
    output ldSh;
    output sd;

    reg [1:0] state;
    reg [1:0] nextState;

    localparam IDLE;
    localparam LOAD;
    localparam SHIFT;

    always @(posedge clk, negedge rst) begin
        if(rst == 1'b0)
            state <= 2'b0;
        else
            state <= nextState;
    end

    always @(valid, cout, state) begin
        nextState = 2'b0;
        case(state)
            IDLE: nextState = valid == 1'b0 : IDLE ? LOAD;
            LOAD: nextState = SHIFT;
            SHIFT: nextState = cout == 1'b0 : SHIFT ? IDLE;
        endcase
    end

    assign sd = state == SHIFT ? 1'b1 : 1'b0;
    assign shift = state == SHIFT ? 1'b1 : 1'b0;
    assign cnte = state == SHIFT ? 1'b1 : 1'b0;
    assign ldC = state == LOAD ? 1'b1 : 1'b0;
    assign ldSh = state == LOAD ? 1'b1 : 1'b0;
endmodule