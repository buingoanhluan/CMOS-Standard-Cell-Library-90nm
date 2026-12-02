# Structural Verilog

`full_adder_structural.v` is the original source, with two XOR, two AND and one OR instance. Submodules `xor2`, `and2` and `or2` use continuous assignments. This is a hierarchical logic model, not a synthesized technology-specific netlist.

The optional self-checking testbench in `../testbench/` exhaustively exercises the eight binary input combinations. With Icarus Verilog installed, run from the repository root:

```sh
mkdir -p build
iverilog -g2012 -s tb_full_adder -o build/full_adder.vvp rtl/full_adder_structural.v testbench/tb_full_adder.v
vvp build/full_adder.vvp
```

Expected: `PASS: all 8 full-adder vectors`. The supplemental testbench was created for this repository and was not executed in the packaging environment. It checks logic only, not transistor timing.

For Virtuoso import, choose the `full_adder_structural` top module and target library `standardcell`. Check mapping of lower-case Verilog module names to existing upper-case cell names and match pin names/order (`a,b,y` versus actual Cadence pin names). Check global supplies and hierarchy. Do not overwrite existing schematic views before backing up the library.
