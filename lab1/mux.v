module mux(a, b, sel,y);
    input a;
    input b;
    input sel;
    output y;

    assign y = sel == 1'b0 ? a : b;
endmodule