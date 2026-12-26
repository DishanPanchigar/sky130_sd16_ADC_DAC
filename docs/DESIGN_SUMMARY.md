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
  - `ota_3v3` (`27.60 um x 76.60 um`, `W2_cc16_rz0.5` 2-stage Miller with `48u/128u`, `16x16 um` `C_c`, `1p41 l=0.50 um` `R_z`): **`0` full-DRC**, Netgen LVS **PASS** (`Circuits match uniquely`, `prop_err=0`).
  - `dac_1b_3v3` (`100.70 um x 53.60 um`, `ls_lv2hv_1v8_3v3 7.0/3.5 nf=2` + 2-stage CMOS driver + `1p41` LPF): **`0` full-DRC**, Netgen LVS **PASS** (`Circuits match uniquely`, `prop_err=0`).
  - `adc_dsm2_3v3` (`199.61 um x 113.50 um`, 9-port 2nd-order SC modulator with `2x W2` OTAs, `XM_bias 48u nf=8`, `XR_bias l=6.0 um`, `C_f1=14x14`): **`0` full-DRC**, **10/10** hierarchical cells match **uniquely** (`prop_err=0`).
- **Post-Layout Simulations (LVS-extracted & Real Magic `extresist` R+C PEX)**:
  - `nonov_clk_3v3` (`160 MHz`, `20 fF`): **`DEAD_12 = +537.4 ps`**, **`DEAD_21 = +536.7 ps`** (`tt`, zero overlaps).
  - `ota_3v3` (`W2_cc16_rz0.5`, real `1p41` bias `1.058 V`, `759.1 uA`, `200 fF`): LVS **`65.79 dB` / `344.84 MHz` / `+55.46°`**; **R+C PEX (`443R+216C`)**: **`314.35 MHz` (`-8.8%`) / `+50.81°`**; **all 7 PVT corners `PM >= +47.7°`** (`ff/-40°C = +55.51°`); MC `N=20`: `65.71 ± 0.07 dB`, `Vos = +1.73 ± 2.82 mV`.
  - `dac_1b_3v3` (`ls 7.0/3.5 nf=2`, `160 MHz`): LVS **`1.6485 V` (`-1.5 mV`), `4.30 mVpp`**; **R+C PEX (`158R+132C`)**: **`1.6454 V`, `4.87 mVpp`**; **`4,096`-cycle FFT**: **`65.44 dB (10.58 b)` LVS / `60.12 dB (9.69 b)` R+C PEX** (`54.2 pA` static).
  - `adc_dsm2_3v3` (`W2`, `C_f1=14x14`): DC sweep `0.70 V -> 19.1%`, `0.825 V -> 22.7%`, `1.65 V -> 48.4%`, `2.475 V -> 74.2%`, `2.60 V -> 78.1%` (`int1 ∈ [0.23, 2.99] V`); **`4,096`-cycle `160 MHz` sine FFT**: **`OSR=64: 48.25 dB (7.72 b)`**, **`OSR=256: 54.13 dB (8.70 b)`** (`HD2=-56.6`, `HD3=-50.5 dBc`); **`507 C` PEX @ `80 MHz`**: `21.9% / 46.9% / 66.4%` (see [`OUTPUT_CHARACTERISTICS_REPORT.md`](OUTPUT_CHARACTERISTICS_REPORT.md) §2d).
  - Full-chain PWL mixed-signal co-sim (`dac_dsm2 -> dac_1b_3v3(t) -> adc_dsm2_3v3 ->` P&R `Sinc3`): 5-point sweep **`R² = 0.99986`**, slope **`0.7680`** (ideal `0.7500`), **max dev `0.36% FS`**, **`int1 >= +0.23 V`**.
  - Digital-only P&R gate-level loopback (`build/adc_dac_dig_core_pnr.v` + `rtl/tb_dig.v`, 1024-pt FFT): `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits` (digital modulator + decimator only).
- **KLayout Combo Die (`build/sky130_sd16_adcdac.gds`)**:
  - Total Die: `432.41 um x 202.70 um` (**`87,649.5 um^2 = 0.08765 mm^2`**).
  - **Guard Rings & Mixed-Signal Noise Isolation (`klayout/assemble_chip.py`)**:
    - Outer double guard ring around the entire die perimeter (`1.50 um` wide `tap`/`li1`/`met1` with 3 parallel `licon`/`mcon` contact rows): inner `p+` substrate tap ring (tied to analog `vssa`) + outer `2.60 um`-wide `nwell`/`n+` guard ring (tied to analog `vdda`).
    - `18 um` isolation moat between 1.8V digital (`adc_dac_dig_core`) and 3.3V analog (`adc_dsm2_3v3`, `dac_1b_3v3`) housing a 3-stripe substrate barrier (`digital p+` collector | `nwell`/`n+` reverse-biased PN barrier tied to `vdda` | `analog p+` collector tied to `vssa`).
    - Dedicated `10 um` bottom routing channel so 160 MHz `clk` routes on `met5` outside `adc_dsm2_3v3` with a coplanar `met5` `vssa` shield; **`adc_bs` routes above `dig_core`** giving **6 distinct non-overlapping `met5` polygons** (`0` shorts).
    - Separate analog `vssa`/`vdda` distribution (`met3`/`met4`/`met5`), isolated from digital `vssd`/`vccd`.
  - KLayout `sky130A_mr.drc`: **0** default violations (`build/klayout_drc_final.lyrdb`), **0** full `feol/beol/offgrid` violations (`make drc-full`; real `sky130_fd_sc_hd.gds` silicon embedded via `macro_resolution_mode = 2`).
- **Reusable Hard Macro (`macro/sky130_sd16_adcdac/`)**:
  - Perimeter-exposed `46`-pin GDS + LEF (`432.410 um x 202.700 um`), Verilog blackbox stub, and Liberty timing stub (`area : 87649.5`, all `9` `VPWR` + `10` `VGND` stripes).
  - Top-edge digital I/O pins fanned out to `5.30 um` pitch, **`0` default DRC, `0` full `feol/beol/offgrid` DRC**, and **63/63 top-level** (`314/314` recursive) pin shapes contacting metal (`46` unique pins, `0` top-level shorts).
