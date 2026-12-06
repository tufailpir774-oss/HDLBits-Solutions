module top_module (
    input in1,
    input in2,
    input in3,
    output out
);
    wire xnorout;
    assign xnorout = ~(in1 ^ in2);
    assign out = xnorout ^ in3;
endmodule
