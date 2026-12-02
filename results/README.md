# Results and provenance

The CSV files are transcriptions of tables and numerical observations in the December 2025 course report, not newly run simulations. Values apply only to the documented test conditions; no PVT sweep or Liberty characterization is asserted.

| Dataset | Report chapter | Contents |
|---|---|---|
| [device_characterization.csv](device_characterization.csv) | 1–2 | Vth and drain current versus bias; signed PMOS currents |
| [gate_delay.csv](gate_delay.csv) | 5 | Input-specific propagation delays, baseline and fanout where reported |
| [dff_timing.csv](dff_timing.csv) | 6 | Setup, hold and clock-to-Q before/after 2x W/L |
| [power.csv](power.csv) | 7 | NAND, NOR and XOR power; all columns in µW |
| [post_layout_delay.csv](post_layout_delay.csv) | 10 | Schematic/extracted rising, falling and average delays |

Chapter 5 and Chapter 10 are distinct simulation setups; do not directly compare those tables as though the conditions were identical. No XOR fanout result was tabulated in Chapter 5. The OR2 average extracted delay is missing in the report and its delta (24.23 ps) is inconsistent with its edge delays. The CSV uses 24.24 ps (23.89 and 24.58 ps averaged, rounded) and 8.00 ps delta from the reported schematic average of 16.24 ps; rounded values may differ by 0.01 ps depending on rounding order. Other small rounding differences are retained as reported; the delta column is computed from the displayed averages. The DFF post-layout average delay is not assumed to be the same measurement as Chapter 6 clock-to-Q. Power is preserved as reported rather than treated as a general cell specification.

The report uses 1.8 V in examples with devices labeled `nmos1v`/`pmos1v`. This is an experimental condition recorded by the authors, not a recommended operating voltage. Review device ratings, models and process rules before reusing results or claiming reliability.
