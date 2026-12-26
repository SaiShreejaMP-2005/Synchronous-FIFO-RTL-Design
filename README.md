# Synchronous FIFO Design and Verification Using Verilog HDL

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Vivado](https://img.shields.io/badge/Tool-Xilinx%20Vivado%202018.2-red)
![Design](https://img.shields.io/badge/Design-Synchronous%20FIFO-green)
![Status](https://img.shields.io/badge/Status-Simulation%20Passed-brightgreen)

## Project Overview

This project implements a **parameterised Synchronous FIFO (First In, First Out)** memory buffer using Verilog HDL.

The FIFO stores incoming data and retrieves it in the same order in which it was written. The design uses a single clock, read and write pointers, and control logic to manage data storage and retrieval.

The design was simulated and functionally tested using Xilinx Vivado 2018.2.

## Design Specifications

| Parameter | Value |
|---|---|
| FIFO Architecture | Synchronous FIFO |
| Data Width | 8 bits |
| FIFO Depth | 16 locations |
| Total Storage | 128 bits |
| Clock | Single clock |
| Reset | Active-low asynchronous reset |
| Read Pointer | 5 bits |
| Write Pointer | 5 bits |
| HDL | Verilog |

## Features

- Parameterised FIFO architecture.
- Synchronous read and write operations.
- Independent read and write pointers.
- FIFO full and empty detection.
- Active-low asynchronous reset.
- Overflow protection.
- Underflow protection.
- Circular pointer operation.

## FIFO Architecture

The FIFO consists of the following functional blocks:

1. **FIFO Memory:** Stores 16 data words, each containing 8 bits.
2. **Write Pointer:** Identifies the next memory location for incoming data.
3. **Read Pointer:** Identifies the next memory location for data retrieval.
4. **Full Detection Logic:** Prevents writing when the FIFO is full.
5. **Empty Detection Logic:** Prevents reading when the FIFO is empty.

## Project Structure

```text
Synchronous-FIFO-RTL-Design/
│
├── README.md
├── sync_fifo.v
├── tb_sync_fifo.v
└── fifo_waveform.png
```

## Simulation and Verification

Behavioral simulation was performed using the Vivado XSIM simulator.

The testbench verifies:

- Reset operation.
- Normal write operations.
- Normal read operations.
- FIFO data ordering.
- Full condition detection.
- Empty condition detection.
- Overflow prevention.
- Underflow prevention.

### Simulation Result

**Expected testbench output:**

```text
PASS: FIFO verification completed!
```

The self-checking testbench completed its programmed checks successfully.

### Waveform

Add your saved Vivado simulation waveform screenshot below:

![FIFO Simulation Waveform](fifo_waveform.png)

## Tools and Technologies

- Verilog HDL
- Xilinx Vivado 2018.2
- XSIM Behavioral Simulator

## Key Learning Outcomes

- Understanding FIFO architecture and data buffering.
- RTL design using Verilog HDL.
- Sequential logic and pointer implementation.
- Full and empty condition detection.
- Testbench development.
- Functional simulation and waveform analysis.

## Future Improvements

- Enhanced simultaneous read and write verification.
- Randomised testbench generation.
- Functional coverage.
- Synthesis and FPGA resource utilisation analysis.
- Timing analysis and optimisation.

## Author

**Sai Shreeja M P**

Electronics and Communication Engineering | VLSI Design Enthusiast

GitHub: [SaiShreejaMP-2005](https://github.com/SaiShreejaMP-2005)

---

*This project was developed as part of practical learning in RTL design and digital hardware verification.*
