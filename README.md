# NEXSIL Programmable Protocol Emulator (`tt_um_nexsil_proto_emu`)

## Week 1 Status (14–18 Dec 2026)
- **Top Module:** `tt_um_nexsil_proto_emu` (`8x4` tiles)
- **Current RTL (`src/project.v`):** Week 1 sanity-check 8-bit counter for verifying the Tiny Tapeout automatic GDSII build and precheck pipeline.
- **Frozen ISA Spec:** See `../ISA_Specification_v1.0.md`.

## How to Run the Week 1 GDSII Build on GitHub
1. Fork the official Tiny Tapeout Verilog template on GitHub.
2. Copy `info.yaml`, `src/project.v`, and `test/` into your forked repository.
3. Enable **GitHub Actions** and **GitHub Pages** in your repository settings.
4. Commit and push to `main` — the `gds` workflow will synthesize `src/project.v`, generate the GDSII layout, and verify precheck passes.
