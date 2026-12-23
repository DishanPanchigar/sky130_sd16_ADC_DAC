# Synthesis & Place-and-Route (`openroad/`)

Yosys synthesis and OpenROAD physical implementation scripts targeting `sky130_fd_sc_hd__tt_025C_1v80` at `160 MHz` (`6.25 ns` period):

- [`synth.ys`](synth.ys): Yosys RTL synthesis script producing `build/adc_dac_dig_core_synth.v`.
- [`constraints.sdc`](constraints.sdc): 160 MHz clock constraint and I/O delay/load definitions.
- [`pnr.tcl`](pnr.tcl): OpenROAD floorplan (`192.27 um x 107.55 um`, `87%` utilization), PDN, placement, CTS, routing, STA (`WNS = 0.00 ns`, `+0.44 ns` slack), and route DRC (`0` violations). Outputs `build/adc_dac_dig_core.def`, `build/adc_dac_dig_core_pnr.v`, and `build/adc_dac_dig_core.sdf`.

Run `make pnr` from the repository root. See [`docs/DESIGN_REPORT.md`](../docs/DESIGN_REPORT.md) for physical implementation details.
