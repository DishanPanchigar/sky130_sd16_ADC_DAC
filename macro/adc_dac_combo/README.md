# `adc_dac_combo_top` Reusable Hard Macro (SKY130A)

Self-contained hard macro IP package for integrating the 16-bit 160 MHz Sigma-Delta ADC + DAC combo block into a larger SoC, Caravel user project, or OpenROAD/KLayout flow.

## Macro Deliverables

| File | Purpose |
|---|---|
| [`gds/adc_dac_combo_top.gds`](gds/adc_dac_combo_top.gds) | Full GDSII shifted to `(0, 0)` origin (`401.030 um x 161.240 um`) with 46 pin geometries & labels (`0` KLayout DRC errors) |
| [`lef/adc_dac_combo_top.lef`](lef/adc_dac_combo_top.lef) | Abstract LEF (`CLASS BLOCK`, `SIZE 401.030 BY 161.240`, 46 `PIN`s, `OBS` on `li1..met5`) |
| [`verilog/adc_dac_combo_top_stub.v`](verilog/adc_dac_combo_top_stub.v) | Synthesizable `(* blackbox *)` Verilog stub (`USE_POWER_PINS` supported) |
| [`lib/adc_dac_combo_top.lib`](lib/adc_dac_combo_top.lib) | Liberty timing/power stub (`160 MHz` `clk`, `pg_pin`s for `vccd`/`vssd`/`vdda`/`vssa`) |
| [`scripts/export_macro.py`](scripts/export_macro.py) | Reproducible KLayout `pya` script to regenerate GDS + LEF from `build/adc_dac_combo_top.gds` |

---

## Pin Summary (46 Perimeter-Exposed Pins, Outside Guard Rings)

| Domain | Pins | Layer | Edge / Access |
|---|---|---|---|
| **1.8V Digital** | `clk`, `rst_n`, `adc_en`, `dac_en`, `dac_data[15:0]`, `adc_data[15:0]`, `adc_valid` | `met3` | Top (`36` pins spread across `x = 13.35..198.92 um` at `5.30 um` pitch) & bottom (`dac_data[0]`), flying over `met1` guard rings |
| **3.3V Analog** | `vin`, `vcm`, `vrefp`, `vrefn` | `met4` | Bottom edge (`x = 216.32..219.82 um`, `1.0 um` pitch) in the open moat channel on the analog side |
| **3.3V Analog Out** | `dac_vout_3v3` | `met3` | Right edge (`x = 399.53..401.03 um`) |
| **Digital Power** | `vccd` (`1.8 V`), `vssd` (`0 V`) | `met4` | Top (`5` `1.2 um` stripes) & bottom (`6` `1.2 um` stripes) |
| **Analog Power** | `vdda` (`3.3 V`), `vssa` (`0 V`) | `met4` / `met3` | Top (`vdda`) & bottom (`vssa`) edges, isolated from digital `vccd`/`vssd` |

---

## Regenerating the Macro

From the repository root:

```bash
make macro
```
