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

## Report walkthrough and full-page evidence

The images below are **complete pages from the original 11-page report**, not cropped extracts. Keeping each page intact preserves the surrounding labels, handwritten derivations, code, simulation traces, and board photographs. Captions identify the specific evidence to look at on each page.

**Source report:** *Embedded Systems Lab*, EECE 321, September 23, 2025. Page numbers refer to the PDF's page numbering.

### Part 1 — 2-bit greater-than comparator

**Page 3 — Design derivation.** Refer to the truth table and Karnaugh map, then follow the handwritten Boolean minimization. The resulting expression is:

```text
gt = A·C' + B·C'·D' + A·B·D'
```

![Complete original report page 3 — 2-bit comparator truth table and Karnaugh-map derivation](FPGA_Lab_Full_Report_Pages/fpga_pages_web/page-03.jpg)

**Page 6 — Verilog implementation.** The original report's code is shown in context on this complete page. The repository transcription is in `src/gt_2bit.v`.

### Part 2 — 4-bit greater-than comparator

**Page 4 — Comparison strategy.** Refer to the upper/lower two-bit grouping, decision flowchart, and accompanying explanation. The circuit compares the upper halves first; the lower halves matter only when the upper halves are equal.

![Complete original report page 4 — 4-bit comparator grouping and decision flowchart](FPGA_Lab_Full_Report_Pages/fpga_pages_web/page-04.jpg)

The comparison relationship is:

```text
greaterThan = upper_gt | (upper_eq & low_gt)
```

### Part 3 — Enabled 2-to-4 decoder

**Page 5 — Logic derivation.** Refer to the complete truth table and the Karnaugh-map derivations for the four decoder outputs.

![Complete original report page 5 — decoder truth table and Karnaugh-map derivations](FPGA_Lab_Full_Report_Pages/fpga_pages_web/page-05.jpg)

The decoder uses an active-high enable. When disabled, all outputs are zero. When enabled, exactly one output is asserted:

| Enable | Input | Output `b[3:0]` |
|---:|:---:|:---:|
| 0 | XX | 0000 |
| 1 | 00 | 0001 |
| 1 | 01 | 0010 |
| 1 | 10 | 0100 |
| 1 | 11 | 1000 |

### Shared implementation, simulation, and hardware evidence

**Page 6 — Original Verilog code and explanation.** This page contains the report's code implementations and accompanying discussion for the designs. The repository's readable Verilog files are transcriptions, not replacements for the original report evidence.

![Complete original report page 6 — Verilog code and explanation](FPGA_Lab_Full_Report_Pages/fpga_pages_web/page-06.jpg)

**Page 7 — ModelSim simulation.** Refer to the waveform and signal transitions for the comparator simulations.

![Complete original report page 7 — ModelSim simulation evidence](FPGA_Lab_Full_Report_Pages/fpga_pages_web/page-07.jpg)

**Page 8 — ModelSim simulation.** This page continues the simulation evidence, including the remaining waveform results.

![Complete original report page 8 — continued ModelSim simulation evidence](FPGA_Lab_Full_Report_Pages/fpga_pages_web/page-08.jpg)

**Page 9 — 2-bit comparator board demonstration.** Refer to the complete page for the physical DE2-115 demonstration.

![Complete original report page 9 — 2-bit comparator hardware demonstration](FPGA_Lab_Full_Report_Pages/fpga_pages_web/page-09.jpg)

**Page 10 — 4-bit comparator and decoder board demonstrations.** Refer to the complete page for the physical hardware results for these two designs.

![Complete original report page 10 — 4-bit comparator and decoder hardware demonstrations](FPGA_Lab_Full_Report_Pages/fpga_pages_web/page-10.jpg)

## Design summary

- **2-bit comparator:** The report's expression uses inputs A and B for `a[1:0]`, and C and D for `b[1:0]`.
- **4-bit comparator:** Compares the upper two bits first and uses the lower two bits only when the upper halves match. The implementation in `src/gt_4bit.v` reuses the 2-bit greater-than module and a 2-bit equality module.
- **Enabled 2-to-4 decoder:** Uses an active-high enable and asserts one output for each 2-bit input combination when enabled.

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
