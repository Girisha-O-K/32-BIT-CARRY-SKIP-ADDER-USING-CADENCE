Overview:

This project implements a 32-bit Carry-Skip Adder (CSA) using hierarchical Verilog design and CMOS VLSI methodologies.
The design leverages carry-skip logic to improve performance over a traditional Ripple Carry Adder by skipping carry propagation when possible, reducing delay and improving efficiency.

Key Features:

1.Modular Design: Built using Full Adder → 4-bit RCA → Carry-Skip Block → 32-bit CSA hierarchy.                                                                                                                                                                                          
2.Reduced Delay: Carry-skip logic minimizes propagation delay compared to Ripple Carry Adder.                                                             
3.Scalable Architecture: Easily extendable to higher bit-widths.                                                                   
4.FPGA & ASIC Ready: Synthesized and tested using Cadence Genus flow.                                                           
5.Optimized Area/Power: Efficient hardware utilization with reusable blocks. 

Design Hierarchy:                                                                                                                      
1.Full Adder (1-bit):Performs single-bit addition with carry-in & carry-out.                                                                              
2.4-bit Ripple Carry Adder:Composed of 4 full adders.Generates a propagate block signal (Pblock).                                                   
3.Carry-Skip Block:Uses multiplexer logic to skip carry if all bits propagate.                                                                                 
4.32-bit Carry-Skip Adder:Integrates 8 Carry-Skip Blocks for 32-bit addition.Final carry-out generated at last block.    

Tools & Technologies:                                                                                                                         
1.Language: Verilog HDL                                                                                                                        
2.Simulation: Cadence, ModelSim, or Vivado                                                                                                                
3.Synthesis: Cadence Genus                                                                                                                
4.Target: FPGA/ASIC 

Simulation & Results:                                                                                        
Verified using testbench with multiple input vectors.                                                                                                                                        
Confirmed correct carry-skip behavior and reduced delay.                                                                                                                                                
Timing, Power, and Area Reports generated using Cadence tools.                                                                                                                                        

Applications:                                                                                                        
High-speed Arithmetic Logic Units (ALUs).                                                                                                                                                        
Processors and microcontrollers.                                                                                                                                                                                
Digital Signal Processing (DSP) units.                                                                                                                
Any system requiring fast binary addition.                                                                                        

References:                                                                                                                        
CMOS VLSI Design methodologies.                                                                                                
Standard Cadence tool documentation.                                                                                        
