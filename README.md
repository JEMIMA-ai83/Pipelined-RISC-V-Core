# Pipelined RISC-V Core Using Verilog HDL

## Project Overview
This project implements a 32-bit pipelined RISC-V processor using Verilog HDL. It demonstrates instruction execution through a five-stage pipeline architecture.

## Architecture

The processor consists of five stages:

1. **IF – Instruction Fetch:** Fetches instructions from instruction memory.
2. **ID – Instruction Decode:** Decodes instructions and reads registers.
3. **EX – Execute:** Performs arithmetic and logical operations.
4. **MEM – Memory Access:** Handles memory read and write operations.
5. **WB – Write Back:** Writes results back into the register file.

## Technologies Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- VS Code
- Git and GitHub

## Project Features
- Five-stage RISC-V pipeline.
- Instruction memory.
- Register file with 32 registers.
- ALU operations.
- Load and Store instructions.
- Verilog testbench.
- Simulation waveform analysis.

## Sample Instructions
- ADDI – Add Immediate
- ADD – Addition
- SW – Store Word
- LW – Load Word

## Simulation

Compile the Verilog files:

```bash
iverilog -o riscv_sim rtl/*.v
```

Run the simulation:

```bash
vvp riscv_sim
```

View the generated waveform using GTKWave:

```bash
gtkwave riscv_pipeline.vcd
```

## Simulation Waveform

![RISC-V Pipeline Waveform](riscv_pipeline_waveform.png.png)

## Repository Structure

```text
Pipelined_RISC_V_Core/
│
├── rtl/
├── testbench/
├── doc/
├── simulation/
├── riscv_pipeline.vcd
├── riscv_pipeline.gtkw
├── riscv_pipeline_waveform.png.png
└── README.md
```

## Author
**Jemima V**

Electronics and Communication Engineering Student