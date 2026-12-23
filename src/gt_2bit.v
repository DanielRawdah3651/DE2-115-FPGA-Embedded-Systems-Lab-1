// 2-bit unsigned greater-than comparator.
// a[1:0] is the first value; b[1:0] is the second value.
// The three product terms implement the lab's K-map expression.
module gt_2bit (
    input  wire [1:0] a,
    input  wire [1:0] b,
    output wire       gt
);
    wire sum1, sum2, sum3;

    // a[1]=A, a[0]=B, b[1]=C, b[0]=D
    // gt = A*C' + B*C'*D' + A*B*D'
    assign sum1 = a[0] & ~b[1] & ~b[0];
    assign sum2 = a[1] & a[0] & ~b[0];
    assign sum3 = a[1] & ~b[1];

    assign gt = sum1 | sum2 | sum3;
endmodule
