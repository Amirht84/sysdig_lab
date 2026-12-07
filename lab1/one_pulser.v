module one_pulser (
    input clk,
    input send,
    input rst,
    output valid
);

    reg [1:0] state;
    reg [1:0] nextState;

    localparam IDLE = 2'b00;
    localparam HIGH = 2'b01;
    localparam LOW = 2'b10;

    always @(posedge clk, negedge rst) begin
        if(rst == 1'b0)
            state <= IDLE;
        else
            state <= nextState;
    end

    always @(send, state) begin
        nextState = 2'b00;
        case (state)
            IDLE: nextState = send == 1'b1 ? HIGH : IDLE;
            HIGH: nextState = LOW;
            LOW: nextState = send == 1'b1 ? LOW : IDLE;
        endcase
    end

    assign valid = state == HIGH ? 1 : 0;
endmodule 