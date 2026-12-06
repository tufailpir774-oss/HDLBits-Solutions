module top_module (
    input x,
    input y,
    output z
);
    wire z1, z2, z3, z4;
    wire or_out, and_out;
    // Two instances of Circuit A
    assign z1 = (x ^ y) & x;
    assign z2 = (x ^ y) & x;
    // Two instances of Circuit B
    assign z3 = ~(x ^ y);
    assign z4 = ~(x ^ y);
    // Combine the outputs
    assign or_out  = z1 | z2;
    assign and_out = z3 & z4;
    // Final XOR gate
    assign z = or_out ^ and_out;
endmodule
