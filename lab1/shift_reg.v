module shift_reg (clk, rst, shift, load, data, out);
    input clk;
    input rst;
    input shift;
    input load;
    input [9:0] data;
    output out;

    reg [9:0] Q;
    reg [9:0] nextQ;

    always @(posedge clk, negedge rst) begin
        if(rst == 1'b0)
            Q <= 10'b0;
        else
            Q <= nextQ;
    end

    always @(Q, shift, load, data) begin
        nextQ = 10'b0;
        if(load)
            nextQ = data;
        else if(shift)
            nextQ = Q >> 1;
        else
            nextQ = Q;
    end

    assign out = Q[0];
endmodule