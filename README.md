# 16-Bit 160 MHz Sigma-Delta ADC + DAC Combo Macro (SKY130A)

A complete open-source mixed-signal IC design implementing a **16-bit 160 MHz (OSR = 256, 625 kS/s)** 2nd-order $\Delta\Sigma$ ADC and 1-bit $\Delta\Sigma$ DAC combo block in **SkyWater 130 nm (`sky130A`)**, built end-to-end with open-source EDA tools (`iverilog`, `Yosys`, `OpenROAD`, `Magic`, `Netgen`, `ngspice`, `xschem`, and `KLayout`).

---

## Architecture Overview

![sky130_sd16_adcdac Architecture Block Diagram](docs/images/architecture_block_diagram.svg)

- **ADC Path**:
  - `adc_dsm2_3v3` (3.3V Analog): 2nd-order switched-capacitor $\Delta\Sigma$ modulator (`2x ota_3v3`, `5x cap_mim_m3_1`, StrongARM `comp_3v3`, `nonov_clk_3v3`, `1.8V -> 3.3V` and `3.3V -> 1.8V` level shifters, bias generator).
  - `adc_decim_sinc3` (1.8V Digital): 25-bit 3rd-order CIC (`Sinc3`) decimation filter with carry-select accumulators and 3-stage pipelined comb differentiators.
- **DAC Path**:
  - `dac_dsm2` (1.8V Digital): 20-bit 2nd-order Error-Feedback $\Delta\Sigma$ Modulator (EFM2) with 3:2 carry-save reduction and 10+10-bit carry-select adder.
  - `dac_1b_3v3` (3.3V Analog): `1.8V -> 3.3V` cross-coupled level shifter, symmetric 3.3V CMOS driver, and 2nd-order `res_xhigh_po` + `cap_mim_m3_1` reconstruction LPF.
- **Mixed-Signal Noise Isolation**:
  - Outer perimeter double guard rings (`1.50 um` `p+` tap ring tied to `vssa` + `2.60 um` `nwell`/`n+` ring tied to `vdda`).
  - `18 um` digital/analog isolation moat with 3 vertical substrate collector/barrier stripes (`digital p+` | `nwell`/`n+` | `analog p+`).
  - Dedicated `10 um` bottom routing channel for 160 MHz `clk` on `met5` with a coplanar `met5` `vssa` shield.

---

## Verified Key Metrics

| Domain / Check | Result | Artifact / Script |
|---|---|---|
| **Digital-Only Loopback (`dac_dsm2 -> adc_decim_sinc3`)** | `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits` (digital core only) | [`rtl/tb_dig.v`](rtl/tb_dig.v) |
| **Digital P&R (`160 MHz`)** | `195.20 um x 109.16 um` (die), `WNS = 0.00 ns`, `0` DRC, Sinc3 saturated at `65535` | [`openroad/pnr.tcl`](openroad/pnr.tcl) |
| **OTA Post-Layout (`ngspice`)** | `DC gain = 65.70 dB`, `UGBW = 390.8 MHz` (`200 fF` load, 2-stage Miller) | [`ngspice/tb_ota_postlayout.spice`](ngspice/tb_ota_postlayout.spice) |
| **DAC Post-Layout (`ngspice`)** | `vout_avg = 1.6586 V`, `vout_pp = 86.4 mV` (`55.8 pA` static, non-inverting) | [`ngspice/tb_dac_postlayout.spice`](ngspice/tb_dac_postlayout.spice) |
| **ADC Post-Layout (`ngspice`)** | DC sweep tracks input: `0.825 V -> 33.6%`, `1.65 V -> 55.9%`, `2.475 V -> 74.6%` | [`ngspice/tb_adc_postlayout.spice`](ngspice/tb_adc_postlayout.spice) |
| **Analog LVS (`Netgen`)** | `ota_3v3`, `dac_1b_3v3`, `comp_3v3`, and `adc_dsm2_3v3` (`31/31` devices & nets) match uniquely (`0` property errors) | [`build/adc_dsm2_3v3_lvs.out`](build/adc_dsm2_3v3_lvs.out) |
| **Top-Level Die & KLayout DRC** | `404.58 um x 161.24 um` (`0.06523 mm^2`), **0** `sky130A_mr.drc` violations | [`build/klayout_drc_final.lyrdb`](build/klayout_drc_final.lyrdb) |
| **Hard Macro & BEOL Check** | `46 / 46` perimeter pins (`5.30 um` top pitch), `vccd` wired to ADC & DAC, **0** shorts, **0** DRC | [`macro/sky130_sd16_adcdac/README.md`](macro/sky130_sd16_adcdac/README.md) |

---

## Physical Layout & Output Characteristics

### Full Macro Layout (`404.580 um x 161.240 um`)
*1.8V digital core (left), 18 um 3-stripe isolation moat (center), 3.3V DAC & ADC analog macros (right), outer double guard rings, and 46 perimeter-exposed pins:*

![Full Macro Physical Layout](docs/images/macro_layout.png)

### Digital Core P&R Layout (OpenROAD GUI, `192.27 um x 107.55 um`)
*Placed and routed `1.8 V` digital core (`sky130_fd_sc_hd`, `160 MHz`, `87%` utilization, `0` DRC violations):*

![Digital Core OpenROAD GUI](docs/images/openroad_digital.png)

### Analog Domain, Guard Rings & Isolation Moat (Zoom)
*Detailed view of `dac_1b_3v3` (top), `adc_dsm2_3v3` (bottom), the 3-stripe substrate moat (`p+ | nwell | p+`), `met4` analog input buses, and `met5` shielded `clk` channel:*

![Analog Domain and Isolation Moat Zoom](docs/images/analog_moat_zoom.png)

### Digital Core Waveform Simulation (GTKWave, `160 MHz`)

![Digital Core GTKWave Simulation](docs/images/gtkwave_digital.png)

### Digital-Only Loopback FFT (`dac_dsm2 -> adc_decim_sinc3`, `160 MHz`, `OSR = 256`, `Fs = 625 kS/s`)

![Digital-Only Loopback FFT Spectrum](docs/images/xschem_loopback_fft.png)

### Sinc3 Full-Scale All-Ones Saturation Check (`iverilog`)

![Sinc3 Full-Scale Saturation](docs/images/sinc3_saturation.png)

### Top-Level Schematic & Post-Layout SPICE Outputs (`ngspice`)

![Xschem Top-Level Schematic](docs/images/xschem_schematic.png)

![Post-Layout ADC DC Sweep Waveform](docs/images/xschem_spice_output.png)

![Post-Layout DAC Transient and DC Static Current](docs/images/xschem_dac_tran.png)

![Post-Layout 2-Stage Miller OTA AC Response](docs/images/xschem_ota_ac.png)

![Post-Layout StrongARM Comparator Polarity Check](docs/images/comp_postlayout_tran.png)

---

## Repository Structure

```text
ADC_DAC/
├── Makefile                 # End-to-end reproducible build & verification targets
├── README.md                # Top-level overview & quick start
├── .spiceinit               # ngspice SKY130A initialization (copied from PDK spinit)
├── rtl/                     # 1.8V Digital RTL (Sinc3 decimator, EFM2 DAC, testbench)
├── openroad/                # Yosys synthesis, SDC constraints, OpenROAD P&R Tcl
├── ngspice/                 # Schematic & post-layout SPICE testbenches + FFT analyzer
├── magic/                   # Procedural Magic analog macro builders & DEF->GDS export
├── klayout/                 # Top-level Python/pya chip assembly, guard rings & routing
├── xschem/                  # Xschem schematics and symbols
├── docs/                    # Architecture, EDA flow, and verification summary
├── macro/sky130_sd16_adcdac/     # Self-contained hard macro IP (GDS, LEF, Liberty, Verilog stub)
└── build/                   # Generated GDS, LEF, DEF, SPICE netlists, and LVS/DRC reports
```

---

## Quick Start

Ensure `sky130A` PDK is installed at `/home/PDKs/sky130A` (or pass `SKY130_PDK=/path/to/sky130A` to `make`).

```bash
# 1. Run RTL behavioral loopback simulation
make sim-rtl

# 2. Run schematic-level analog ngspice verification
make sim-analog

# 3. Synthesize & P&R digital core, then export GDS
make pnr def2gds

# 4. Build analog Magic layouts, extract SPICE, and run Netgen LVS
make analog-layout

# 5. Run post-layout ngspice simulations (OTA, DAC, ADC)
make sim-postlayout

# 6. Assemble top-level combo chip with guard rings & run KLayout DRC
make assemble drc

# 7. Export self-contained hard macro IP copy (GDS, LEF) & verify DRC
make macro
```

---

## Detailed Documentation

- [`docs/DATASHEET.md`](docs/DATASHEET.md) — Formal IP datasheet (operating conditions, 46-pin table, electrical/timing specs, packaging).
- [`docs/DESIGN_REPORT.md`](docs/DESIGN_REPORT.md) — Full mixed-signal design report (digital/analog architecture, P&R, guard rings, macro export).
- [`docs/OUTPUT_CHARACTERISTICS_REPORT.md`](docs/OUTPUT_CHARACTERISTICS_REPORT.md) — Loopback FFT, schematic/post-layout `ngspice`, DRC, LVS, and connectivity verification report.
- [`docs/DESIGN_SUMMARY.md`](docs/DESIGN_SUMMARY.md) — Concise specification and measured results sheet.
- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — Circuit-level architecture, mixed-signal floorplan, and noise-isolation strategy.
- [`docs/FLOW_AND_VERIFICATION.md`](docs/FLOW_AND_VERIFICATION.md) — Full EDA flow, LVS/DRC methodology, and tapeout readiness notes.
- Module guides: [`rtl/README.md`](rtl/README.md), [`openroad/README.md`](openroad/README.md), [`ngspice/README.md`](ngspice/README.md), [`magic/README.md`](magic/README.md), [`klayout/README.md`](klayout/README.md), [`xschem/README.md`](xschem/README.md), [`macro/sky130_sd16_adcdac/README.md`](macro/sky130_sd16_adcdac/README.md).

---

## License

This design is published under a **Source-Available Non-Commercial IP License** ([`LICENSE`](LICENSE)):
- **Allowed**: Public viewing, cloning, simulation, and non-commercial academic/educational evaluation with attribution.
- **Reserved**: Commercial silicon fabrication, ASIC tapeout, and commercial redistribution require a separate written license from the author (`dishanpanchigar@gmail.com`).

---

## Acknowledgments / Disclosure

This design, including its physical layout automation, verification scripts, and documentation, is **AI-assisted** (developed with the assistance of AI EDA/coding tools and verified against open-source SKY130A toolchains).
