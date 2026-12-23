// 2-bit unsigned greater-than comparator.
// A and B are compared as unsigned 2-bit values.
module gt_2bit (
    input  wire [1:0] a,
    input  wire [1:0] b,
    output wire       gt
);
    // Equivalent to the Boolean expression derived in the lab:
    // A*~C + B*~C*~D + A*B*~D
    assign gt = (a > b);
endmodule
