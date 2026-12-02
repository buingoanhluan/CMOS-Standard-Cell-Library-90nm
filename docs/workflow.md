# Design and verification workflow

Based on the ten chapters of the original course report (December 2025).

| Chapters | Work | Evidence |
|---|---|---|
| 1–2 | NMOS/PMOS DC sweeps; threshold and on/off currents | [Device plots](figures/devices/), [CSV](../results/device_characterization.csv) |
| 3–4 | CMOS gate and transmission-gate DFF functional simulation | [Schematics](figures/schematics/), [waveforms](figures/waveforms/) |
| 5–6 | Gate propagation delay, fanout, DFF setup/hold/clock-to-Q | [Timing data](../results/) |
| 7 | Static, total and dynamic power for NAND, NOR, XOR | [Power data](../results/power.csv) |
| 8 | Import structural full adder, create and simulate testbench | [Verilog](../rtl/), [adder waveform](figures/waveforms/full_adder.png) |
| 9 | Layout XL, placement/routing, taps, DRC | [Layouts](figures/layouts/), [DRC screenshots](figures/verification/) |
| 10 | Assura LVS, RCX, extracted view, post-layout simulation | [Post-layout data](../results/post_layout_delay.csv), [LVS/RCX examples](figures/verification/) |

## Repeat a simulation

Open the relevant schematic testbench in ADE with Spectre. Configure supplies, source waveforms, temperature and model files to match the desired experiment. For timing measurements, use corresponding 50%-supply crossings and select the correct input arc and output transition. Compare fanout only at the same stimulus and bias. For DFF timing, sweep data arrival relative to the active clock edge and specify a stable-output acceptance criterion. For power, specify stimulus, time window and idle state; use a consistent sign convention for supply current. Raw PSF data and complete ADE state files were not supplied.

## Physical verification

Run Assura DRC against the installed GPDK90 rules; fix reported violations. Run LVS to compare the layout to the corresponding schematic, then RCX with the desired extraction setup (the report uses RC extraction and VSS! as reference). Inspect the extracted view. Configure the DUT view in Hierarchy Editor and repeat the same transient simulation for both schematic and extracted views. Save measurement settings and results for traceability. Existing screenshots are evidence from the course report, not a new sign-off run.

## Original report

The original Vietnamese report is included in the download under `private/final_report_vi.docx`, but excluded from Git by default because the cover contains student IDs and the report includes personal/project information. Publish a reviewed, redacted copy separately if the team and course policy permit it. The figures in this repository were extracted from the report; confirm sharing permission before making the repository public.
