# DE2-115 FPGA Embedded Systems — Lab 1

**EECE 321 · Embedded Systems Design**  
Manhattan University · September 23, 2025

**Authors:** Daniel Rawdah and Massimo Tatta  
**Submitted to:** Professor Wang

This project contains three combinational logic designs implemented in Verilog and demonstrated with Quartus Prime, ModelSim, and the Altera DE2-115 FPGA board:

1. 2-bit unsigned greater-than comparator
2. 4-bit unsigned greater-than comparator
3. Enabled 2-to-4 decoder

The repository presents the Verilog implementations, the original handwritten design work, and the original ModelSim simulation evidence. The two handwritten pages are shown in full and are kept intact; the README refers to the relevant sections within each page.

## Repository structure

```text
.
├── README.md
├── src/
│   ├── gt_2bit.v
│   ├── eq2.v
│   ├── gt_4bit.v
│   └── decoder.v
├── sim/
│   └── tb_lab1.v
└── FPGA_Lab_Actual_Evidence/fpga_evidence_upload/assets/
    ├── handwritten-2bit-comparator-full-page.webp
    ├── handwritten-2to4-decoder-full-page.webp
    ├── modelsim-2bit-comparator.jpg
    ├── modelsim-4bit-comparator-part1.jpg
    ├── modelsim-4bit-comparator-part2.jpg
    └── modelsim-2to4-decoder.jpg
```

## 1. 2-bit unsigned greater-than comparator

The circuit compares two 2-bit values, (A B) and (C D), and asserts `gt` only when the first value is greater than the second. The complete handwritten page below is preserved exactly as provided. The truth table is on the left side of the page, the Karnaugh map is on the upper-right, and the minimized Boolean expression is written beneath the map.

![Complete original handwritten 2-bit comparator page](FPGA_Lab_Actual_Evidence/fpga_evidence_upload/assets/handwritten-2bit-comparator-full-page.webp)

### Verilog implementation

Source file: [`src/gt_2bit.v`](src/gt_2bit.v)

```verilog
module gt_2bit (
    input  wire [1:0] a,
    input  wire [1:0] b,
    output wire       gt
);
    wire sum1, sum2, sum3;

    assign sum1 = a[0] & ~b[1] & ~b[0];
    assign sum2 = a[1] & a[0] & ~b[0];
    assign sum3 = a[1] & ~b[1];

    assign gt = sum1 | sum2 | sum3;
endmodule
```

### ModelSim simulation

The waveform below is the original ModelSim simulation capture. It shows the two 2-bit inputs changing and the comparator output responding to whether (a>b).

![2-bit comparator ModelSim waveform](FPGA_Lab_Actual_Evidence/fpga_evidence_upload/assets/modelsim-2bit-comparator.jpg)

## 2. 4-bit unsigned greater-than comparator

The 4-bit comparator divides each input into upper and lower 2-bit groups. It compares the upper groups first. The lower groups determine the result only when the upper groups are equal.

```text
greaterThan = upper_gt | (upper_eq & low_gt)
```

### Supporting equality module

Source file: [`src/eq2.v`](src/eq2.v)

```verilog
module eq2 (
    input  wire [1:0] a,
    input  wire [1:0] b,
    output wire       eqb
);
    assign eqb = (a == b);
endmodule
```

### Verilog implementation

Source file: [`src/gt_4bit.v`](src/gt_4bit.v)

```verilog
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
```

### ModelSim simulation

These are the two original ModelSim waveform captures for the 4-bit comparator.

![4-bit comparator ModelSim waveform — first capture](FPGA_Lab_Actual_Evidence/fpga_evidence_upload/assets/modelsim-4bit-comparator-part1.jpg)

![4-bit comparator ModelSim waveform — second capture](FPGA_Lab_Actual_Evidence/fpga_evidence_upload/assets/modelsim-4bit-comparator-part2.jpg)

The lab report does not provide a complete 256-row 4-bit truth-table image; the simulation waveforms are shown as the original verification evidence.

## 3. Enabled 2-to-4 decoder

The decoder has a 2-bit input `a`, an active-high enable `en`, and a 4-bit output `b`. When `en=0`, all outputs are zero. When `en=1`, exactly one output is asserted for each input combination.

The complete handwritten decoder work is preserved as one page, without cropping or splitting. It contains the four output sections `b[3]`, `b[2]`, `b[1]`, and `b[0]`; each section has its truth table, Karnaugh map, and corresponding logic expression. The final `b[0]` section continues at the top of the next photographed page, which is also kept whole.

![Complete original handwritten 2-to-4 decoder page — first sheet](FPGA_Lab_Actual_Evidence/fpga_evidence_upload/assets/handwritten-2to4-decoder-full-page-1.webp)

![Complete original handwritten 2-to-4 decoder page — second sheet](FPGA_Lab_Actual_Evidence/fpga_evidence_upload/assets/handwritten-2to4-decoder-full-page-2.webp)

### Verilog implementation

Source file: [`src/decoder.v`](src/decoder.v)

```verilog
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
```

### ModelSim simulation

The original waveform shows the decoder output remaining `0000` while disabled, then selecting the corresponding output bit as the 2-bit input changes.

![2-to-4 decoder ModelSim waveform](FPGA_Lab_Actual_Evidence/fpga_evidence_upload/assets/modelsim-2to4-decoder.jpg)

## Source-level verification

The repository also includes a self-checking testbench in [`sim/tb_lab1.v`](sim/tb_lab1.v). It checks every possible input combination:

| Circuit | Test cases |
|---|---:|
| 2-bit comparator | 16 |
| 4-bit comparator | 256 |
| Enabled 2-to-4 decoder | 8 |
| **Total** | **280** |

Run it from the repository root with Icarus Verilog:

```bash
iverilog -g2001 -o lab1_tb \
  src/gt_2bit.v src/eq2.v src/gt_4bit.v src/decoder.v sim/tb_lab1.v
vvp lab1_tb
```

A successful run prints `PASS: all 280 test cases passed.` This testbench is an additional repository verification aid; it is separate from the original ModelSim captures shown above.

## Tools

- Verilog HDL
- Intel/Altera Quartus Prime
- ModelSim
- Altera DE2-115 FPGA development board
- Truth tables, Karnaugh maps, Boolean minimization, and hierarchical module design

## Reproducibility notes

The repository includes the Verilog source and a source-level testbench. It does not currently include the original Quartus project archive, pin-assignment file, or ModelSim project files. The waveform images are the original simulation evidence from the lab work, not newly generated simulations.
