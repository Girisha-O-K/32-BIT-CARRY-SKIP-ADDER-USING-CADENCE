# 32-bit Carry-Skip Adder (CSA) – Verilog HDL

## Overview
This project implements a **32-bit Carry-Skip Adder (CSA)** using hierarchical Verilog design and CMOS VLSI methodologies.  
The design leverages carry-skip logic to improve performance over a traditional Ripple Carry Adder by skipping carry propagation when possible, thereby reducing delay and improving efficiency.

## Key Features
- **Modular Design:** Built using a hierarchical structure  
  *(Full Adder → 4-bit RCA → Carry-Skip Block → 32-bit CSA)*  
- **Reduced Delay:** Carry-skip logic minimizes propagation delay compared to a Ripple Carry Adder  
- **Scalable Architecture:** Easily extendable to higher bit-widths  
- **FPGA & ASIC Ready:** Synthesized and tested using Cadence Genus flow  
- **Optimized Area & Power:** Efficient hardware utilization with reusable blocks  

## Design Hierarchy

### 1. Full Adder (1-bit)
- Performs single-bit addition
- Generates sum and carry-out from carry-in

### 2. 4-bit Ripple Carry Adder
- Composed of four 1-bit full adders  
- Generates a **block propagate signal (Pblock)**

### 3. Carry-Skip Block
- Uses multiplexer-based logic
- Skips carry propagation if all bits propagate

### 4. 32-bit Carry-Skip Adder
- Integrates **8 Carry-Skip Blocks** to perform 32-bit addition  
- Final carry-out generated at the last block  

## Tools & Technologies
- **Language:** Verilog HDL  
- **Simulation:** Cadence / ModelSim / Vivado  
- **Synthesis:** Cadence Genus  
- **Target Platform:** FPGA / ASIC  

## Simulation & Results
- Verified using a comprehensive testbench with multiple input vectors  
- Confirmed correct carry-skip behavior and reduced propagation delay  
- Timing, Power, and Area reports generated using Cadence tools  

## Applications
- High-speed Arithmetic Logic Units (ALUs)
- Processors and microcontrollers
- Digital Signal Processing (DSP) units
- Systems requiring fast binary addition

## References
- CMOS VLSI Design methodologies  
- Standard Cadence tool documentation  
