# Architecture & Mixed-Signal Design Details

## 1. System Specifications
- **Process**: SkyWater 130 nm (`sky130A`)
  - Digital core: `sky130_fd_sc_hd` (`1.8 V`, `tt_025C_1v80`)
  - Analog & level-shifting macros: `g5v0d10v5` thick-oxide (`3.3 V` `vdda`, `1.8 V` `vccd`, `0 V` `vssa`)
- **Sampling Clock**: `160 MHz` (`6.25 ns` period)
- **Oversampling Ratio (OSR)**: `256` -> `625 kS/s` 16-bit PCM output rate (`~312.5 kHz` Nyquist bandwidth)
- **Combo Die Area**: `409.61 um x 196.70 um` (`80,570.3 um^2 = 0.08057 mm^2`)

---

## 2. Analog Front-End & Back-End (`ngspice/analog_blocks.spice`, `magic/`)

### 2.1 2nd-Order Switched-Capacitor $\Delta\Sigma$ ADC (`adc_dsm2_3v3`)
- **Macro Size**: `176.81 um x 107.50 um`, 9 ports: `vin`, `vcm`, `vrefp`, `vrefn`, `clk_1v8`, `adc_bs_1v8`, `vccd`, `vdda`, `vssa`.
- **Hierarchy**:
  - `2x ota_3v3`: 2-stage Miller OTA (`12x12 um` `C_c` + `res_xhigh_po_1p41 l=3.07 um` nulling resistor `R_z`, `65.87 dB` gain, `281.4 MHz` UGBW, `+63.49°` PM) with `g5v0d10v5` devices and shared bias network (`nfet_g5v0d10v5` + `res_xhigh_po_1p41 l=20.4 um`).
  - `5x cap_mim_m3_1`: MiM sampling/integrating/feedback capacitors (`C_s1`, `C_f1 = 14x14 um / 392 fF` trimmed for zero low-input undershoot, `C_s2`, `C_f2`, `C_fb2`).
  - `nonov_clk_3v3`: Non-overlapping `phi1` / `phi2` clock phase generator using `nand2_3v3` and `inv_3v3` delay chains (`+534.4 / +533.7 ps` post-layout dead-time at `160 MHz`, `+358.7..+883.6 ps` across PVT).
  - `tgate_3v3`: Complementary 3.3V transmission-gate switches for switched-capacitor sampling and feedback.
  - `comp_3v3`: Dynamic StrongARM-style clocked comparator followed by SR latch.
  - `ls_lv2hv_1v8_3v3` & `ls_hv2lv_3v3_1v8`: Cross-coupled `1.8 V <-> 3.3 V` level shifters for `clk_1v8` input and `adc_bs_1v8` output.

### 2.2 1-Bit 3.3V DAC & Reconstruction LPF (`dac_1b_3v3`)
- **Macro Size**: `100.70 um x 53.60 um`, 5 ports: `dac_bs_1v8`, `dac_vout_3v3`, `vccd`, `vdda`, `vssa`.
- Converts the `1.8 V` `dac_bs` bitstream to `3.3 V` via a cross-coupled level shifter and 2-stage non-inverting CMOS driver, followed by an on-chip 2nd-order `res_xhigh_po_1p41` (`l=40.8 um`) + `cap_mim_m3_1` (`20x20 um`) low-pass reconstruction filter.

---

## 3. Digital Core (`rtl/adc_dac_dig_core.v`)
- **Macro Size**: `195.20 um x 109.16 um` (`87%` utilization, `16,525 um^2` cell area).
- **`adc_decim_sinc3`**: 25-bit 3rd-order CIC (`Sinc3`) decimator (`OSR = 256`) using 13+12-bit carry-select accumulators (`int2`, `int3`) and a 3-stage pipelined comb differentiator to meet `160 MHz` timing with `+0.44 ns` worst slack.
- **`dac_dsm2`**: 20-bit 2nd-order Error-Feedback $\Delta\Sigma$ Modulator (EFM2) using 3:2 carry-save reduction and a 10+10-bit carry-select adder.

---

## 4. Top-Level Floorplan & Mixed-Signal Noise Isolation (`klayout/assemble_chip.py`)

To prevent `160 MHz` digital switching noise from coupling into the `3.3 V` analog macros:
1. **Outer Double Guard Ring**:
   - Inner `1.50 um`-wide `p+` substrate tap ring (`tap`/`li1`/`met1` with 3 parallel rows of `licon`/`mcon`, `4.5 um` outside the core, tied to analog `vssa`).
   - Outer `2.60 um`-wide `nwell` + `1.50 um` `n+` tap ring (`8.5 um` outside the core, tied to analog `vdda` on `met4`).
2. **`18 um` Digital/Analog Isolation Moat**:
   - Separates `adc_dac_dig_core` from `adc_dsm2_3v3` / `dac_1b_3v3` with three vertical `1.50 um` stripes:
     - Digital-side `p+` substrate collector (sinks local `vssd` switching currents).
     - Center `2.60 um` `nwell`/`n+` reverse-biased PN barrier (tied to `vdda`).
     - Analog-side `p+` substrate collector (tied to `vssa`).
3. **Shielded Inter-Block Routing**:
   - A `10 um` bottom routing channel keeps the `160 MHz` `clk` trace on `met5` outside the interior of `adc_dsm2_3v3`, entering vertically at `clk_1v8` (`x = adc_x + 103100`) and flanked by a coplanar `met5` `vssa` ground shield.
   - `adc_bs` routes on `met5` along the far-right comparator edge (`x = adc_x + 109300`), clear of the left-side analog inputs (`vin`, `vcm`, `vrefp`, `vrefn`) and OTAs.
   - `vdda`/`vssa` remain completely isolated on-chip from digital `vccd`/`vssd`.
