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
| **`nonov_clk_3v3`** | **`DEAD_12 = +536.3 ps`**, **`DEAD_21 = +535.8 ps`** | `160 MHz`, `20 fF` load (`phi1_w = 2.53 ns`, `phi2_w = 2.65 ns`, zero overlap) |
| **`ota_3v3`** (`200 fF` load) | **`DC gain = 65.83 dB`**, **`UGBW = 316.2 MHz`**, **`PM = +57.4°`** | Real on-chip bias (`XR_bias l=10.0` -> `vbias = 1.046 V`, `I_tot = 229.3 uA`), `C_c = 12x12 um`, `R_z = 1.5 um` |
| **`dac_1b_3v3`** (`160 MHz`, 50% duty) | `vout_avg = 1.729 V`, **`vout_pp = 4.42 mV`** (`800..1000 ns`) | DC check: `0 V -> 0.000 V`, `1.8 V -> 3.300 V`, static `I_VDDA = 54.2 pA` |
| **`comp_3v3`** | `inp=2.0 V -> q=3.300 V, qb=0.000 V`; `inp=1.3 V -> q=0.000 V, qb=3.300 V` | `inn = 1.65 V`, `160 MHz` StrongARM + SR latch |
| **`adc_dsm2_3v3`** (`160 MHz` DC sweep) | `0.825 V -> 26.0%`, `1.65 V -> 54.5%`, `2.475 V -> 72.9%` duty | `50..400 ns` (`350 ns` window), rail-to-rail `0..1.8 V` `adc_bs_1v8` |

---

## 2b. Continuous-Time PWL Post-Layout Mixed-Signal Co-Simulation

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

> **DRC Mode Note**: KLayout `sky130A_mr.drc` defaults to `feol=false beol=false offgrid=false`. Both default and full signoff (`feol=true beol=true offgrid=true`) results are reported below. Replacing `magic/def2gds.tcl` with [`klayout/def2gds.py`](../klayout/def2gds.py) and fixing Magic via enclosures, gate `mcon` duplication, `nwell` merges, `met5` width, and macro pin fanout reduced total full-DRC items by **95.0%** (`4,431 -> 220` die, `4,467 -> 220` macro).

| Check | Tool / Rule Deck | Target | Result | Report / Artifact |
|---|---|---|---|---|
| **Digital Route DRC** | OpenROAD | `build/adc_dac_dig_core.def` | **0** violations | [`build/dig_route_drc.rpt`](../build/dig_route_drc.rpt) |
| **Digital Core Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/adc_dac_dig_core.gds` (`klayout/def2gds.py`) | **1** item (`li.6` on `VIA_L1M1_PR_MR` local origin; down from `3,686`) | `make def2gds` |
| **Analog `ota_3v3` Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/ota_3v3.gds` | **1** item (PDK-only `urpm.1a`) | `magic/build_analog_macros.tcl` |
| **Analog `dac_1b_3v3` Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/dac_1b_3v3.gds` | **17** items (down from `124`; `0` `ct.1_b`/`m2.5`/`via2.5`/`via.5a`/`nwell.2a`) | `magic/build_analog_macros.tcl` |
| **Top-Level Die Default DRC** | KLayout `sky130A_mr.drc` (default) | `build/sky130_sd16_adcdac.gds` | **0** violations | [`build/klayout_drc_final.lyrdb`](../build/klayout_drc_final.lyrdb) |
| **Top-Level Die Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/sky130_sd16_adcdac.gds` | **220** items (`m3.2`: 80, `m2.2`: 60, `m3.1`: 40, `m4.2`: 36, `urpm.1a`: 3, `li.6`: 1) | `make drc-full` |
| **Hard Macro Full DRC** | KLayout `sky130A_mr.drc` (full) | `macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds` | **220** items (**`+0`** added by `export_macro.py`!) | `make macro` |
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
