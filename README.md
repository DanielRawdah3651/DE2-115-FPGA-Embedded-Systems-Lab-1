# DE2-115 FPGA Embedded Systems — Lab 1

**EECE 321 · Embedded Systems Design**  
Manhattan University · September 23, 2025

**Authors:** Daniel Rawdah and Massimo Tatta  
**Submitted to:** Professor Wang

This lab implements and tests three combinational logic circuits in Verilog using Quartus Prime, ModelSim, and the Altera DE2-115 FPGA board:

1. A 2-bit unsigned greater-than comparator
2. A 4-bit unsigned greater-than comparator
3. An enabled 2-to-4 decoder

The repository includes the report figures, a cleaned and runnable transcription of the Verilog designs, and an additional exhaustive simulation testbench.

---

## Repository layout

```text
.
├── README.md
├── src/
│   ├── gt_2bit.v       # 2-bit greater-than comparator
│   ├── eq2.v           # 2-bit equality comparator
│   ├── gt_4bit.v       # Hierarchical 4-bit comparator
│   └── decoder.v       # Enabled 2-to-4 decoder
├── sim/
│   └── tb_lab1.v       # Self-checking exhaustive testbench
└── FPGA_Lab_Images/
    └── images/         # Figures and results from the lab report
```

The source files in `src/` are clean, standalone Verilog versions of the designs documented in the submitted report. The testbench in `sim/` is an added verification aid; it is not presented as an original screenshot or artifact from the 2025 lab submission.

## 1. 2-bit greater-than comparator

The comparator checks two unsigned 2-bit values. Let the first input be (A B) and the second be (C D), with the most significant bit written first. The output is high only when the first value is strictly greater.

The truth table and Karnaugh-map work in the report produce:

```text
gt = A·C' + B·C'·D' + A·B·D'
```

In the Verilog module, `a[1]`, `a[0]`, `b[1]`, and `b[0]` correspond to (A), (B), (C), and (D), respectively.

**Derivation**

| Truth table and K-map — first page | Truth table and K-map — second page |
|---|---|
| ![2-bit comparator truth table and K-map, page 1](FPGA_Lab_Images/images/lab1_2bit_gt_truth_table_kmap_1.jpg) | ![2-bit comparator truth table and K-map, page 2](FPGA_Lab_Images/images/lab1_2bit_gt_truth_table_kmap_2.jpg) |

**Implementation and results**

![2-bit comparator Verilog from the report](FPGA_Lab_Images/images/lab1_2bit_gt_verilog_code.jpg)

| ModelSim simulation | DE2-115 board demonstration |
|---|---|
| ![2-bit comparator ModelSim waveform](FPGA_Lab_Images/images/lab1_2bit_gt_modelsim.jpg) | ![2-bit comparator board result](FPGA_Lab_Images/images/lab1_2bit_gt_board_result.jpg) |

The report describes the board example as (10 > 01), with the output LED on.

## 2. 4-bit greater-than comparator

The 4-bit comparator divides each input into upper and lower 2-bit sections. It compares the upper sections first. The lower sections matter only when the upper sections are equal.

```text
greaterThan = upper_gt | (upper_eq & low_gt)
```

The design reuses the 2-bit greater-than comparator and a 2-bit equality comparator. This is a hierarchical implementation of the comparison rule.

**Derivation**

![4-bit comparator bit grouping and decision flowchart](FPGA_Lab_Images/images/lab1_4bit_gt_derivation.jpg)

**Implementation and results**

![4-bit comparator Verilog from the report](FPGA_Lab_Images/images/lab1_4bit_gt_verilog_code.jpg)

| ModelSim simulation — segment 1 | ModelSim simulation — segment 2 |
|---|---|
| ![4-bit comparator waveform, segment 1](FPGA_Lab_Images/images/lab1_4bit_gt_modelsim_1.jpg) | ![4-bit comparator waveform, segment 2](FPGA_Lab_Images/images/lab1_4bit_gt_modelsim_2.jpg) |

![4-bit comparator board result](FPGA_Lab_Images/images/lab1_4bit_gt_board_result.jpg)

The report's board example uses (0111 > 0011), so the comparator output is 1. The report also describes the simulation transition at equality: when the first input is (1000), the output changes from 1 to 0 when the second input reaches (1000).

## 3. Enabled 2-to-4 decoder

The decoder has a two-bit input `a[1:0]`, an active-high enable `en`, and a four-bit output `b[3:0]`.

- When `en = 0`, all outputs are 0.
- When `en = 1`, exactly one output is high.
- The output ordering follows the report: input `00` selects `b[0]`; input `11` selects `b[3]`.

The four output equations are:

```text
b[3] = en &  a[1] &  a[0]
b[2] = en &  a[1] & ~a[0]
b[1] = en & ~a[1] &  a[0]
b[0] = en & ~a[1] & ~a[0]
```

**Derivation**

| K-map work — page 1 | K-map work — page 2 | K-map work — page 3 |
|---|---|---|
| ![Decoder derivation page 1](FPGA_Lab_Images/images/lab1_decoder_derivation_1.jpg) | ![Decoder derivation page 2](FPGA_Lab_Images/images/lab1_decoder_derivation_2.jpg) | ![Decoder derivation page 3](FPGA_Lab_Images/images/lab1_decoder_derivation_3.jpg) |

**Implementation and results**

![Decoder Verilog from the report](FPGA_Lab_Images/images/lab1_decoder_verilog_code.jpg)

| ModelSim simulation | DE2-115 board demonstration |
|---|---|
| ![Decoder ModelSim waveform](FPGA_Lab_Images/images/lab1_decoder_modelsim.jpg) | ![Decoder board result](FPGA_Lab_Images/images/lab1_decoder_board_result.jpg) |

The report records that input (00) produces (0001) when enabled, and input (11) produces (1000). Its board example enables the decoder with input (00), lighting `b[0]`.

---

## Reproducible source-code verification

The additional self-checking testbench checks every input combination:

| Circuit | Cases checked |
|---|---:|
| 2-bit comparator | 4 × 4 = 16 |
| 4-bit comparator | 16 × 16 = 256 |
| Enabled 2-to-4 decoder | 2 × 4 = 8 |
| **Total** | **280** |

Run with Icarus Verilog from the repository root:

```bash
iverilog -g2001 -o lab1_tb \
  src/gt_2bit.v src/eq2.v src/gt_4bit.v src/decoder.v sim/tb_lab1.v
vvp lab1_tb
```

A successful run prints:

```text
PASS: all 280 test cases passed.
```

This testbench checks the logic exhaustively at the module level. It does not replace the original Quartus pin assignments, timing constraints, or a physical DE2-115 board build.

## Tools and concepts

- **HDL:** Verilog
- **Design and implementation:** Quartus Prime
- **Simulation documented in the report:** ModelSim
- **Hardware:** Altera DE2-115 FPGA development board
- **Digital design methods:** truth tables, Karnaugh maps, Boolean expressions, and hierarchical module design

## Notes on project contents

The images in `FPGA_Lab_Images/images/` document the derivations, code screenshots, simulations, and board demonstrations included in the submitted lab report. The Verilog source and self-checking testbench are provided separately so the logic can be inspected and simulated without relying on screenshots.

The repository does not currently include the original Quartus project archive, device pin-assignment file, or original ModelSim project. Therefore, the source-level testbench is reproducible, while recreating the exact board setup still requires the original hardware configuration details.
