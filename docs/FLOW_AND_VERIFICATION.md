# EDA Flow & Verification Guide

## 1. Prerequisites
- **PDK**: `sky130A` installed at `/home/PDKs/sky130A` (override with `PDK_ROOT=...` in `make`).
- **Tools**:
  - `iverilog` + `vvp` (RTL & gate-level simulation)
  - `yosys` (logic synthesis)
  - `openroad` (floorplan, CTS, P&R, STA, route DRC)
  - `magic` >= 8.3 (custom analog layout, GDS export, SPICE extraction)
  - `netgen` (LVS)
  - `ngspice` >= 42 (schematic & post-layout SPICE simulation; copy `$PDK_ROOT/sky130A/libs.tech/ngspice/spinit` to `.spiceinit` locally if needed)
  - `klayout` (top-level Python `pya` assembly & `sky130A_mr.drc` signoff)

---

## 2. Step-by-Step Flow

### Step 1: Digital RTL & Synthesis (`rtl/`, `openroad/`)
```bash
make sim-rtl     # Runs rtl/tb_dig.v loopback (160 MHz)
make pnr         # Runs Yosys (openroad/synth.ys) + OpenROAD P&R (openroad/pnr.tcl)
make def2gds     # Converts build/adc_dac_dig_core.def -> build/adc_dac_dig_core.gds via klayout/def2gds.py
```
- **Note**: `klayout/def2gds.py` uses KLayout's native LEF/DEF importer with the PDK's `sky130A.map`, `sky130_fd_sc_hd.gds`, and `macro_resolution_mode = 2` (embedding full real `sky130_fd_sc_hd.gds` silicon polygons instead of LEF abstracts). Standalone full signoff DRC (`feol=true beol=true offgrid=true`) on `adc_dac_dig_core.gds` is **`0` violations** (down from `3,686`).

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
- `make drc` writes `build/klayout_drc_final.lyrdb` (`0` default violations); `make drc-full` writes `build/klayout_drc_full.lyrdb` (**`0` full `feol/beol/offgrid` violations** on both die and macro, down from `4,431` / `4,467`).

---

## 3. Tapeout Readiness Notes
Completed in this revision:
- **0 full-signoff KLayout DRC** (`feol=true beol=true offgrid=true`) across digital core (real `sky130_fd_sc_hd.gds` silicon), all analog macros (`res_xhigh_po_1p41`), top-level die, and exported hard macro.
- **10/10 Netgen LVS** (`Circuits match uniquely.`, `0` property errors).
- **Post-layout dynamic sine FFT (`N=4096`)**, **PVT corners (`tt/ss/ff/sf/fs`, `-40..125°C`, `±10%`)**, **`tt_mm` Monte Carlo (`N=20`)**, and **`C_f1=14x14 um` `int1`/`int2` rail-headroom trimming**.

Remaining before a foundry shuttle (MPW / Caravel / Tiny Tapeout):
1. Improve single-ended ADC dynamic linearity (`HD3 = -25.3 dBc`, `HD2 = -30.3 dBc`) via differential topology, bootstrapped switches, and higher OTA UGBW/settling margin if `> 10-bit` post-layout analog ENOB is required.
2. Add an ESD/I/O padframe (`sky130_fd_io`), sealring, metal density fill, antenna checks, and unified full-chip Netgen LVS.
