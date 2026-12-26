# Mini SoC using Verilog

I built this project to understand how multiple digital modules work together.

This Mini SoC contains three main modules:
- 4-bit Counter
- 2-bit ALU for addition and subtraction
- 2-bit Multiplexer

The counter output is split into two inputs for the ALU. The MUX selects the required input based on the selection signal.

## Tools Used
- Verilog HDL
- Verilator
- GTKWave

## Verification
I created a testbench to check the module outputs and verified the waveforms using GTKWave.
