# Output Characteristics & Signoff Verification Report

This report summarizes all measured simulation outputs, physical DRC checks, LVS results, and top-level connectivity verification for `sky130_sd16_adcdac`.

---

## 1. Digital-Only Loopback Characteristics (`dac_dsm2 -> adc_decim_sinc3`)

> **Scope Note**: The loopback metrics below characterize the **1.8 V digital modulator + Sinc3 decimator only** (`dac_dsm2` directly feeding `adc_decim_sinc3`) and do not include analog ADC/DAC non-idealities.

| Simulation | Configuration | Measured Output | Source |
|---|---|---|---|
| **Behavioral Digital Loopback (`iverilog`)** | `rtl/tb_dig.v`, `160 MHz`, `OSR = 256` (`1099` decimated samples) | `SNDR = 94.33 dB`, `SFDR = 104.10 dB`, `ENOB = 15.38 bits` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Post-Route Gate-Level Loopback (`iverilog`)** | `build/adc_dac_dig_core_pnr.v` + `rtl/tb_dig.v`, 1024-pt FFT | `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Sinc3 Full-Scale Saturation (`iverilog`)** | Constant all-`1` bitstream input | `adc_data = 65535` (`16'hFFFF`, saturated cleanly) | [`rtl/adc_decim_sinc3.v`](../rtl/adc_decim_sinc3.v) |

---

## 2. Analog Post-Layout `ngspice` Characteristics (`tt`, `25°C`)

| Block | Post-Layout Extracted (`build/*_mag.spice`) | Key Conditions / Notes |
|---|---|---|
| **`nonov_clk_3v3`** | **`DEAD_12 = +534.4 ps`**, **`DEAD_21 = +533.7 ps`** | `160 MHz`, `20 fF` load (zero overlap across all PVT & MC) |
| **`ota_3v3`** (`200 fF` load) | **`DC gain = 65.87 dB`**, **`UGBW = 281.4 MHz`**, **`PM = +63.49°`** | Real `1p41` on-chip bias (`XR_bias l=20.4` -> `vbias = 1.048 V`, `I_tot = 230.2 uA`), `C_c = 12x12 um`, `R_z = 1p41 l=3.07 um` |
| **`dac_1b_3v3`** (`160 MHz`, 50% duty) | `vout_avg = 1.729 V`, **`vout_pp = 4.45 mV`** (`800..1000 ns`) | `1p41` LPF (`l=40.8 um`); DC `0->0.000 V`, `1.8->3.300 V`, static `I_VDDA = 54.2 pA` |
| **`comp_3v3`** | `inp=2.0 V -> q=3.300 V, qb=0.000 V`; `inp=1.3 V -> q=0.000 V, qb=3.300 V` | `inn = 1.65 V`, `160 MHz` StrongARM + SR latch |
| **`adc_dsm2_3v3`** (`160 MHz` DC sweep, `C_f1=14x14 um`) | `0.70 V -> 24.0%`, `0.825 V -> 28.6%`, `1.65 V -> 52.7%`, `2.475 V -> 72.9%`, `2.60 V -> 77.0%` | **`int1 ∈ [+0.145, +3.091] V`**, **`int2 ∈ [+0.229, +2.518] V`** (zero clipping or low-input undershoot) |

---

## 2a. Post-Layout Coherent Sine-Wave Mixed-Signal FFT (`adc_dsm2_3v3`)

Long `28.0 us` transient (`2.4 us` startup skipped, `4,096` clock cycles at `f_clk = 160 MHz`, `J = 3` coherent cycles -> `f_in = 117.1875 kHz`, `V_in = 1.65 +/- 0.80 V` -> `0.85..2.45 V`):
- **Internal swing**: `int1 ∈ [+0.308, +2.945] V`, `int2 ∈ [+0.335, +2.750] V`, mean bitstream = `0.4978`.
- **Harmonics (rel. to fundamental bins 2..4)**: `HD2 = -30.28 dBc`, `HD3 = -25.34 dBc`, `HD4 = -32.66 dBc`, `HD5 = -43.80 dBc`.
- **Measured noise-shaping slope**: `~+25 dB/dec` (`0.6..2.0 MHz: -54.40`, `2..6 MHz: -48.98`, `6..20 MHz: -35.11`, `20..70 MHz: -22.99 dBc/bin`).

| Bandwidth / OSR | `SNDR` (dB) | `SFDR` (dB) | `SNR` excl. `HD2–HD5` (dB) | `ENOB` (SNDR) | Notes |
|---|---:|---:|---:|---:|---|
| `OSR = 16` (`5.00 MHz`) | `22.35` | `27.09` | `28.62` | `3.42 b` | Spur @ bin `9` (`HD3`) |
| `OSR = 32` (`2.50 MHz`) | `23.12` | `27.09` | `33.69` | `3.55 b` | Exact `Sinc3` OSR=32: `23.48 dB` / `3.61 b` |
| `OSR = 64` (`1.25 MHz`) | `23.29` | `27.09` | `36.26` | `3.58 b` | Spur @ bin `9` (`HD3`) |
| `OSR = 128` (`625 kHz`) | `23.52` | `27.09` | *(bin-limited)* | `3.61 b` | Longer FFT (`>=16k`) needed to separate `HD2–5` |
| `OSR = 256` (`312.5 kHz`) | `28.43` | `32.07` | *(bin-limited)* | `4.43 b` | Spur @ bin `6` (`HD2`) |

> **Honest Interpretation**: Unlike the ideal digital-only loopback (`94.27 dB`), the real transistor-level post-layout ADC is **harmonic-limited** (`HD3 = -25.3 dBc`, `HD2 = -30.3 dBc`) due to its single-ended non-bootstrapped transmission-gate switches, reduced integrator-1 gain (`C_f1 = 392 fF`, trimmed for rail safety), and `f_clk / UGBW = 0.57` finite settling margin. Improving analog ENOB past 10 bits requires a differential architecture, bootstrapped sampling switches, and higher OTA UGBW/gain.

![Post-Layout ADC Coherent Sine-Wave FFT](images/dynamic_adc_fft.png)

---

## 2b. Post-Layout PVT Corners & `tt_mm` Monte Carlo (`N = 20`)

### `ota_3v3` PVT Corners (`200 fF`, real `1p41` `XR_bias`)
| Corner | Temp (°C) | `V_DDA` (V) | DC Gain (dB) | UGBW (MHz) | Phase Margin (°) | `V_bias` (V) | `I_vdda` (uA) |
|---|---:|---:|---:|---:|---:|---:|---:|
| `tt` | `25` | `3.30` | `65.87` | `281.41` | `+63.49` | `1.048` | `230.2` |
| `ss` | `125` | `2.97` | `62.39` | `140.66` | `+64.39` | `1.034` | `222.2` |
| `ff` | `-40` | `3.63` | `68.15` | `541.99` | `+35.64` | `1.044` | `242.0` |
| `sf` | `25` | `3.30` | `65.42` | `278.29` | `+57.77` | `0.980` | `239.4` |
| `fs` | `25` | `3.30` | `66.02` | `277.27` | `+69.49` | `1.117` | `221.1` |
| `tt` | `125` | `2.97` | `62.40` | `159.92` | `+68.14` | `0.981` | `230.0` |
| `tt` | `-40` | `3.63` | `68.21` | `464.38` | `+40.21` | `1.093` | `236.1` |

### `nonov_clk_3v3` & `dac_1b_3v3` PVT Corners (`160 MHz`)
| Corner | Temp (°C) | `V_DDA` (V) | `DEAD_12` (ps) | `DEAD_21` (ps) | `dac vout_avg` (V) | `dac vout_pp` (mVpp) |
|---|---:|---:|---:|---:|---:|---:|
| `tt` | `25` | `3.30` | `+534.4` | `+533.7` | `1.7289` | `4.45` |
| `ss` | `125` | `2.97` | `+883.6` | `+881.5` | `1.6272` | `3.17` |
| `ff` | `-40` | `3.63` | `+358.7` | `+358.7` | `1.8424` | `6.62` |
| `sf` | `25` | `3.30` | `+576.0` | `+575.9` | `1.7528` | `4.50` |
| `fs` | `25` | `3.30` | `+508.3` | `+507.2` | `1.7269` | `4.47` |

### Monte Carlo Mismatch (`tt_mm`, `N = 20`, 100% Yield)
- **`ota_3v3` (closed-loop DC servo `L=1e6 H, C=1e6 F`)**: `DC gain = 66.03 ± 0.11 dB`, `UGBW = 274.95 ± 9.30 MHz`, `PM = +64.47 ± 0.95°`, `V_os = +0.03 ± 4.22 mV` (`[-7.29, +7.45] mV`), `I_vdda = 229.45 ± 3.51 uA`. *(Open-loop uncalibrated mismatch swings `out` into the rails — expected for a `66 dB` OTA without DC feedback.)*
- **`nonov_clk_3v3` (`160 MHz`, `20 fF`)**: `DEAD_12 = 535.0 ± 4.0 ps` (min `+527.0 ps`), `DEAD_21 = 532.7 ± 3.6 ps` (min `+527.2 ps`), **0 overlaps**.

![Post-Layout PVT and Monte Carlo Summary](images/pvt_mc_summary.png)

---

## 2c. Continuous-Time PWL Post-Layout Mixed-Signal Co-Simulation *(pre-trim baseline, `C_f1 = 10x10 um`)*

End-to-end 5-point sweep chaining the real **gate-level P&R digital core** (`build/adc_dac_dig_core_pnr.v`) and **Magic-extracted post-layout SPICE macros** (`build/dac_1b_3v3_mag.spice`, `build/adc_dsm2_3v3_mag.spice`) at `160 MHz`, passing the **actual continuous-time `dac_vout_3v3(t)` PWL waveform with switching ripple** directly into `adc_dsm2_3v3`:

| `dac_data` | `dac_duty` | `dac_vout_3v3` (avg) | `dac_vout_pp` | `adc_duty` | `adc_data` (`Sinc3`) | `int1` Swing | `int2` Swing |
|---|---|---|---|---|---|---|---|
| `0x2000` (`8192`) | `0.2148` | `0.712 V` | `335.0 mV` | `0.2188` | `14336` | `[-0.12, 1.96] V` | `[0.28, 2.36] V` |
| `0x4000` (`16384`) | `0.3047` | `1.026 V` | `362.1 mV` | `0.3242` | `21248` | `[-0.12, 2.06] V` | `[0.37, 2.38] V` |
| `0x8000` (`32768`) | `0.4961` | `1.655 V` | `146.3 mV` | `0.5156` | `33791` | `[1.00, 2.64] V` | `[0.78, 2.60] V` |
| `0xC000` (`49152`) | `0.6836` | `2.276 V` | `172.4 mV` | `0.6523` | `42751` | `[1.26, 3.24] V` | `[0.82, 2.80] V` |
| `0xE000` (`57344`) | `0.7734` | `2.580 V` | `184.5 mV` | `0.7500` | `49151` | `[1.73, 3.24] V` | `[0.91, 2.54] V` |

- **End-to-end linear fit (`dac_data -> adc_data`)**: slope = `0.6923` (ideal `0.7500`), offset = `+9571 LSB` (ideal `+8192`), `R² = 0.99521`, max deviation from linear fit = `2.34% FS`.
- **Post-layout ADC linear fit (`dac_vout -> adc_duty`)**: slope = `0.2776 /V` (ideal `0.3030 /V`), offset = `+0.0342`, `R² = 0.99556`, max error vs ideal `V/3.3` = `3.74% FS`.
- *Note*: `dac_vout_pp` reflects the `1.0 us` startup prefix switching into the 256-bit `dac_dsm2` block; standalone steady-state `160 MHz` 50%-duty ripple (`800..1000 ns`) is `4.42 mVpp`. Each `adc_bs` 256-bit frame is repeated `4x` to settle the gate-level `Sinc3` decimator.

---

## 3. Physical DRC & Connectivity Verification

> **DRC Mode Note**: Both default and full signoff (`feol=true beol=true offgrid=true`) KLayout `sky130A_mr.drc` runs are **`0` violations** across the digital core (with full `sky130_fd_sc_hd.gds` silicon embedded via `macro_resolution_mode = 2`), all analog macros (`res_xhigh_po_1p41`), the top-level die, and the exported hard macro — down from `4,431` / `4,467` full-DRC items.

| Check | Tool / Rule Deck | Target | Result | Report / Artifact |
|---|---|---|---|---|
| **Digital Route DRC** | OpenROAD | `build/adc_dac_dig_core.def` | **0** violations | [`build/dig_route_drc.rpt`](../build/dig_route_drc.rpt) |
| **Digital Core Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/adc_dac_dig_core.gds` (`macro_resolution_mode = 2`) | **0** violations (down from `3,686`; real stdcell silicon) | `make def2gds` |
| **Analog `ota_3v3` Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/ota_3v3.gds` (`1p41` `R_z`) | **0** violations | `magic/build_analog_macros.tcl` |
| **Analog `dac_1b_3v3` Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/dac_1b_3v3.gds` (`1p41` LPF) | **0** violations (down from `124`) | `magic/build_analog_macros.tcl` |
| **Analog `adc_dsm2_3v3` Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/adc_dsm2_3v3.gds` (`1p41`, `C_f1=14x14`) | **0** violations | `magic/build_adc_dsm2.tcl` |
| **Top-Level Die Default DRC** | KLayout `sky130A_mr.drc` (default) | `build/sky130_sd16_adcdac.gds` | **0** violations | [`build/klayout_drc_final.lyrdb`](../build/klayout_drc_final.lyrdb) |
| **Top-Level Die Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/sky130_sd16_adcdac.gds` | **0** violations (down from `4,431`) | `make drc-full` |
| **Hard Macro Full DRC** | KLayout `sky130A_mr.drc` (full) | `macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds` | **0** violations (down from `4,467`) | `make macro` |
| **`met5` Inter-Block Isolation** | KLayout `pya.Region(72,20).merged()` | Die & Macro GDS | **6 distinct polygons** (`clk`, `adc_bs`, `dac_bs`, `vccd`, `adc_vdda`, `shield`), **0** shorts | Verified directly |
| **BEOL Pin Connectivity & Shorts** | KLayout `pya.Region` direct overlap | `macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds` | **63 / 63** pin shapes contacting metal (**46** unique pins), **0** top-level shorts | Verified directly |

---

## 4. Netgen LVS Summary (`build/*_lvs.rpt`)

| Cell | Status | Notes |
|---|---|---|
| `ota_3v3` | **PASS** | `Circuits match uniquely` |
| `dac_1b_3v3` | **PASS** | `Circuits match uniquely` |
| `comp_3v3` | **PASS** | `Circuits match uniquely` |
| `nonov_clk_3v3` | **PASS** | `Circuits match uniquely` |
| `ls_lv2hv_1v8_3v3` | **PASS** | `Circuits match uniquely` |
| `ls_hv2lv_3v3_1v8` | **PASS** | `Circuits match uniquely` |
| `tgate_3v3` | **PASS** | `Circuits match uniquely` |
| `nand2_3v3` | **PASS** | `Circuits match uniquely` |
| `inv_3v3` | **PASS** | `Circuits match uniquely` |
| `adc_dsm2_3v3` | **PASS** | `Circuits match uniquely` (`31/31` devices, `31/31` nets, `0` property errors) |

---

## 5. Known Gaps Before Foundry Tapeout

1. **Full-Chip Mixed-Signal Co-Simulation & Signoff**: Run a long (4096+ cycle) transistor-level mixed-signal FFT (`adc_dsm2_3v3` + `dac_1b_3v3` + digital core) to characterize full analog+digital ENOB/SNDR, plus add an ESD/I/O padframe (`sky130_fd_io`), sealring, metal-density fill, antenna checks on `met5`, PVT/Monte Carlo corners, and unified full-chip Netgen LVS.
