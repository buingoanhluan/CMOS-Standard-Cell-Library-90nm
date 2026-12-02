# 90 nm CMOS Standard Cell Library

![Technology](https://img.shields.io/badge/Technology-GPDK90-blue) ![EDA](https://img.shields.io/badge/EDA-Cadence%20Virtuoso-red) ![Language](https://img.shields.io/badge/HDL-Verilog-4B8BBE) ![Scope](https://img.shields.io/badge/Scope-Academic%20IC%20Design-lightgrey)

Transistor-level design, characterization and physical implementation of a small CMOS standard-cell-style library using Cadence Virtuoso and the 90 nm Generic Process Design Kit (GPDK90). The project follows the custom IC design flow from MOSFET DC characterization to schematic design, functional and timing simulation, power analysis, physical layout, DRC/LVS, parasitic extraction and post-layout simulation. A structural 1-bit full adder demonstrates hierarchical integration of the logic cells.

**Academic project · HCMUTE · December 2025**

<p align="center"><img src="docs/figures/layouts/full_adder.png" alt="Full-adder layout from the original course report" width="900"></p>

*Physical layout of the 1-bit full adder, from Chapter 9 of the course report.*

## Project highlights

- Six combinational gates: INV, NAND2, NOR2, AND2, OR2 and XOR2.
- Transmission gate and positive-edge-triggered master–slave D flip-flop.
- Structural Verilog full adder integrated into the custom design flow.
- Nine implemented blocks with schematic, symbol, layout and `av_extracted` views in the supplied library.
- Device DC sweeps, logic truth-table verification, propagation delay, fanout, setup/hold and clock-to-Q analysis.
- Static/dynamic power comparison and schematic versus post-layout delay measurements.

## Design flow

```mermaid
flowchart LR
    A[MOSFET DC characterization] --> B[Transistor-level schematic]
    B --> C[Functional and timing simulation]
    C --> D[Layout design]
    D --> E[DRC and LVS]
    E --> F[RC extraction]
    F --> G[Post-layout simulation]
    V[Structural Verilog full adder] --> B
```

## Tools and experimental conditions

| Item | Details |
|---|---|
| Design environment | Cadence Virtuoso, ADE L, Layout XL |
| Simulator | Spectre |
| Technology | GPDK90 (90 nm educational PDK) |
| Physical verification | Assura DRC, LVS and RCX |
| HDL | Structural Verilog |
| Reported supply | 1.8 V / 0 V in the documented experiments |
| Design data | Native OpenAccess library |

**Voltage caveat:** the report shows 1.8 V test conditions and devices labeled `nmos1v` / `pmos1v`. These are reported experimental settings, not validated device operating limits. Check the installed PDK's allowed device voltages before reproducing the experiments. The repository is educational; it is not a foundry-qualified or production-ready standard cell library.

## Cell library

| Cell | Function / architecture | Schematic | Layout |
|---|---|---|---|
| INV | CMOS inverter | [View](docs/figures/schematics/inv.png) | [View](docs/figures/layouts/inv.png) |
| NAND2 | Two-input NAND | [View](docs/figures/schematics/nand2.png) | [View](docs/figures/layouts/nand2.png) |
| NOR2 | Two-input NOR | [View](docs/figures/schematics/nor2.png) | [View](docs/figures/layouts/nor2.png) |
| AND2 | NAND followed by INV | [View](docs/figures/schematics/and2.png) | [View](docs/figures/layouts/and2.png) |
| OR2 | NOR followed by INV | [View](docs/figures/schematics/or2.png) | [View](docs/figures/layouts/or2.png) |
| XOR2 | Two-input exclusive OR | [View](docs/figures/schematics/xor2.png) | [View](docs/figures/layouts/xor2.png) |
| TG | Complementary NMOS/PMOS switch | [View](docs/figures/schematics/tg.png) | [View](docs/figures/layouts/tg.png) |
| D_FLIP_FLOP | Master–slave TG-based DFF | [View](docs/figures/schematics/dff.png) | [View](docs/figures/layouts/dff.png) |
| full_adder_structural | 1-bit full adder | [View](docs/figures/schematics/full_adder.png) | [View](docs/figures/layouts/full_adder.png) |

## 1. MOSFET characterization

NMOS and PMOS DC sweeps characterize drain current versus gate and drain bias. The report studies cutoff, triode and saturation behavior, channel geometry and threshold voltage.

| NMOS output characteristics | PMOS transfer characteristics |
|---|---|
| ![NMOS](docs/figures/devices/nmos_id_vds.png) | ![PMOS](docs/figures/devices/pmos_id_vgs.png) |

[Device characterization data](results/device_characterization.csv) · [Device schematics and plots](docs/figures/devices/)

## 2. Functional simulation

<p align="center"><img src="docs/figures/waveforms/cmos_gates.png" alt="Transient simulation of CMOS logic gates" width="780"></p>

The report demonstrates gate outputs against the four input combinations. The transmission gate and DFF were also simulated; the DFF captures data on the rising clock edge.

| D flip-flop schematic | D flip-flop transient response |
|---|---|
| ![DFF schematic](docs/figures/schematics/dff.png) | ![DFF waveform](docs/figures/waveforms/dff.png) |

## 3. Timing and power characterization

Selected pre-layout mean propagation delays at input A from Chapter 5. Baseline and fanout cases use the report's respective testbenches; the values are not general-purpose timing specifications.

| Gate | Baseline (ps) | With fanout (ps) |
|---|---:|---:|
| INV | 5.92 | 20.46 |
| NAND2 | 7.725 | 35.60 |
| NOR2 | 13.30 | 46.32 |
| AND2 | 17.70 | 46.70 |
| OR2 | 22.87 | 58.82 |
| XOR2 | 15.21 | — |

### DFF timing (Chapter 6)

| Parameter | Original sizing (ps) | 2× W/L (ps) |
|---|---:|---:|
| Setup time | 6 | 4 |
| Hold time | 5 | 6 |
| Clock-to-Q delay | 16.69 | 15.98 |

### Power (Chapter 7)

| Gate | Total (µW) | Static (µW) | Dynamic (µW) |
|---|---:|---:|---:|
| NAND2 | 2.018 | 0.01292 | 2.005 |
| NOR2 | 3.182 | 0.9839 | 2.198 |
| XOR2 | 10.22 | 1.049 | 9.171 |

[Full timing and power datasets](results/) · [Measurement notes](results/README.md)

## 4. Structural Verilog integration

The 1-bit full adder uses two XOR gates, two AND gates and one OR gate. Its outputs implement `sum = a ^ b ^ cin` and `cout = (a & b) | (cin & (a ^ b))`.

| Imported schematic | Functional waveform |
|---|---|
| ![Full adder](docs/figures/schematics/full_adder.png) | ![Full adder waveform](docs/figures/waveforms/full_adder.png) |

[Original Verilog source](rtl/full_adder_structural.v) · [Import and simulation instructions](rtl/README.md)

## 5. Physical design and verification

The physical design stage uses transistor placement, power rails, routing and body contacts, followed by DRC, LVS and RC extraction in Assura. The archive contains extracted views for all nine implemented blocks. The screenshots document course-report results; no new physical verification was performed for this repository.

| NAND2 layout | XOR2 layout | DFF layout |
|---|---|---|
| ![NAND2 layout](docs/figures/layouts/nand2.png) | ![XOR2 layout](docs/figures/layouts/xor2.png) | ![DFF layout](docs/figures/layouts/dff.png) |

| Inverter LVS example | Full adder LVS example |
|---|---|
| ![INV LVS](docs/figures/verification/inv_lvs.png) | ![Full adder LVS](docs/figures/verification/full_adder_lvs.png) |

[All layout figures](docs/figures/layouts/) · [DRC/LVS/RCX evidence](docs/figures/verification/)

## 6. Post-layout simulation

| Cell | Schematic average (ps) | Extracted average (ps) | Increase (ps) |
|---|---:|---:|---:|
| INV | 4.29 | 6.11 | 1.82 |
| NAND2 | 5.18 | 6.32 | 1.14 |
| NOR2 | 8.4 | 11.71 | 3.31 |
| XOR2 | 16.94 | 26.41 | 9.47 |
| AND2 | 12.07 | 16.7 | 4.63 |
| OR2 | 16.24 | 24.24 | 8.00 |
| TG | 1.46 | 1.97 | 0.51 |
| D_FLIP_FLOP | 24.39 | 72.46 | 48.07 |
| full_adder_structural | 49.4 | 81.79 | 32.39 |

<p align="center"><img src="docs/figures/waveforms/inv_post_layout_zoom.png" alt="Inverter schematic versus extracted waveform timing comparison" width="780"></p>

Chapter 10 reports higher extracted delays than schematic delays for all nine blocks under its test setups, consistent with additional parasitic loading. These measurements use different setups from Chapter 5. The OR2 extracted average and delta are recalculated from the reported edge delays because the original table is incomplete/inconsistent; other averages are transcribed. See [results notes](results/README.md) for details.

## Repository structure

```text
CMOS-Standard-Cell-Library-90nm/
├── cadence/
│   ├── standardcell/       # Native OpenAccess cells, testbenches and configs
│   ├── cds.lib.example     # Local library registration template
│   └── README.md           # Setup, cell inventory and portability notes
├── rtl/                   # Original structural Verilog
├── testbench/             # Supplemental self-checking Verilog testbench
├── results/               # Report-derived CSV measurements
├── docs/
│   ├── figures/           # Device, schematic, waveform, layout and verification images
│   └── workflow.md        # Design and reproduction notes
├── .gitattributes
├── .gitignore
└── README.md
```

## Getting started

A licensed Cadence environment, a compatible GPDK90 installation and Assura rule decks are required to open and simulate the transistor-level library. Start with [Cadence setup](cadence/README.md). The PDK and proprietary model/deck files are not distributed. Some archived config views use the older library name `layout`; fix the bindings as explained in the setup guide.

The original Verilog source can also be simulated independently of Cadence. See [RTL instructions](rtl/README.md) for an optional eight-vector self-checking testbench. This supplemental testbench has not been run in the packaging environment.

## Scope and limitations

- This is an academic custom IC design project, not a silicon-measured or sign-off-qualified library.
- Results are from the course report, not a new simulation run. Raw simulation data and full ADE state files were not supplied.
- No complete PVT/slew/load characterization, Liberty `.lib`, LEF or fabrication-ready GDSII is claimed or bundled.
- Native OpenAccess files and original figures are provided for review where sharing is authorized. PDK/tool compatibility and archived view bindings must be verified locally.
- Potential extensions: validate device voltages, reproduce all simulations, characterize across PVT and load/slew, and generate library exchange formats where permitted.

## Contributors and acknowledgment

- [Bùi Ngô Anh Luân](https://github.com/buingoanhluan)
- Võ Gia Triết

- Course:     Analog Integrated Circuit Design Laboratory (AICL413164)
- Department: Faculty of Electrical and Electronics Engineering
- School:     Ho Chi Minh City University of Technology and Education (HCMUTE)
- Supervisor: Assoc. Prof. Dr. Võ Minh Huân. Original report: December 2025 (Vietnamese).

## Sharing and licensing

No open-source license is granted by this repository package. Obtain approval from the project contributors and follow course, institutional and Cadence/PDK redistribution terms before public sharing. The original report contains student IDs and is excluded from Git by default. See [documentation](docs/workflow.md) for its local location and publication precautions.
