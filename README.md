# DE2-115 FPGA Embedded Systems — Lab 1

**EECE 321 · Embedded Systems Design**  
Manhattan University · September 23, 2025

**Authors:** Daniel Rawdah and Massimo Tatta  
**Submitted to:** Professor Wang

This project documents three combinational logic designs implemented in Verilog and demonstrated using Quartus Prime, ModelSim, and the Altera DE2-115 FPGA board:

1. 2-bit unsigned greater-than comparator
2. 4-bit unsigned greater-than comparator
3. Enabled 2-to-4 decoder

## Project contents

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
└── FPGA_Lab_Images/
    └── images/       # Original extracted figures retained as source assets
```

The Verilog files are clean, readable transcriptions of the designs documented in the report. The testbench is an additional verification aid created for this repository; it is not claimed to be part of the original submitted report.

## How to read the report evidence

Rather than presenting isolated crops of handwritten work, code, and waveforms, this README references the **original report by page number**. Each reference points to the complete page so the surrounding derivation, labels, and explanatory text remain in context.

> **Source report:** *Embedded Systems Lab*, EECE 321, September 23, 2025. Page numbers below refer to the PDF's page numbering (11 pages total).

### 1. 2-bit greater-than comparator

**Report references**
- **Page 3:** Full truth table and Karnaugh map, including the handwritten minimization.
- **Page 6:** Original Verilog implementation.
- **Page 7:** ModelSim waveform.
- **Page 9:** Physical DE2-115 board demonstration.

The comparator returns 1 only when the unsigned value on input (AB) is greater than the value on (CD). The report's minimized expression is:

```text
gt = A·C' + B·C'·D' + A·B·D'
```

The source module maps `a[1:0]` to (AB) and `b[1:0]` to (CD).

### 2. 4-bit greater-than comparator

**Report references**
- **Page 4:** Upper/lower bit grouping, decision flowchart, and explanation of the comparison strategy.
- **Page 6:** Original Verilog implementation.
- **Pages 7–8:** ModelSim waveform segments.
- **Page 10:** Physical DE2-115 board demonstration.

The circuit compares the upper two bits first. The lower two bits determine the result only when the upper halves are equal:

```text
greaterThan = upper_gt | (upper_eq & low_gt)
```

The implementation in `src/gt_4bit.v` reuses the 2-bit greater-than module and a 2-bit equality module.

### 3. Enabled 2-to-4 decoder

**Report references**
- **Page 5:** Full handwritten truth-table and Karnaugh-map derivations for the four outputs.
- **Page 6:** Explanation of the enable input and original Verilog implementation.
- **Page 8:** ModelSim waveform.
- **Page 10:** Physical DE2-115 board demonstration.

The decoder uses an active-high enable. When disabled, all outputs are zero. When enabled, exactly one output is asserted:

| Enable | Input | Output `b[3:0]` |
|---:|:---:|:---:|
| 0 | XX | 0000 |
| 1 | 00 | 0001 |
| 1 | 01 | 0010 |
| 1 | 10 | 0100 |
| 1 | 11 | 1000 |

## Source-level verification

The self-checking testbench in `sim/tb_lab1.v` exhaustively checks all input combinations:

| Circuit | Cases |
|---|---:|
| 2-bit comparator | 16 |
| 4-bit comparator | 256 |
| Enabled 2-to-4 decoder | 8 |
| **Total** | **280** |

Run from the repository root with Icarus Verilog:

```bash
iverilog -g2001 -o lab1_tb \
  src/gt_2bit.v src/eq2.v src/gt_4bit.v src/decoder.v sim/tb_lab1.v
vvp lab1_tb
```

A successful run prints `PASS: all 280 test cases passed.` This is a source-level testbench, not a rerun of the original Quartus/ModelSim projects or a fresh physical-board test.

## Tools

- Verilog HDL
- Intel/Altera Quartus Prime
- ModelSim
- Altera DE2-115 FPGA development board
- Truth tables, Karnaugh maps, Boolean minimization, and hierarchical module design

## Reproducibility notes

The repository contains the source-level Verilog and testbench. It does not currently include the original Quartus project archive, pin-assignment file, or ModelSim project files, so recreating the exact hardware setup requires those original configuration files.

**Figure policy:** The report's original pages are the source of truth for the derivations, code screenshots, simulation captures, and board photographs. The repository should show complete report pages rather than detached crops, and captions should identify the relevant page and the specific part being discussed.
