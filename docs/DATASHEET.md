# Datasheet: `sky130_sd16_adcdac`
## 16-Bit 160 MHz Mixed-Signal Sigma-Delta ADC + DAC Hard Macro (SKY130A)

**Document Version**: 1.2  
**Technology**: SkyWater 130 nm (`sky130A`: `sky130_fd_sc_hd` 1.8 V + `g5v0d10v5` 3.3 V)  
**Macro Dimensions**: `409.610 um x 196.700 um` (`80,570.3 um^2 = 0.08057 mm^2`)  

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
| `vin` | 1 | Input | Analog | `3.3 V` | `met4` | Bottom edge (`x = 216.57 um`) | Analog ADC input signal |
| `vcm` | 1 | Input | Analog | `3.3 V` | `met4` | Bottom edge (`x = 217.57 um`) | Analog common-mode reference (`1.65 V`) |
| `vrefp` | 1 | Input | Analog | `3.3 V` | `met4` | Bottom edge (`x = 218.57 um`) | ADC positive feedback reference (`3.3 V`) |
| `vrefn` | 1 | Input | Analog | `3.3 V` | `met4` | Bottom edge (`x = 219.57 um`) | ADC negative feedback reference (`0 V`) |
| `dac_vout_3v3` | 1 | Output | Analog | `3.3 V` | `met3` | Right edge (`y = 148.44 um`) | Filtered `3.3 V` analog DAC output |
| `vccd` | 1 | Inout | Power | `1.8 V` | `met4` | Top edge (`5` stripes, `1.2 um` wide) | Digital core power supply |
| `vssd` | 1 | Inout | Ground | `0 V` | `met4` | Bottom edge (`6` stripes, `1.2 um` wide) | Digital core ground |
| `vdda` | 1 | Inout | Power | `3.3 V` | `met4` | Top edge (`x = 211.07 um`) | Analog power & outer `nwell` guard ring |
| `vssa` | 1 | Inout | Ground | `0 V` | `met3` | Bottom edge (`x = 215.57 um`) | Analog ground & outer `p+` guard ring |

---

## 5. Electrical & Timing Characteristics (`tt`, `25°C`, `1.8 V` / `3.3 V`)

| Parameter | Test Condition / Corner | Value | Source |
|---|---|---|---|
| **Digital Clock Period / Freq** | `sky130_fd_sc_hd__tt_025C_1v80` | `6.25 ns` / `160 MHz` | [`openroad/constraints.sdc`](../openroad/constraints.sdc) |
| **Digital Setup Slack (WNS)** | Post-route STA (`160 MHz`, `0.15 ns` uncert.) | `+0.44 ns` (`WNS = 0.00 ns`) | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Digital Core Power** | `160 MHz` (`2.84 mW` int. + `1.00 mW` sw.) | `3.84 mW` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Digital-Only Loopback Dynamic Perf.** | `adc_dac_dig_core_pnr.v` (`dac_dsm2 -> adc_decim_sinc3`, 1024-pt FFT) | `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Non-Overlapping Clock (`nonov_clk_3v3`)** | Post-layout @ `160 MHz` (`20 fF` load) | `DEAD_12 = +534.4 ps`, `DEAD_21 = +533.7 ps` (`tt`); `+358.7..+883.6 ps` PVT; MC `N=20` min `+527.0 ps` | [`magic/build_adc_dsm2.tcl`](../magic/build_adc_dsm2.tcl) |
| **OTA Post-Layout DC Gain / UGBW / PM** | `ota_3v3_mag.spice`, real `1p41` bias `1.048 V`, `200 fF` | `65.87 dB` / `281.4 MHz` / **`+63.49°`** (`230.2 uA`); MC `N=20` `66.03 ± 0.11 dB`, `Vos = +0.03 ± 4.22 mV` | [`ngspice/tb_ota_postlayout.spice`](../ngspice/tb_ota_postlayout.spice) |
| **ADC Internal Integrator Swing (`C_f1=14x14`)** | Post-layout `0.70–2.60 V` DC + `0.85–2.45 V` sine | `int1 ∈ [+0.145, +3.091] V`, `int2 ∈ [+0.229, +2.518] V` (no clipping/undershoot) | [`docs/OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |
| **ADC Coherent Sine FFT (`N=4096`)** | `160 MHz`, `f_in=117.19 kHz`, `0.85–2.45 V` | `OSR=64`: `SNDR=23.29 dB`, `SFDR=27.09 dB`, `SNR(no HD2-5)=36.26 dB`, `ENOB=3.58 b`; `OSR=256`: `SNDR=28.43 dB` (`4.43 b`) | [`docs/OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |
| **DAC Post-Layout Output** | `dac_1b_3v3_mag.spice`, `160 MHz` 50% duty (`800..1000 ns`) | `vout_avg = 1.729 V`, `vout_pp = 4.42 mV` (`54.2 pA` static) | [`ngspice/tb_dac_postlayout.spice`](../ngspice/tb_dac_postlayout.spice) |
| **ADC Post-Layout DC Sweep** | `adc_dsm2_3v3_mag.spice`, `160 MHz` (`50..400 ns`) | `0.825 V -> 26.0%`, `1.65 V -> 54.5%`, `2.475 V -> 72.9%` duty | [`ngspice/tb_adc_postlayout.spice`](../ngspice/tb_adc_postlayout.spice) |
| **Full-Chain Mixed-Signal Co-Sim (PWL)** | P&R `dac_dsm2` -> `dac_1b_3v3(t)` -> `adc_dsm2_3v3` -> P&R `Sinc3` | 5-pt sweep `R² = 0.9952`, slope `0.6923` (ideal `0.7500`), max fit err `2.34% FS` | [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) |

---

## 6. Physical & Packaging Specifications

| Property | Value |
|---|---|
| **Macro Name** | `sky130_sd16_adcdac` |
| **LEF Class / Symmetry** | `CLASS BLOCK` / `SYMMETRY X Y R90` |
| **Origin & Outline** | `(0.000, 0.000)` to `(409.610, 196.700) um` |
| **Digital Core Footprint** | `195.20 um x 109.16 um` (`16,525 um^2` cell area, `87%` util.) |
| **ADC Analog Macro Footprint** | `171.78 um x 97.94 um` |
| **DAC Analog Macro Footprint** | `92.70 um x 30.20 um` |
| **Obstructions (`OBS`)** | `li1`, `met1`, `met2`, `met5` full macro; `met3`, `met4` inset `1.600 um` from perimeter |
| **Signoff DRC** | **`0`** default `sky130A_mr.drc`, **`0`** full `feol/beol/offgrid` items on both die & macro |
