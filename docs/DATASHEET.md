# Datasheet: `sky130_sd16_adcdac`
## 16-Bit 160 MHz Mixed-Signal Sigma-Delta ADC + DAC Hard Macro (SKY130A)

**Document Version**: 1.3  
**Technology**: SkyWater 130 nm (`sky130A`: `sky130_fd_sc_hd` 1.8 V + `g5v0d10v5` 3.3 V)  
**Macro Dimensions**: `432.410 um x 202.700 um` (`87,649.5 um^2 = 0.08765 mm^2`)  

---

## 1. General Description

`sky130_sd16_adcdac` is a mixed-signal, dual-supply (`1.8 V` digital / `3.3 V` analog) 16-bit Sigma-Delta ($\Delta\Sigma$) Analog-to-Digital and Digital-to-Analog Converter hard macro in SkyWater 130 nm (`sky130A`). Operating from a single `160 MHz` master clock with an oversampling ratio (`OSR`) of `256`, it delivers a `625 kS/s` 16-bit PCM data rate (`~312.5 kHz` Nyquist signal bandwidth).

The macro integrates a 2nd-order `3.3 V` switched-capacitor $\Delta\Sigma$ ADC modulator (`adc_dsm2_3v3`), a 25-bit `Sinc3` decimation filter (`adc_decim_sinc3`), a 20-bit 2nd-order error-feedback $\Delta\Sigma$ DAC modulator (`dac_dsm2`), and a `3.3 V` 1-bit DAC driver with an on-chip 2nd-order RC reconstruction filter (`dac_1b_3v3`), isolated by outer double guard rings and an `18 um` 3-stripe substrate moat.

---

## 2. Key Features

- **16-Bit Digital Core at 625 kS/s**: `160 MHz` oversampling clock, `OSR = 256` (`~312.5 kHz` signal bandwidth), with full-scale `Sinc3` output saturation (`65535`).
- **Digital-Only Loopback Performance (Gate-Level P&R, `dac_dsm2 -> adc_decim_sinc3`)**: `94.27 dB` SNDR, `104.18 dB` SFDR, `15.37 bits` ENOB (measures digital modulator + decimator only; does not include analog ADC/DAC non-idealities).
- **Dual-Domain Isolation**:
  - `1.8 V` digital core (`vccd`/`vssd`) separated from `3.3 V` analog (`vdda`/`vssa`) by an `18 um` 3-stripe substrate moat.
  - `1.50 um` outer `p+` tap ring + `2.60 um` outer `nwell`/`n+` guard ring around the full perimeter.
  - `10 um` dedicated bottom `clk` routing channel with coplanar `met5` `vssa` ground shield.
- **SoC-Ready Hard Macro (`macro/sky130_sd16_adcdac/`)**:
  - `46` perimeter-exposed pins outside guard rings (`5.30 um` top digital I/O pitch, all `9` `VPWR` + `10` `VGND` stripes).
  - Provided with GDSII, abstract LEF (`CLASS BLOCK`), Liberty (`.lib`), and Verilog `(* blackbox *)` stub.
  - `6` distinct non-overlapping `met5` inter-block nets, `46` unique pins (`63/63` pin shapes contacting metal, `0` shorts), full `sky130_fd_sc_hd.gds` digital silicon, **`0` default KLayout DRC**, **`0` full `feol/beol/offgrid` KLayout DRC** (down from `4,467` — see [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md)).

---

## 3. Recommended Operating Conditions

| Parameter | Symbol | Min | Typ | Max | Unit | Notes |
|---|---|---|---|---|---|---|
| Digital Core Supply | `vccd` | — | `1.80` | — | `V` | Relative to `vssd = 0 V` (`tt_025C_1v80` nominal) |
| Analog Supply | `vdda` | — | `3.30` | — | `V` | Relative to `vssa = 0 V` (`g5v0d10v5` thick-oxide) |
| Analog Common-Mode | `vcm` | — | `1.65` | — | `V` | Mid-supply `vdda / 2` |
| Positive Reference | `vrefp` | — | `3.30` | — | `V` | ADC 1-bit feedback high reference |
| Negative Reference | `vrefn` | — | `0.00` | — | `V` | ADC 1-bit feedback low reference |
| Master Clock Frequency | `f_clk` | — | `160` | — | `MHz` | `6.25 ns` period (`OSR = 256` -> `625 kS/s`) |
| Operating Temperature | `T_J` | — | `25` | — | `°C` | Nominal characterization corner (`tt`, `25°C`) |

---

## 4. Pin Description (46 External Pins)

All pins are exposed on the outer macro perimeter outside the guard rings. Internal inter-domain signals (`adc_bs`, `dac_bs`) are routed internally on `met5`.

| Pin Name | Width | Dir | Type | Domain | Layer | Macro Edge / Placement | Description |
|---|---|---|---|---|---|---|---|
| `clk` | 1 | Input | Clock | `1.8 V` | `met3` | Top edge (`5.30 um` pitch) | `160 MHz` master sampling clock |
| `rst_n` | 1 | Input | Signal | `1.8 V` | `met3` | Top edge (`5.30 um` pitch) | Active-low asynchronous reset |
| `adc_en` | 1 | Input | Signal | `1.8 V` | `met3` | Top edge (`5.30 um` pitch) | Enable `Sinc3` ADC decimator |
| `dac_en` | 1 | Input | Signal | `1.8 V` | `met3` | Top edge (`5.30 um` pitch) | Enable `EFM2` DAC modulator |
| `dac_data[15:1]` | 15 | Input | Signal | `1.8 V` | `met3` | Top edge (`5.30 um` pitch) | 16-bit unsigned PCM DAC input (MSBs) |
| `dac_data[0]` | 1 | Input | Signal | `1.8 V` | `met3` | Bottom edge | 16-bit unsigned PCM DAC input (LSB) |
| `adc_data[15:0]` | 16 | Output | Signal | `1.8 V` | `met3` | Top edge (`5.30 um` pitch) | 16-bit decimated PCM ADC output |
| `adc_valid` | 1 | Output | Signal | `1.8 V` | `met3` | Top edge (`5.30 um` pitch) | Single-cycle strobe (`625 kHz`) when `adc_data` updates |
| `vin` | 1 | Input | Analog | `3.3 V` | `met4` | Bottom edge (`x = 220.15 um`) | Analog ADC input signal |
| `vcm` | 1 | Input | Analog | `3.3 V` | `met4` | Bottom edge (`x = 221.15 um`) | Analog common-mode reference (`1.65 V`) |
| `vrefp` | 1 | Input | Analog | `3.3 V` | `met4` | Bottom edge (`x = 222.15 um`) | ADC positive feedback reference (`3.3 V`) |
| `vrefn` | 1 | Input | Analog | `3.3 V` | `met4` | Bottom edge (`x = 223.15 um`) | ADC negative feedback reference (`0 V`) |
| `dac_vout_3v3` | 1 | Output | Analog | `3.3 V` | `met3` | Right edge (`y = 190.30 um`) | Filtered `3.3 V` analog DAC output |
| `vccd` | 1 | Inout | Power | `1.8 V` | `met4` | Top edge (`9` stripes, `1.2 um` wide) | Digital core power supply |
| `vssd` | 1 | Inout | Ground | `0 V` | `met4` | Bottom edge (`10` stripes, `1.2 um` wide) | Digital core ground |
| `vdda` | 1 | Inout | Power | `3.3 V` | `met4` | Top edge (`x = 214.00 um`) | Analog power & outer `nwell` guard ring |
| `vssa` | 1 | Inout | Ground | `0 V` | `met3` | Bottom edge (`x = 218.50 um`) | Analog ground & outer `p+` guard ring |

---

## 5. Electrical & Timing Characteristics (`tt`, `25°C`, `1.8 V` / `3.3 V`)

| Parameter | Test Condition / Corner | Value | Source |
|---|---|---|---|
| **Digital Clock Period / Freq** | `sky130_fd_sc_hd__tt_025C_1v80` | `6.25 ns` / `160 MHz` | [`openroad/constraints.sdc`](../openroad/constraints.sdc) |
| **Digital Setup Slack (WNS)** | Post-route STA (`160 MHz`, `0.15 ns` uncert.) | `+0.44 ns` (`WNS = 0.00 ns`) | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Digital Core Power** | `160 MHz` (`2.84 mW` int. + `1.00 mW` sw.) | `3.84 mW` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Digital-Only Loopback Dynamic Perf.** | `adc_dac_dig_core_pnr.v` (`dac_dsm2 -> adc_decim_sinc3`, 1024-pt FFT) | `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Non-Overlapping Clock (`nonov_clk_3v3`)** | Post-layout @ `160 MHz` (`20 fF` load) | `DEAD_12 = +537.4 ps`, `DEAD_21 = +536.7 ps` (`tt`, 0 overlaps) | [`magic/build_adc_dsm2.tcl`](../magic/build_adc_dsm2.tcl) |
| **OTA Post-Layout DC Gain / UGBW / PM** | `W2_cc16_rz0.5`, real `1p41` bias `1.058 V`, `200 fF` | LVS: `65.79 dB` / `344.8 MHz` / **`+55.46°`** (`759.1 uA`); **R+C PEX (`443R+216C`)**: `314.4 MHz` / **`+50.81°`**; **all 7 PVT `PM >= +47.7°`** (`ff/-40°C = +55.51°`); MC `N=20` `65.71 ± 0.07 dB`, `Vos = +1.73 ± 2.82 mV` | [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |
| **ADC Internal Integrator Swing (`C_f1=14x14`)** | Post-layout `0.70–2.60 V` DC + `0.85–2.45 V` sine | `int1 ∈ [+0.23, +2.99] V`, `int2 ∈ [+0.62, +2.70] V` (zero clipping) | [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |
| **ADC Coherent Sine FFT (`N=4096`)** | `160 MHz`, `f_in=117.19 kHz`, `0.85–2.45 V` | **`OSR=64`: `SNDR=48.25 dB` (`7.72 b`)**, **`OSR=256`: `SNDR=54.13 dB` (`8.70 b`)**, `HD2=-56.6 dBc`, `HD3=-50.5 dBc` | [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |
| **DAC Coherent Sine FFT (`N=4096`)** | `160 MHz`, `ls_lv2hv 7.0/3.5 nf=2`, `.9e` PWL | LVS: **`65.44 dB` (`10.58 b`, `HD2=-65.5 dBc`)**; **R+C PEX (`158R+132C`)**: **`60.12 dB` (`9.69 b`, `HD2=-60.1 dBc`)** | [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |
| **DAC Post-Layout Mid-Scale & Ripple** | `160 MHz` 50% duty (`800..1000 ns`) | LVS: `1.6485 V` (`-1.5 mV`), `4.30 mVpp`; PEX: `1.6454 V`, `4.87 mVpp` (`54.2 pA` static) | [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |
| **ADC Post-Layout DC Sweep** | `adc_dsm2_3v3_mag.spice` (`160 MHz`) / `507 C` PEX (`80 MHz`) | LVS: `0.825 V -> 22.7%`, `1.65 V -> 48.4%`, `2.475 V -> 74.2%`; **`507 C` @ `80 MHz`: `21.9% / 46.9% / 66.4%`** | [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |
| **Full-Chain Mixed-Signal Co-Sim (PWL)** | `dac_dsm2` -> `dac_1b_3v3(t)` -> `adc_dsm2_3v3` -> P&R `Sinc3` | 5-pt sweep **`R² = 0.99986`**, slope **`0.7680`** (ideal `0.7500`), **max dev `0.36% FS`** | [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |

---

## 6. Physical & Packaging Specifications

| Property | Value |
|---|---|
| **Macro Name** | `sky130_sd16_adcdac` |
| **LEF Class / Symmetry** | `CLASS BLOCK` / `SYMMETRY X Y R90` |
| **Origin & Outline** | `(0.000, 0.000)` to `(432.410, 202.700) um` |
| **Digital Core Footprint** | `195.20 um x 109.16 um` (`16,525 um^2` cell area, `87%` util.) |
| **ADC Analog Macro Footprint** | `199.61 um x 113.50 um` |
| **DAC Analog Macro Footprint** | `100.70 um x 53.60 um` |
| **Obstructions (`OBS`)** | `li1`, `met1`, `met2`, `met5` full macro; `met3`, `met4` inset `1.600 um` from perimeter |
| **Signoff DRC** | **`0`** default `sky130A_mr.drc`, **`0`** full `feol/beol/offgrid` items on both die & macro |
