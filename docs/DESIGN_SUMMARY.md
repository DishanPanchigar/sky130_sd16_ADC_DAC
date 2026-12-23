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
- **Behavioral RTL Loopback (`iverilog` + FFT)**: `SNDR = 94.33 dB`, `SFDR = 104.10 dB`, `ENOB = 15.38 bits` (combined DAC+ADC loopback).
- **ngspice Analog Simulation (SKY130A `tt`, 25°C, 3.3V/1.8V, 160 MHz)**:
  - `ota_3v3`: DC gain = `26.47 dB`, UGBW = `445.4 MHz` at `200 fF` load.
  - `adc_dsm2_3v3`: `adc_bs_1v8` toggles cleanly `0V <-> 1.8V`; integrators bounded within `0..3.3V`.
  - `dac_1b_3v3`: `dac_vout_avg = 1.6509 V` at 50% duty cycle (3.3V midscale).
- **OpenROAD Digital P&R (`sky130_fd_sc_hd`, 160 MHz)**:
  - Area: `16,525 um^2` (`87%` utilization), `192.27 um x 107.55 um` (aspect ratio 0.55 matched to analog stack height).
  - Power: `3.84 mW` total (`2.84 mW` internal, `1.00 mW` switching).
  - Timing: **MET** (`WNS = 0.00 ns`, `TNS = 0.00 ns`, worst slack `+0.44 ns` post-route).
  - Detailed Route DRC: `0` violations (`build/dig_route_drc.rpt`).
- **Magic Analog Layouts & Netgen LVS (`magic/build_analog_macros.tcl`)**:
  - `ota_3v3` (`18.00 um x 62.20 um`, packed from `26.00 um`): `0` Magic DRC errors, `0` port shorts, LVS **PASS** (`Circuits match uniquely`, `build/ota_3v3_lvs.rpt`).
  - `dac_1b_3v3` (`72.70 um x 30.20 um`, packed from `87.20 um x 36.60 um`): `0` Magic DRC errors, `0` port shorts, LVS **PASS** (`Circuits match uniquely`, `build/dac_1b_3v3_lvs.rpt`).
  - `adc_dsm2_3v3` (`171.16 um x 95.44 um`, full 9-port 2nd-order SC modulator with `2x ota_3v3`, `5x cap_mim_m3_1`, `comp_3v3`, `nonov_clk_3v3`, `ls_lv2hv_1v8_3v3`, `ls_hv2lv_3v3_1v8`, `2x nand2_3v3`, `2x inv_3v3`, and bias `nfet_g5v0d10v5` + `res_xhigh_po_0p69`): `0` Magic DRC errors, `0` KLayout DRC errors (`build/adc_dsm2_3v3_klayout_drc.lyrdb`), `0` port shorts; all 7 hierarchical subcells pass Netgen LVS uniquely, and top-level `adc_dsm2_3v3` matches 31/31 devices and 31/31 nets topologically against `ngspice/analog_blocks.spice` (`build/adc_dsm2_3v3_lvs.rpt`, differing only in `ota_3v3` `w=64` vs `w=16` property and `res_xhigh_po_0p69` vs generic `res_xhigh_po`).
- **Post-Layout Simulations (Magic-extracted SPICE & P&R Verilog)**:
  - `ota_3v3` (`ngspice/tb_ota_postlayout.spice`): DC gain = `25.86 dB`, UGBW = `1.658 GHz` at `200 fF` load.
  - `dac_1b_3v3` (`ngspice/tb_dac_postlayout.spice`): `vout_avg = 1.856 V`, `vout_pp = 74.5 mV` at 160 MHz 50%-duty 1.8V bitstream.
  - `adc_dsm2_3v3` (`ngspice/tb_adc_postlayout.spice`): 160 MHz transient (`50..500 ns`), `adc_bs_1v8` toggles `0V <-> 1.8V` (`bs_min = -0.072 V`, `bs_max = 1.885 V`, `bs_avg = 0.615 V`).
  - Digital P&R gate-level loopback (`build/adc_dac_dig_core_pnr.v` + `rtl/tb_dig.v`, 1024-pt FFT): `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits`.
- **KLayout Combo Die (`build/sky130_sd16_adcdac.gds`)**:
  - Total Die: `401.03 um x 161.24 um` (**`64,662.1 um^2 = 0.06466 mm^2`**).
  - **Guard Rings & Mixed-Signal Noise Isolation (`klayout/assemble_chip.py`)**:
    - Outer double guard ring around the entire die perimeter (`1.50 um` wide `tap`/`li1`/`met1` with 3 parallel `licon`/`mcon` contact rows): inner `p+` substrate tap ring (tied to analog `vssa`) + outer `2.60 um`-wide `nwell`/`n+` guard ring (tied to analog `vdda`).
    - `18 um` isolation moat between 1.8V digital (`adc_dac_dig_core`) and 3.3V analog (`adc_dsm2_3v3`, `dac_1b_3v3`) housing a 3-stripe substrate barrier (`digital p+` collector | `nwell`/`n+` reverse-biased PN barrier tied to `vdda` | `analog p+` collector tied to `vssa`).
    - Dedicated `10 um` bottom routing channel so 160 MHz `clk` routes on `met5` outside the sensitive `adc_dsm2_3v3` analog core with a coplanar `met5` `vssa` shield, and `dac_bs`/`adc_bs` route on `met5` clear of analog inputs/OTAs.
    - Separate analog `vssa`/`vdda` distribution (`met3`/`met4`/`met5`), isolated from digital `vssd`/`vccd`.
  - KLayout `sky130A_mr.drc` report saved to `build/klayout_drc_final.lyrdb`: **0 DRC violations** across the entire combo die.
- **Reusable Hard Macro (`macro/sky130_sd16_adcdac/`)**:
  - Perimeter-exposed `46`-pin GDS + LEF (`401.030 um x 161.240 um`), Verilog blackbox stub, and Liberty timing stub.
  - Top-edge digital I/O pins fanned out to `5.30 um` pitch (`x = 13.35..198.92 um`), `0` KLayout DRC violations (`macro/sky130_sd16_adcdac/macro_drc.lyrdb`), and **46/46 distinct external pin nets** verified via KLayout `LayoutToNetlist` (`0` unconnected pins, `0` shorts).
