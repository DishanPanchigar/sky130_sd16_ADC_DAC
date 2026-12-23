# Output Characteristics & Signoff Verification Report

This report summarizes all measured simulation outputs, physical DRC checks, LVS results, and top-level connectivity verification for `sky130_sd16_adcdac`.

---

## 1. Digital & Mixed-Signal Loopback Characteristics

| Simulation | Configuration | Measured Output | Source |
|---|---|---|---|
| **Behavioral RTL Loopback (`iverilog`)** | `rtl/tb_dig.v`, `160 MHz`, `OSR = 256` (`1099` decimated samples) | `SNDR = 94.33 dB`, `SFDR = 104.10 dB`, `ENOB = 15.38 bits` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Post-Route Gate-Level Loopback (`iverilog`)** | `build/adc_dac_dig_core_pnr.v` + `rtl/tb_dig.v`, 1024-pt FFT | `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |

---

## 2. Analog Schematic vs. Post-Layout `ngspice` Characteristics (`tt`, `25°C`)

| Block | Schematic (`ngspice/tb_analog.spice`) | Post-Layout Extracted (`ngspice/tb_*_postlayout.spice`) |
|---|---|---|
| **`ota_3v3`** (`200 fF` load) | `DC gain = 26.465 dB`, `UGBW = 445.39 MHz` | `DC gain = 25.86 dB`, `UGBW = 1.658 GHz` |
| **`dac_1b_3v3`** (`160 MHz`, 50% duty) | `dac_vout_avg = 1.65093 V` | `vout_avg = 1.856 V`, `vout_pp = 74.5 mV` |
| **`adc_dsm2_3v3`** (`160 MHz`, `50..500 ns`) | `adc_bs_1v8` toggles `0V <-> 1.8V`; `int1`, `int2` bounded in `0..3.3V` | `bs_min = -0.072 V`, `bs_max = 1.885 V`, `bs_avg = 0.615 V` |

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
| `adc_dsm2_3v3` | **Topological Match** | Matches `31/31` devices and `31/31` nets against `ngspice/analog_blocks.spice`; differs only in `ota_3v3` `w=64` vs `w=16` property and `res_xhigh_po_0p69` vs generic `res_xhigh_po` |

---

## 5. Known Gaps Before Foundry Tapeout

1. **OTA Gain**: `ota_3v3` achieves `25.86 dB` post-layout DC gain; upgrading to a `50–60+ dB` folded-cascode or two-stage Miller OTA is recommended to suppress integrator leakage for >12–14 ENOB analog linearity.
2. **Full-Chip Signoff**: Add an ESD/I/O padframe (`sky130_fd_io`), sealring, metal-density fill, antenna checks on `met5`, long (4096+ cycle) transistor-level mixed-signal FFT, PVT/Monte Carlo corners, and unified full-chip Netgen LVS.
