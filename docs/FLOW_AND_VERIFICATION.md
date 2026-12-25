# EDA Flow & Verification Guide

## 1. Prerequisites
- **PDK**: `sky130A` installed at `/home/PDKs/sky130A` (override with `PDK_ROOT=...` in `make`).
- **Tools**:
  - `iverilog` + `vvp` (RTL & gate-level simulation)
  - `yosys` (logic synthesis)
  - `openroad` (floorplan, CTS, P&R, STA, route DRC)
  - `magic` >= 8.3 (custom analog layout, GDS export, SPICE extraction)
  - `netgen` (LVS)
  - `ngspice` >= 42 (schematic & post-layout SPICE simulation, with `.spiceinit` in repo root)
  - `klayout` (top-level Python `pya` assembly & `sky130A_mr.drc` signoff)

---

## 2. Step-by-Step Flow

### Step 1: Digital RTL & Synthesis (`rtl/`, `openroad/`)
```bash
make sim-rtl     # Runs rtl/tb_dig.v loopback (160 MHz)
make pnr         # Runs Yosys (openroad/synth.ys) + OpenROAD P&R (openroad/pnr.tcl)
make def2gds     # Converts build/adc_dac_dig_core.def -> build/adc_dac_dig_core.gds
```
- **Note**: `magic/def2gds.tcl` uses `gds readonly true` and `gds rescale false` before reading `sky130_fd_sc_hd.gds` so standard-cell implants and vias are preserved verbatim (`0` KLayout DRC errors on `adc_dac_dig_core.gds`).

### Step 2: Schematic Analog Simulation (`ngspice/`)
```bash
make sim-analog  # Runs ngspice/tb_analog.spice (OTA AC, DAC tran, ADC DSM2 tran)
```

### Step 3: Procedural Analog Layout, Extraction & LVS (`magic/`)
```bash
make analog-layout
```
- Executes `magic/build_analog_macros.tcl` followed by `magic/build_adc_dsm2.tcl` using `-rcfile $(MAGIC_RC) < script.tcl` without deleting `adc_dac_dig_core.mag` or `sky130_fd_sc_hd__*.mag`.
- Generates `.mag`, `.gds`, `.lef`, `_mag.spice` for all subcells (`inv_3v3`, `nand2_3v3`, `tgate_3v3`, `ls_hv2lv_3v3_1v8`, `ls_lv2hv_1v8_3v3`, `nonov_clk_3v3`, `comp_3v3`) and top macros (`ota_3v3`, `dac_1b_3v3`, `adc_dsm2_3v3`).

### Step 4: Post-Layout Analog Verification (`ngspice/`)
```bash
make sim-postlayout
```
- Runs `tb_ota_postlayout.spice` (real on-chip bias), `tb_dac_postlayout.spice` (`800..1000 ns` steady-state), and `tb_adc_postlayout.spice` (DC sweep) against the Magic-extracted netlists in `build/*_mag.spice`.

### Step 5: Top-Level Assembly & Signoff DRC (`klayout/`)
```bash
make assemble drc
make drc-full   # Runs sky130A_mr.drc with feol=true beol=true offgrid=true
```
- `klayout/assemble_chip.py` places `adc_dac_dig_core.gds`, `adc_dsm2_3v3.gds`, and `dac_1b_3v3.gds`, adds the outer double guard rings, `18 um` isolation moat, and 6 distinct non-overlapping `met5` inter-block nets (`clk`, `adc_bs`, `dac_bs`, `vccd`, `adc_vdda`, `shield`), writing `build/sky130_sd16_adcdac.gds`.
- `make drc` writes `build/klayout_drc_final.lyrdb` (`0` default violations); `make drc-full` reports full `feol/beol/offgrid` signoff counts (`4,431` items on die, predominantly inside `adc_dac_dig_core.gds` from `def2gds` and `dac_1b_3v3`/`adc_dsm2_3v3` `m2.5`/`via2.5`).

---

## 3. Tapeout Readiness Notes
Before submitting to a foundry shuttle (e.g., Caravel / Tiny Tapeout / MPW):
1. Resolve full KLayout `feol=true beol=true offgrid=true` DRC items (especially `m3.4`/`via2.5`/`li.3`/`npc.1` in `adc_dac_dig_core.gds` and `m2.5`/`via2.5` in `dac_1b_3v3`/`adc_dsm2_3v3`).
2. Run a long (4096+ cycle) transistor-level mixed-signal co-simulation FFT (`adc_dsm2_3v3` + `dac_1b_3v3` + digital core) to characterize full analog+digital ENOB/SNDR (beyond the 5-point DC transfer check), plus PVT/Monte Carlo corners (`ss`/`ff`/`sf`/`fs`, `-40C..125C`).
3. Add an ESD/I/O padframe (`sky130_fd_io`), sealring, metal density fill, antenna checks, and unified full-chip Netgen LVS.
