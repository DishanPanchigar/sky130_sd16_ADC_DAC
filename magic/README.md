# Custom Analog Layout & DEF-to-GDS (`magic/`)

Procedural Magic Tcl layout generators, SPICE extraction, Netgen LVS, and digital GDS export:

- [`build_analog_macros.tcl`](build_analog_macros.tcl): Builds `ota_3v3` and `dac_1b_3v3`, sources `build_adc_dsm2.tcl`, runs Magic DRC (`0` errors), exports `.gds`/`.lef`/`_mag.spice`, and runs Netgen LVS. Run with `make analog-layout`.
- [`build_adc_dsm2.tcl`](build_adc_dsm2.tcl): Hierarchical builder for `inv_3v3`, `nand2_3v3`, `tgate_3v3`, `ls_hv2lv_3v3_1v8`, `ls_lv2hv_1v8_3v3`, `nonov_clk_3v3`, `comp_3v3`, and the 9-port `adc_dsm2_3v3` modulator (`0` Magic DRC errors).
- [`def2gds.tcl`](def2gds.tcl): Converts `build/adc_dac_dig_core.def` to `build/adc_dac_dig_core.gds` using `gds readonly true` and `gds rescale false` (`0` KLayout DRC errors). Run with `make def2gds`.
- [`sky130_sd16_adcdac.mag`](sky130_sd16_adcdac.mag): Top-level Magic cell imported from `macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds` (`expand` to inspect internal hierarchy).
