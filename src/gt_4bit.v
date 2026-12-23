// 4-bit unsigned greater-than comparator.
// Compare the upper halves first. Compare the lower halves only
// when the upper halves are equal.
module gt_4 (
    input  wire [3:0] input_A,
    input  wire [3:0] input_B,
    output wire       greaterThan
);
    wire upper_gt;
    wire upper_eq;
    wire low_gt;

    gt_2bit gt_2bit_hi_unit (
        .a(input_A[3:2]),
        .b(input_B[3:2]),
        .gt(upper_gt)
    );

    eq2 eq2_unit (
        .a(input_A[3:2]),
        .b(input_B[3:2]),
        .eqb(upper_eq)
    );

    gt_2bit gt_2bit_lo_unit (
        .a(input_A[1:0]),
        .b(input_B[1:0]),
        .gt(low_gt)
    );

    assign greaterThan = upper_gt | (upper_eq & low_gt);
endmodule
