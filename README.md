# 8-Bit Triple Modular Redundancy (TMR) ALU Using SystemVerilog

## Project Overview

This project presents the design and FPGA implementation of an 8-bit Arithmetic Logic Unit (ALU) using Triple Modular Redundancy (TMR) to demonstrate fault-tolerant operation.

The design consists of three identical ALU modules operating in parallel. XOR-based fault injection is used to simulate faults in individual ALU outputs, while a bitwise majority voter masks a single faulty replica's output.

A normal ALU is also implemented as a reference for comparison.

## Features

- 8-bit ALU supporting eight arithmetic and logical operations.
- Triple Modular Redundancy architecture with three ALU replicas.
- XOR-based fault injection for individual ALU outputs.
- Bitwise majority voter for fault masking.
- Normal ALU for reference comparison.
- SystemVerilog-based verification environment with scoreboard and functional coverage.
- FPGA demonstration using the Nexys 4 DDR board.

## Supported Operations

| Opcode | Operation |
|---|---|
| 000 | Addition |
| 001 | Subtraction |
| 010 | Bitwise AND |
| 011 | Bitwise OR |
| 100 | Bitwise XOR |
| 101 | Bitwise NOT A |
| 110 | Left Shift |
| 111 | Right Shift |

## TMR Architecture

Three identical ALU instances receive the same inputs. Fault injectors introduce controlled output-bit errors, and a majority voter performs bitwise voting across the three outputs.

The architecture is designed to mask the output errors of a single faulty replica at the voter output, provided the other two replicas produce correct outputs.

## Verification

The verification environment includes:

- Generator
- Driver
- Monitor
- Scoreboard
- Functional coverage

The scoreboard independently calculates expected results and checks the normal ALU, individual ALU outputs, and final TMR output.

The test environment exercises 32 combinations consisting of eight ALU operations and four fault conditions:

- No fault
- ALU 1 fault
- ALU 2 fault
- ALU 3 fault

### Simulation Results

Simulation was performed using EDA Playground with a SystemVerilog verification environment.

- 32 successful transactions
- 0 failed transactions
- 100% functional coverage

The functional coverage result indicates that all defined operation and fault-condition combinations were exercised. Scoreboard checks were used separately to verify functional correctness.

## FPGA Implementation

**Board:** Nexys 4 DDR

**FPGA:** Artix-7

The design uses board switches to provide ALU inputs and operation selection. Push buttons control fault injection, while LEDs display the individual/reference and final TMR outputs.

The design was implemented and demonstrated using Vivado.

## Tools and Technologies

- SystemVerilog
- Xilinx Vivado
- EDA Playground
- Nexys 4 DDR FPGA
- RTL Design
- Functional Verification

## Project Structure

```text
8-Bit-TMR-ALU/
├── RTL/
├── Verification/
├── FPGA/
├── Documentation/
├── Demonstration/
├── Results/
└── README.md
```

## Project Type

ECE Mini Project

**Institution:** BMS Institute of Technology and Management

## Results and Demonstration

### Simulation Results

See the [EDA Playground Results](Results/EDA_Playground/) folder for simulation waveforms and verification output.

### FPGA Implementation

See the [Vivado Results](Results/Vivado/) folder for implementation screenshots and reports.

### FPGA Demonstration

The FPGA demonstration video is available [here](Demonstration/FPGA_Demo.mp4).

### Project Documentation

- [Project Report](Documentation/Project_Report.pdf)
- [Project Presentation](Documentation/Project_Presentation.pptx)

## Limitations and Future Improvements

- Extend fault injection to simulate additional fault scenarios.
- Explore timing and resource utilisation trade-offs of the TMR architecture.
- Investigate synthesis-level preservation of the three ALU replicas to ensure independent hardware implementation.
