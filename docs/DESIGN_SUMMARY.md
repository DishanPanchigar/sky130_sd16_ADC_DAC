# 16-bit 160 MHz Sigma-Delta ADC + DAC Combo Block (SKY130A / sky130hd)

## Architecture Overview
- **Technology**: SkyWater 130nm (`sky130A` / `sky130_fd_sc_hd` 1.8V digital core + `g5v0d10v5` 3.3V thick-oxide analog & I/O domain).
- **Clock Frequency**: 160 MHz (`6.25 ns` period), OSR = 256 -> `625 kS/s` 16-bit PCM data rate (`~312.5 kHz` signal bandwidth).
- **ADC Path**:
  - `adc_dsm2_3v3` (3.3V Analog): 2nd-order switched-capacitor $\Delta\Sigma$ modulator (`ota_3v3`, StrongARM `comp_3v3`, non-overlapping `phi1`/`phi2` clock generator, MiM capacitor array, 3.3V->1.8V thick-oxide level shifter).
  - `adc_decim_sinc3` (1.8V Digital): 25-bit 3rd-order CIC (Sinc3) decimation filter with 13+12-bit carry-select accumulators (`int2`, `int3`) and 3-stage pipelined comb differentiators.
- **DAC Path**:
  - `dac_dsm2` (1.8V Digital): 20-bit 2nd-order Error-Feedback $\Delta\Sigma$ Modulator (EFM2) with 3:2 carry-save reduction and 10+10-bit carry-select adder.
  - `dac_1b_3v3` (3.3V Analog): 1.8V->3.3V cross-coupled level shifter, symmetric 3.3V CMOS driver, and on-chip 2nd-order `res_xhigh_po` + `cap_mim_m3_1` reconstruction LPF.

## Measured & Verified Results
- **Behavioral Digital-Only Loopback (`iverilog` + FFT, `dac_dsm2 -> adc_decim_sinc3`)**: `SNDR = 94.33 dB`, `SFDR = 104.10 dB`, `ENOB = 15.38 bits` (digital modulator + decimator only; does not include analog ADC/DAC non-idealities).
- **ngspice Analog Simulation (SKY130A `tt`, 25°C, 3.3V/1.8V, 160 MHz)**:
  - `ota_3v3` (2-stage Miller): DC gain = `59.35 dB` (`67.92 dB` in `tb_analog.spice`), UGBW = `630.7 MHz` (`301.9 MHz` in `tb_analog.spice`) at `200 fF` load.
  - `adc_dsm2_3v3`: DC sweep tracks monotonically (`VIN = 0.825 V -> 30.9%`, `1.65 V -> 58.4%`, `2.475 V -> 76.1%` duty); integrators bounded within `0..3.3V`.
  - `dac_1b_3v3`: `dac_vout_avg = 1.6509 V` at 50% duty cycle (3.3V midscale).
- **OpenROAD Digital P&R (`sky130_fd_sc_hd`, 160 MHz)**:
  - Area: `16,525 um^2` (`87%` utilization), `192.27 um x 107.55 um` (aspect ratio 0.55 matched to analog stack height).
  - Power: `3.84 mW` total (`2.84 mW` internal, `1.00 mW` switching).
  - Timing: **MET** (`WNS = 0.00 ns`, `TNS = 0.00 ns`, worst slack `+0.44 ns` post-route).
  - Detailed Route DRC: `0` violations (`build/dig_route_drc.rpt`).
- **Magic Analog Layouts & Netgen LVS (`magic/build_analog_macros.tcl`, `magic/build_adc_dsm2.tcl`)**:
  - `ota_3v3` (`19.20 um x 69.10 um`, 2-stage Miller with `12x12 um` `C_c` + `1.5 um` `R_z`): `1` full-DRC item (PDK-only `urpm.1a`), Netgen LVS **PASS** (`Circuits match uniquely`, `0` property errors).
  - `dac_1b_3v3` (`92.70 um x 30.20 um`, `ls_lv2hv_1v8_3v3` + 2-stage CMOS driver + LPF): Netgen LVS **PASS** (`Circuits match uniquely`, `0` property errors).
  - `adc_dsm2_3v3` (`171.78 um x 97.94 um`, full 9-port 2nd-order SC modulator with `XR_bias l=10.0 um`): **10/10** hierarchical cells match **uniquely** with `0` property errors against `ngspice/analog_blocks.spice`.
- **Post-Layout Simulations (Magic-extracted SPICE & P&R Verilog)**:
  - `nonov_clk_3v3` (`160 MHz`, `20 fF`): **`DEAD_12 = +534.4 ps`**, **`DEAD_21 = +533.7 ps`** (`tt`); `+358.7..+883.6 ps` across PVT; MC `N=20` min `+527.0 ps` (zero overlaps).
  - `ota_3v3` (`ngspice/tb_ota_postlayout.spice`, real `1p41` on-chip bias `1.048 V`, `230.2 uA`): DC gain = **`65.87 dB`**, UGBW = **`281.4 MHz`**, **PM = `+63.49°`** at `200 fF` load; PVT `62.4–68.2 dB`, `PM +35.6°..+69.5°`; closed-loop MC `N=20`: `66.03 ± 0.11 dB`, `Vos = +0.03 ± 4.22 mV`, `PM = +64.47 ± 0.95°`.
  - `dac_1b_3v3` (`ngspice/tb_dac_postlayout.spice`, `800..1000 ns`): `vout_avg = 1.729 V`, **`vout_pp = 4.42 mV`**; static DC: `0 V -> 0.000 V`, `1.8 V -> 3.300 V`, `I(Vdda) = 54.2 pA`.
  - `adc_dsm2_3v3` (`ngspice/tb_adc_postlayout.spice`): `160 MHz` DC sweep (`50..400 ns`) tracks input monotonically: `0.825 V -> 26.0%`, `1.65 V -> 54.5%`, `2.475 V -> 72.9%` duty.
  - Full-chain PWL mixed-signal co-sim (P&R `dac_dsm2 -> dac_1b_3v3(t) -> adc_dsm2_3v3 ->` P&R `Sinc3`): 5-point sweep `R² = 0.9952`, slope `0.6923` (ideal `0.7500`), max fit err `2.34% FS` (see [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md)).
  - Digital-only P&R gate-level loopback (`build/adc_dac_dig_core_pnr.v` + `rtl/tb_dig.v`, 1024-pt FFT): `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits` (digital modulator + decimator only).
- **KLayout Combo Die (`build/sky130_sd16_adcdac.gds`)**:
  - Total Die: `409.61 um x 196.70 um` (**`80,570.3 um^2 = 0.08057 mm^2`**).
  - **Guard Rings & Mixed-Signal Noise Isolation (`klayout/assemble_chip.py`)**:
    - Outer double guard ring around the entire die perimeter (`1.50 um` wide `tap`/`li1`/`met1` with 3 parallel `licon`/`mcon` contact rows): inner `p+` substrate tap ring (tied to analog `vssa`) + outer `2.60 um`-wide `nwell`/`n+` guard ring (tied to analog `vdda`).
    - `18 um` isolation moat between 1.8V digital (`adc_dac_dig_core`) and 3.3V analog (`adc_dsm2_3v3`, `dac_1b_3v3`) housing a 3-stripe substrate barrier (`digital p+` collector | `nwell`/`n+` reverse-biased PN barrier tied to `vdda` | `analog p+` collector tied to `vssa`).
    - Dedicated `10 um` bottom routing channel so 160 MHz `clk` routes on `met5` outside `adc_dsm2_3v3` with a coplanar `met5` `vssa` shield; **`adc_bs` routes above `dig_core` (`y = 139.0 um`)** giving **6 distinct non-overlapping `met5` polygons** (`0` shorts).
    - Separate analog `vssa`/`vdda` distribution (`met3`/`met4`/`met5`), isolated from digital `vssd`/`vccd`.
  - KLayout `sky130A_mr.drc`: **0** default violations (`build/klayout_drc_final.lyrdb`), **0** full `feol/beol/offgrid` violations (`build/klayout_drc_full.lyrdb`, down from `4,431`; real `sky130_fd_sc_hd.gds` silicon embedded via `macro_resolution_mode = 2`).
- **Reusable Hard Macro (`macro/sky130_sd16_adcdac/`)**:
  - Perimeter-exposed `46`-pin GDS + LEF (`409.610 um x 196.700 um`), Verilog blackbox stub, and Liberty timing stub (`area : 80570.3`, all `9` `VPWR` + `10` `VGND` stripes, `dac_vout_3v3` aligned to `dac_x + 86.85 um`).
  - Top-edge digital I/O pins fanned out to `5.30 um` pitch (`x = 13.35..198.92 um`), **`0` default DRC, `0` full `feol/beol/offgrid` DRC**, and **63/63 pin shapes contacting metal** (`46` unique pins, `0` top-level shorts).
