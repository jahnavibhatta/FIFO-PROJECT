# 8-Bit Synchronous FIFO

## Project Description
Designed and functionally verified an 8-bit synchronous FIFO using Verilog HDL.

The FIFO provides temporary memory storage and supports read and write operations based on control signals. Full and empty status flags are implemented to prevent invalid write and read operations.

## Features
- 8-bit data width
- Synchronous FIFO operation
- Read and write control
- Full and empty status flags
- Verilog HDL implementation
- Self-checking testbench
- Functional verification using Vivado simulation

## Files
- `fifo.v` – FIFO RTL design
- `fifo_tb.v` – Testbench for functional verification

## Tools Used
- Verilog HDL
- Xilinx Vivado
- Behavioral Simulation

## Verification
The FIFO was verified using a Verilog testbench in Vivado. Read and write operations were tested along with the full and empty conditions.

## Result
The simulation results confirm the correct functionality of the FIFO for read, write, full, and empty operations.
## Simulation Waveform

The FIFO design was functionally verified using Vivado behavioral simulation.

![FIFO Simulation Waveform](fifo_waveform.png.png)
