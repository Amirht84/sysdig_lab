module counter (clk, rst, cnte, ldC, data, cout);
    input clk;
    input rst;
    input cnte;
    input ldC;
    input [3:0] data;
    output reg cout;

    reg [3:0] Q;
    reg [3:0] nextQ;

    always @(posedge clk, negedge rst) begin
        if(rst == 1'b0)
            Q <= 4'b0;
        else
            Q <= nextQ;
    end

    always @(cnte, ldC, data, Q) begin
        cout = 1'b0;
        nextQ = 4'b0;
        if(ldC)
            nextQ = data;
        else if(cnte)
            {cout, nextQ} = Q + 1'b1;
        else begin 
            {cout, nextQ} = {1'b0, Q};
        end
    end
endmodule