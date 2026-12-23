`timescale 1ns/1ps

// Exhaustive self-checking testbench for all three lab circuits.
// Run with: iverilog -g2001 -o lab1_tb src/gt_2bit.v src/eq2.v src/gt_4bit.v src/decoder.v sim/tb_lab1.v
//           vvp lab1_tb
module tb_lab1;
    reg  [1:0] a2, b2;
    wire       gt2;

    reg  [3:0] a4, b4;
    wire       gt4;

    reg        en;
    reg  [1:0] dec_a;
    wire [3:0] dec_b;

    integer i, j, k;
    integer errors;

    gt_2bit dut_gt2 (.a(a2), .b(b2), .gt(gt2));
    gt_4     dut_gt4 (.input_A(a4), .input_B(b4), .greaterThan(gt4));
    decoder  dut_dec (.a(dec_a), .en(en), .b(dec_b));

    initial begin
        errors = 0;

        // Check every possible pair of 2-bit inputs (16 cases).
        for (i = 0; i < 4; i = i + 1) begin
            for (j = 0; j < 4; j = j + 1) begin
                a2 = i;
                b2 = j;
                #1;
                if (gt2 !== (i > j)) begin
                    $display("FAIL gt_2bit: %0d > %0d produced %b", i, j, gt2);
                    errors = errors + 1;
                end
            end
        end

        // Check every possible pair of 4-bit inputs (256 cases).
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a4 = i;
                b4 = j;
                #1;
                if (gt4 !== (i > j)) begin
                    $display("FAIL gt_4: %0d > %0d produced %b", i, j, gt4);
                    errors = errors + 1;
                end
            end
        end

        // Check all 8 decoder input combinations.
        for (k = 0; k < 2; k = k + 1) begin
            for (i = 0; i < 4; i = i + 1) begin
                en = k;
                dec_a = i;
                #1;
                if (k == 0 && dec_b !== 4'b0000) begin
                    $display("FAIL decoder disabled: a=%b b=%b", dec_a, dec_b);
                    errors = errors + 1;
                end
                if (k == 1 && dec_b !== (4'b0001 << i)) begin
                    $display("FAIL decoder enabled: a=%b b=%b", dec_a, dec_b);
                    errors = errors + 1;
                end
            end
        end

        if (errors == 0)
            $display("PASS: all 280 test cases passed.");
        else
            $display("FAIL: %0d test case(s) failed.", errors);

        $finish;
    end
endmodule
