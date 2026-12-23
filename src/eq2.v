// 2-bit equality comparator used by the 4-bit comparator.
module eq2 (
    input  wire [1:0] a,
    input  wire [1:0] b,
    output wire       eqb
);
    assign eqb = (a == b);
endmodule
