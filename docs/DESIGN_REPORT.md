# Engineering Design Report: 16-Bit 160 MHz Sigma-Delta ADC + DAC Combo Macro (SKY130A)

## 1. Executive Summary

This report documents the circuit architecture, physical implementation, mixed-signal isolation strategy, and reusable hard-macro packaging of the `sky130_sd16_adcdac` IP block in SkyWater 130 nm (`sky130A`). The design was implemented end-to-end using open-source EDA tools (`iverilog`, `Yosys`, `OpenROAD`, `Magic`, `Netgen`, `ngspice`, and `KLayout`).

---

## 2. System & Signal-Chain Architecture

### 2.1 Digital Core (`rtl/adc_dac_dig_core.v`)
The `1.8 V` digital core operates at `160 MHz` (`6.25 ns` period) with an active-low asynchronous reset (`rst_n`) and contains two DSP engines:
1. **`adc_decim_sinc3` (`rtl/adc_decim_sinc3.v`)**:
   - 25-bit 3rd-order CIC (`Sinc3`) decimation filter with `OSR = 256` (`625 kS/s` PCM output), saturating full-scale Stage 3 outputs to `16'hFFFF` (`65535`) before truncation.
   - Uses 13+12-bit carry-select accumulators (`int2`, `int3`) and 3-stage pipelined comb differentiators to meet `160 MHz` single-cycle timing.
2. **`dac_dsm2` (`rtl/dac_dsm2.v`)**:
   - 20-bit 2nd-order Error-Feedback $\Delta\Sigma$ Modulator (`EFM2`).
   - Uses 3:2 carry-save reduction and a 10+10-bit carry-select adder to shape quantization noise at `40 dB/decade` out of the `312.5 kHz` audio/baseband signal band.

### 2.2 Analog Macros (`ngspice/analog_blocks.spice`, `magic/`)
Both analog macros use `g5v0d10v5` thick-oxide `3.3 V` devices, `cap_mim_m3_1` MiM capacitors, and `urpm.1a`-clean `res_xhigh_po_1p41` high-sheet poly resistors:
1. **`adc_dsm2_3v3` (`199.61 um x 113.50 um`)**:
   - Full 9-port (`vin`, `vcm`, `vrefp`, `vrefn`, `clk_1v8`, `adc_bs_1v8`, `vccd`, `vdda`, `vssa`) 2nd-order switched-capacitor modulator.
   - Composed hierarchically of `2x ota_3v3` (`W2_cc16_rz0.5`: `W=48 µm nf=8` diff-pair/loads/tail/outn, `W=128 µm nf=16` `M_outp`, `16x16 um` `C_c` + `res_xhigh_po_1p41 l=0.50 um` `R_z`; **`65.79 dB`**, **`344.84 MHz` LVS / `314.35 MHz` R+C PEX**, **`PM = +55.46°` LVS / `+50.81°` PEX**, all 7 PVT `PM >= +47.7°`), `5x cap_mim_m3_1` (`C_f1 = 14x14 um / 392 fF`), `tgate_3v3` switches, StrongARM `comp_3v3`, `nonov_clk_3v3` (`+537.4 / +536.7 ps` dead-time at `160 MHz`), `ls_lv2hv_1v8_3v3` (`7.0/3.5 µm nf=2`), `ls_hv2lv_3v3_1v8`, and matched `XM_bias (48 µm nf=8)` + `XR_bias (1p41 l=6.0 um)` bias generator.
2. **`dac_1b_3v3` (`100.70 um x 53.60 um`)**:
   - Matched `1.8 V -> 3.3 V` cross-coupled level shifter (`ls_lv2hv_1v8_3v3`, `7.0/3.5 µm nf=2` input inverter cutting TT pulse-width skew from `+150.4 ps` to `+0.2 ps`), 2-stage non-inverting `3.3 V` CMOS driver, and on-chip 2nd-order `res_xhigh_po_1p41` (`l=40.8 um`) + `cap_mim_m3_1` (`20x20 um`) reconstruction filter (`54.2 pA` static, `4.30 mVpp` LVS / `4.87 mVpp` PEX ripple, **`65.44 dB / 10.58 b` LVS** & **`60.12 dB / 9.69 b` R+C PEX** sine FFT).

---

## 3. Digital Physical Implementation (`openroad/`)

- **Synthesis (`openroad/synth.ys`)**: Yosys mapped RTL to `sky130_fd_sc_hd__tt_025C_1v80`.
- **Place & Route (`openroad/pnr.tcl`)**:
  - Die footprint: `192.27 um x 107.55 um` (aspect ratio `0.55`, `16,525 um^2` stdcell area, `87%` utilization).
  - Power grid: `met1` followpins + `met4` vertical stripes (`1.2 um` width, `20.0 um` pitch).
  - Timing (`160 MHz`, `0.15 ns` clock uncertainty): **MET** (`WNS = 0.00 ns`, `TNS = 0.00 ns`, `+0.44 ns` worst post-route slack).
  - Power: `3.84 mW` total (`2.84 mW` internal, `1.00 mW` switching).
  - Route DRC: `0` violations (`build/dig_route_drc.rpt`).
- **GDS Export (`klayout/def2gds.py`)**: Exported with `macro_resolution_mode = 2` to embed real `sky130_fd_sc_hd.gds` standard-cell silicon verbatim (`0` KLayout full-DRC violations).

---

## 4. Top-Level Assembly, Guard Rings & Noise Isolation (`klayout/assemble_chip.py`)

To prevent `160 MHz` digital switching transients from disturbing the `3.3 V` switched-capacitor front end:
1. **Outer Double Guard Ring**:
   - Inner `1.50 um`-wide `p+` substrate tap ring (`tap`/`psdm`/`li1`/`met1`, 3 parallel `licon`/`mcon` rows, `4.5 um` outside core, tied to analog `vssa`).
   - Outer `2.60 um`-wide `nwell` + `1.50 um` `n+` tap ring (`8.5 um` outside core, tied to analog `vdda`), separated by `1.0 um` from `p+` moat stripes.
2. **`18 um` Digital/Analog Isolation Moat**:
   - Houses three `1.50 um` vertical guard stripes: digital-side `p+` collector | center `2.60 um` `nwell`/`n+` reverse-biased barrier (`vdda`) | analog-side `p+` collector (`vssa`).
3. **Shielded Inter-Block & Perimeter Routing**:
   - `10 um` bottom routing channel keeps `160 MHz` `clk` on `met5` outside `adc_dsm2_3v3`, flanked by a coplanar `met5` `vssa` shield, stepping onto `clk_1v8` at `(103400, 11200)` clear of internal `met4`.
   - `adc_vdda_y` bridges the moat on `met5`, flying over `vssa` (`met3`) and `vcm`/`vrefp`/`vrefn` (`met4`).
   - `vin`, `vcm`, `vrefp`, `vrefn` route left on `met3` into the open moat channel (`x = 216.32..219.82 um`) before dropping `via3` onto `met4`, avoiding `adc_dsm2_3v3`'s internal `met4` buses.

---

## 5. Reusable Hard Macro Packaging (`macro/sky130_sd16_adcdac/`)

[`export_macro.py`](../macro/sky130_sd16_adcdac/scripts/export_macro.py) shifts the die to `(0.000, 0.000)`, extends all `46` external pins outside the guard rings (with 36 top digital I/O pins fanned out to a uniform `5.30 um` pitch across `x = 13.35..198.92 um`), and writes:
- `gds/sky130_sd16_adcdac.gds`
- `lef/sky130_sd16_adcdac.lef` (`CLASS BLOCK`, `SIZE 432.410 BY 202.700`)
- `verilog/sky130_sd16_adcdac_stub.v` (`(* blackbox *)`)
- `lib/sky130_sd16_adcdac.lib` (`area : 87649.5`, `rst_n` `recovery_rising`/`removal_rising`)
