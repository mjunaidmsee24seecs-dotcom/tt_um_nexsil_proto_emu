<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the relative path must be defined as shown below:
![alt text](images/image.png)

-->

## How it works

NEXSIL Programmable Protocol Emulator (`tt_um_nexsil_proto_emu`) is a compact, soft-programmable 6-instruction micro-sequencer designed for Tiny Tapeout (`8x4` tiles) to emulate UART, SPI, and I2C protocols.

* **Week 1 Baseline:** Currently implements an 8-bit sanity-check counter inside `tt_um_nexsil_proto_emu` to verify the automatic IHP (`ihp-sg13cmos5l`) GDSII build, precheck, and gate-level simulation pipeline.

## How to test

In `RUN` mode (`ui_in[0] = 0`), `uo_out[7:0]` increments on each rising `clk` edge. Setting `ui_in[0] = 1` holds the counter value.

## External hardware

None required for the Week 1 sanity check.
