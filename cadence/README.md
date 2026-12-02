# Cadence Virtuoso library

`standardcell/` is the native OpenAccess library extracted from the supplied RAR. The original cell names, hierarchy, `.oa`, `data.dm`, `master.tag`, `.oalib` and config files are retained; stale lock files and known backups were removed. Do not split schematic/layout/symbol directories into separate libraries. A nested metadata-only `standardcell/standardcell/` directory was present in the archive and is preserved; register only the outer library.

## Setup

1. Use a licensed Linux Cadence Virtuoso environment with Spectre, GPDK90, `analogLib` and compatible Assura DRC/LVS/RCX decks. The PDK is not bundled.
2. Copy this `cadence/` directory into a writable local workspace. From this directory copy `cds.lib.example` to `cds.lib` and configure the site-specific PDK include (or add the `DEFINE standardcell` line to your existing setup with the correct path).
3. Launch `virtuoso &` and verify `standardcell` in Library Manager. Confirm technology attachment to the installed `gpdk090` library (name may depend on the installation), and resolve references to `analogLib` and any other local libraries.
4. Check schematic connectivity and CDF/model parameters, then open the testbench cell. Recreate ADE analysis settings using the report/figures if session states are missing. Use authorized model files and confirm the allowed operating voltage of the actual devices before simulation.

## Native cell inventory

| Cell | Purpose | Views |
|---|---|---|
| INV, NAND2, NOR2 | Basic CMOS gates | schematic, symbol, layout, av_extracted |
| AND2, OR2, XOR2 | Logic gates | schematic, symbol, layout, av_extracted, functional |
| TG, D_FLIP_FLOP | Switching and sequential blocks | schematic, symbol, layout, av_extracted |
| full_adder_structural | 1-bit adder | schematic, symbol, layout, av_extracted |
| nmos_char_sch, pmos_char_sch | Device characterization | schematic |
| tb_cmos_gates, testbench_fa1bit | Functional testbenches | schematic |
| test_AND2, test_DFF, test_full_adder, test_INV, test_NAND2, test_nor2, test_or2, test_TG, test_xor2 | Individual simulations | schematic, config |

Some cells also have constraint views. The library contains binary OpenAccess data and requires compatible Cadence software.

## Known portability issue

The supplied `test_full_adder`, `test_nor2`, `test_or2` and `test_xor2` config views refer to a library named `layout` rather than `standardcell`. All nine config files contain `liblist myLib`. These original bindings are preserved, not automatically rewritten: in Hierarchy Editor, select the correct top cell and library, correct instance bindings to the existing design library, update the library list and save. Check schematic instances for unresolved masters as well. Recreate the config if necessary. Do not assume the supplied extracted views are portable across PDK/tool versions.

For post-layout comparison, run the testbench with the DUT bound to `schematic`, then to `av_extracted`, keeping the same stimulus, supply, model, corner, load and measurement thresholds. See [workflow](../docs/workflow.md).
