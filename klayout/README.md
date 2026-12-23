# Top-Level Chip Assembly & Guard Rings (`klayout/`)

KLayout `pya` top-level integration script:

- [`assemble_chip.py`](assemble_chip.py):
  - Places `build/adc_dac_dig_core.gds`, `build/adc_dsm2_3v3.gds`, and `build/dac_1b_3v3.gds` on the SKY130 5 nm manufacturing grid.
  - Generates `1.50 um` `p+` (3-row contact) and `2.60 um` `nwell`/`n+` outer perimeter guard rings, an `18 um` 3-stripe digital/analog substrate isolation moat, and a `10 um` bottom `clk` routing channel with a coplanar `met5` `vssa` shield.
  - Routes `dac_bs`, `adc_bs`, and `clk` on `met5` with DRC-clean `met2 -> met5` via stacks and ties analog `vssa` (`met3`) and `vdda` (`met4`).
  - Outputs `build/sky130_sd16_adcdac.gds` (`401.03 um x 161.24 um`, `0` `sky130A_mr.drc` violations).

- [`sky130A_solid.lyp`](sky130A_solid.lyp): Solid-fill (`I0`), semi-transparent SKY130A KLayout layer theme tailored for clean macro screenshots.

Run with `make assemble drc` from the repository root.
