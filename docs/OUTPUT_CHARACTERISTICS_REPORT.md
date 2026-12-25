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

## 2. Analog Schematic vs. Post-Layout `ngspice` Characteristics (`tt`, `25°C`)

| Block | Schematic (`ngspice/analog_blocks.spice`) | Post-Layout Extracted (`ngspice/tb_*_postlayout.spice`) |
|---|---|---|
| **`ota_3v3`** (`200 fF` load) | `DC gain = 59.35 dB`, `UGBW = 630.7 MHz` (`67.92 dB` in `tb_analog.spice`) | `DC gain = 65.70 dB`, `UGBW = 390.8 MHz` |
| **`dac_1b_3v3`** (`160 MHz`, 50% duty) | `dac_vout_avg = 1.6509 V` | `vout_avg = 1.6586 V`, `vout_pp = 86.4 mV` (`0V->1.67 nV`, `1.8V->3.300 V`, `55.8 pA` static) |
| **`comp_3v3`** (`inp=2.0 V, inn=1.65 V`) | `q = 3.30 V`, `qb = 0 V` | `vq_hi = 3.3000 V`, `vqb_hi = 1.43 uV` |
| **`adc_dsm2_3v3`** (`160 MHz` DC sweep) | `0.825 V -> 30.9%`, `1.65 V -> 58.4%`, `2.475 V -> 76.1%` duty | `0.825 V -> 33.6%`, `1.65 V -> 55.9%`, `2.475 V -> 74.6%` duty (`50..400 ns`) |

---

## 3. Physical DRC & Connectivity Verification

| Check | Tool / Rule Deck | Target | Result | Report / Artifact |
|---|---|---|---|---|
| **Digital Route DRC** | OpenROAD | `build/adc_dac_dig_core.def` | **0** violations | [`build/dig_route_drc.rpt`](../build/dig_route_drc.rpt) |
| **Analog Macro Magic DRC** | Magic `sky130A.tech` | `ota_3v3`, `dac_1b_3v3`, `adc_dsm2_3v3` + 7 subcells | **0** errors, **0** port shorts | `magic/build_analog_macros.tcl` |
| **ADC Macro KLayout DRC** | KLayout `sky130A_mr.drc` | `build/adc_dsm2_3v3.gds` | **0** violations | [`build/adc_dsm2_3v3_klayout_drc.lyrdb`](../build/adc_dsm2_3v3_klayout_drc.lyrdb) |
| **Top-Level Die KLayout DRC** | KLayout `sky130A_mr.drc` | `build/sky130_sd16_adcdac.gds` | **0** violations | [`build/klayout_drc_final.lyrdb`](../build/klayout_drc_final.lyrdb) |
| **Hard Macro KLayout DRC** | KLayout `sky130A_mr.drc` | `macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds` | **0** violations | [`macro/sky130_sd16_adcdac/macro_drc.lyrdb`](../macro/sky130_sd16_adcdac/macro_drc.lyrdb) |
| **BEOL Pin Connectivity & Shorts** | KLayout `LayoutToNetlist` (`met1..met5`, `capm`-aware) | `macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds` | **46 / 46** distinct pin nets, **0** unconnected, **0** shorts | Verified via KLayout `l2n` |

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
