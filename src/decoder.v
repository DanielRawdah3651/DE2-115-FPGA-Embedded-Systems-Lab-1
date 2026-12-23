// Active-high 2-to-4 decoder with active-high enable.
// Output ordering follows the lab report: b[0] is selected by a=00
// and b[3] is selected by a=11.
module decoder (
    input  wire [1:0] a,
    input  wire       en,
    output wire [3:0] b
);
    assign b[3] = en &  a[1] &  a[0];
    assign b[2] = en &  a[1] & ~a[0];
    assign b[1] = en & ~a[1] &  a[0];
    assign b[0] = en & ~a[1] & ~a[0];
endmodule
