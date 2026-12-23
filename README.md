# DE2-115 FPGA Embedded Systems Lab 1

<p align="center">
  <strong>2-bit and 4-bit greater-than comparators and a 2-to-4 decoder in Verilog</strong><br>
  Designed in Quartus Prime, simulated in ModelSim, and tested on the DE2-115 board
</p>

**Course:** EECE 321 Embedded Systems Design, Manhattan University  
**Lab:** Lab 1  
**Date:** 9/23/25  
**Authors:** Daniel Rawdah and Massimo Tatta  
**Submitted to:** Professor Wang

---

## Overview

The goal of this lab was to get comfortable with the FPGA workflow: write Verilog in Quartus Prime, check it in a ModelSim simulation, assign pins in the pin planner, and confirm the result on the board. We built three combinational circuits:

- A 2-bit greater-than comparator
- A 4-bit greater-than comparator
- A 2-to-4 decoder with an enable input

The lab reinforced the truth-table and Karnaugh-map methods from our Digital Systems course (EECE 229).

| Circuit | Inputs | Output | Board I/O |
|---|---|---|---|
| 2-bit greater-than | Two 2-bit values | 1 if the first is greater | Switches in, one LED out |
| 4-bit greater-than | Two 4-bit values | 1 if the first is greater | Eight switches in, one LED out |
| 2-to-4 decoder | Enable plus a 2-bit input | 4 outputs, one active at most | Three switches in, four LEDs out |

---

## 1. 2-bit greater-than

The circuit compares two 2-bit inputs and outputs 1 only if the first is greater than the second. With the first input as A, B and the second as C, D, there are four inputs and 16 combinations. We wrote the truth table and used a Karnaugh map to reach the output expression:

```text
Out = A C' + B C' D' + A B D'
```

For example, with A B = 01 and C D = 00, the output is 1, because 1 > 0.

<table>
  <tr>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_2bit_gt_truth_table_kmap_1.jpg" width="440" alt="2-bit greater-than truth table and Karnaugh map, part 1"><br><sub>Truth table and K-map work (1 of 2).</sub></td>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_2bit_gt_truth_table_kmap_2.jpg" width="440" alt="2-bit greater-than truth table and Karnaugh map, part 2"><br><sub>Truth table and K-map work (2 of 2).</sub></td>
  </tr>
</table>

<p align="center">
  <img src="FPGA_Lab_Images/images/lab1_2bit_gt_verilog_code.jpg" width="680" alt="Verilog code for the 2-bit greater-than circuit"><br>
  <sub>Verilog code.</sub>
</p>

<table>
  <tr>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_2bit_gt_modelsim.jpg" width="440" alt="ModelSim results for the 2-bit greater-than circuit"><br><sub>ModelSim results.</sub></td>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_2bit_gt_board_result.jpg" width="440" alt="DE2-115 board result for the 2-bit greater-than circuit"><br><sub>Board result.</sub></td>
  </tr>
</table>

The simulation matched the truth table. On the board, an input of 10 against 01 turned the LED on.

---

## 2. 4-bit greater-than

The 4-bit comparator works the same way on two 4-bit inputs. We built it from the 2-bit greater-than circuit and a 2-bit equality comparator that we wrote for this lab, a module named `eq2`. Each 4-bit input is split into an upper and a lower 2-bit half. The first input is greater if the upper half is greater, or if the upper halves are equal and the lower half is greater:

```text
Out = upper_gt + (upper_eq * low_gt)
```

<p align="center">
  <img src="FPGA_Lab_Images/images/lab1_4bit_gt_derivation.jpg" width="680" alt="4-bit greater-than derivation"><br>
  <sub>4-bit derivation.</sub>
</p>

<p align="center">
  <img src="FPGA_Lab_Images/images/lab1_4bit_gt_verilog_code.jpg" width="680" alt="Verilog code for the 4-bit greater-than circuit"><br>
  <sub>Verilog code.</sub>
</p>

<table>
  <tr>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_4bit_gt_modelsim_1.jpg" width="440" alt="ModelSim results for the 4-bit greater-than circuit, segment 1"><br><sub>ModelSim results (segment 1).</sub></td>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_4bit_gt_modelsim_2.jpg" width="440" alt="ModelSim results for the 4-bit greater-than circuit, segment 2"><br><sub>ModelSim results (segment 2).</sub></td>
  </tr>
</table>

<p align="center">
  <img src="FPGA_Lab_Images/images/lab1_4bit_gt_board_result.jpg" width="560" alt="DE2-115 board result for the 4-bit greater-than circuit"><br>
  <sub>Board result.</sub>
</p>

The simulation gave 1 when the first input was greater and 0 when it was less than or equal to the second. For example, with the first input at 1000, the output stayed 1 until the second input reached 1000 and above. On the board, 0111 against 0011 gave an output of 1. Eight switches set the two inputs and one LED showed the output.

---

## 3. 2-to-4 decoder with enable

The decoder has an enable input (`en`) and a 2-bit input (`a1`, `a0`) and drives four outputs. When `en` is 0, every output is 0. When `en` is 1, the 2-bit input selects which one output is active. Each of the four outputs needed its own Karnaugh map, and the four expressions were coded in Verilog. On the board, three switches set the inputs and four LEDs showed the outputs.

<table>
  <tr>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_decoder_derivation_1.jpg" width="300" alt="Decoder derivation, part 1"><br><sub>Derivation (1 of 3).</sub></td>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_decoder_derivation_2.jpg" width="300" alt="Decoder derivation, part 2"><br><sub>Derivation (2 of 3).</sub></td>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_decoder_derivation_3.jpg" width="300" alt="Decoder derivation, part 3"><br><sub>Derivation (3 of 3).</sub></td>
  </tr>
</table>

<p align="center">
  <img src="FPGA_Lab_Images/images/lab1_decoder_verilog_code.jpg" width="680" alt="Verilog code for the decoder"><br>
  <sub>Verilog code.</sub>
</p>

<table>
  <tr>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_decoder_modelsim.jpg" width="440" alt="ModelSim results for the decoder"><br><sub>ModelSim results.</sub></td>
    <td align="center"><img src="FPGA_Lab_Images/images/lab1_decoder_board_result.jpg" width="440" alt="DE2-115 board result for the decoder"><br><sub>Board result.</sub></td>
  </tr>
</table>

In simulation, the outputs were all 0 while `en` was 0. With `en` at 1, an input of 00 gave 0001 and an input of 11 gave 1000. On the board, with only `en` switched on (input 100), LED 0 (`b[0]`) lit.

---

## Discussion

The hardest part of the design was working out how to compare two 4-bit inputs using the 2-bit greater-than circuit and the `eq2` equality module. We solved it by splitting each input into upper and lower halves, with help from lecture. The other difficulties came from being new to Quartus Prime and ModelSim, and they faded as the lab went on.

## Tools

Verilog, Quartus Prime, ModelSim, and the DE2-115 FPGA board.
