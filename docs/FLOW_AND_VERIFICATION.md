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
make def2gds     # Converts build/adc_dac_dig_core.def -> build/adc_dac_dig_core.gds via klayout/def2gds.py
```
- **Note**: `klayout/def2gds.py` uses KLayout's native LEF/DEF importer with the PDK's `sky130A.map` and `sky130_fd_sc_hd.gds` (replacing `magic/def2gds.tcl`, which snapped `65 nm` via enclosures to `60 nm` and caused `3,686` false DRC items). Full signoff DRC on `adc_dac_dig_core.gds` is now **`1` item** (`li.6` on `VIA_L1M1_PR_MR`'s local origin).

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
- `make drc` writes `build/klayout_drc_final.lyrdb` (`0` default violations); `make drc-full` reports full `feol/beol/offgrid` signoff counts (`220` items on both die and macro, down `95.0%` from `4,431` / `4,467`).

---

## 3. Tapeout Readiness Notes
Before submitting to a foundry shuttle (e.g., Caravel / Tiny Tapeout / MPW):
1. Resolve the remaining `220` full KLayout `feol=true beol=true offgrid=true` DRC items (`m3.2`: 80, `m2.2`: 60, `m3.1`: 40, `m4.2`: 36 in compact `magic/build_adc_dsm2.tcl` leaf/mid cells, `3` PDK `urpm.1a` on `res_xhigh_po_0p69`, and `1` hierarchical `li.6` on `VIA_L1M1_PR_MR`).
2. Run a long (4096+ cycle) transistor-level mixed-signal co-simulation FFT (`adc_dsm2_3v3` + `dac_1b_3v3` + digital core) to characterize full analog+digital ENOB/SNDR (beyond the 5-point DC transfer check), plus PVT/Monte Carlo corners (`ss`/`ff`/`sf`/`fs`, `-40C..125C`).
3. Add an ESD/I/O padframe (`sky130_fd_io`), sealring, metal density fill, antenna checks, and unified full-chip Netgen LVS.
