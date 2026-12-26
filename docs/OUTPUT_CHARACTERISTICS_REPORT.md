# Output Characteristics & Signoff Verification Report

This report summarizes all measured simulation outputs, real Magic `extresist` R+C PEX results, full-signoff KLayout DRC checks, Netgen LVS results, and top-level connectivity verification for `sky130_sd16_adcdac` (`432.410 × 202.700 µm`, `87,649.5 µm² = 0.08765 mm²`).

---

## 1. Digital-Only Loopback Characteristics (`dac_dsm2 -> adc_decim_sinc3`)

> **Scope Note**: The loopback metrics below characterize the **1.8 V digital modulator + Sinc3 decimator only** (`dac_dsm2` directly feeding `adc_decim_sinc3`) and do not include analog ADC/DAC non-idealities.

| Simulation | Configuration | Measured Output | Source |
|---|---|---|---|
| **Behavioral Digital Loopback (`iverilog`)** | `rtl/tb_dig.v`, `160 MHz`, `OSR = 256` (`1099` decimated samples) | `SNDR = 94.33 dB`, `SFDR = 104.10 dB`, `ENOB = 15.38 bits` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Post-Route Gate-Level Loopback (`iverilog`)** | `build/adc_dac_dig_core_pnr.v` + `rtl/tb_dig.v`, 1024-pt FFT | `SNDR = 94.27 dB`, `SFDR = 104.18 dB`, `ENOB = 15.37 bits` | [`docs/DESIGN_SUMMARY.md`](DESIGN_SUMMARY.md) |
| **Sinc3 Full-Scale Saturation (`iverilog`)** | Constant all-`1` bitstream input | `adc_data = 65535` (`16'hFFFF`, saturated cleanly) | [`rtl/adc_decim_sinc3.v`](../rtl/adc_decim_sinc3.v) |

---

## 2. Analog Post-Layout `ngspice` Characteristics (`tt`, `25°C`)

Upgraded silicon: **`ota_3v3` (`W2_cc16_rz0.5`)** (`W=48 µm nf=8` diff-pair/loads/tail/outn, `W=128 µm nf=16` `M_outp`, `C_c = 16×16 µm`, `R_z = 1p41 l=0.50 µm`, matched `XM_bias 48 µm nf=8` + `XR_bias l=6.0 µm`) and **`ls_lv2hv_1v8_3v3` (`7.0/3.5 µm nf=2` input inverter)**.

| Block | LVS-Extracted (`build/*_mag.spice`) | Real R+C PEX (`build/*_pex.spice`) | Key Conditions / Notes |
|---|---|---|---|
| **`nonov_clk_3v3`** | **`DEAD_12 = +537.4 ps`**, **`DEAD_21 = +536.7 ps`** | — | `160 MHz`, `20 fF` load (zero overlap) |
| **`ota_3v3`** (`200 fF` load) | **`Gain = 65.79 dB`**, **`UGBW = 344.84 MHz`**, **`PM = +55.46°`** | **`65.79 dB`**, **`314.35 MHz` (`-8.8%`)**, **`+50.81°` (`-4.65°`)** | `443 R + 216 C`; `vbias = 1.058 V`, `I_tot = 759.1 uA` |
| **`dac_1b_3v3`** (`160 MHz`, 50% duty) | **`vavg = 1.6485 V` (`-1.5 mV`)**, **`4.30 mVpp`** | **`vavg = 1.6454 V` (`-4.6 mV`)**, **`4.87 mVpp`** | `158 R + 132 C` (`ignore vssa`); DC `0->0.0000 V`, `1.8->3.3000 V`, `54.2 pA` static |
| **`comp_3v3`** | `inp=2.0 V -> q=3.300 V, qb=0.000 V`; `inp=1.3 V -> q=0.000 V, qb=3.300 V` | — | `inn = 1.65 V`, `160 MHz` StrongARM + SR latch |
| **`adc_dsm2_3v3`** (`160 MHz` DC sweep, `C_f1=14x14`) | `0.70 V -> 19.1%`, `0.825 V -> 22.7%`, `1.65 V -> 48.4%`, `2.475 V -> 74.2%`, `2.60 V -> 78.1%` | **`507 C` @ `80 MHz`: `21.9% / 46.9% / 66.4%`** *(see §2d for `160 MHz` PEX findings!)* | **`int1 ∈ [+0.23, +2.99] V`**, **`int2 ∈ [+0.62, +2.70] V`** (zero clipping or undershoot) |

![Post-Layout OTA AC Response: LVS vs Real R+C PEX](images/xschem_ota_ac.png)

---

## 2a. Post-Layout Coherent Sine-Wave FFT (`adc_dsm2_3v3`, `160 MHz`)

`4,096` clock cycles at `f_clk = 160 MHz` (`384` startup cycles skipped, `J = 3` coherent cycles -> `f_in = 117.1875 kHz`, `V_in = 1.65 ± 0.80 V` -> `0.85..2.45 V`):
- **Internal swing**: `int1 ∈ [+0.43, +2.82] V`, `int2 ∈ [+0.64, +2.65] V`, mean bitstream = `0.4844`.
- **Harmonics vs baseline (`cb1785e` -> `W2_cc16_rz0.5`)**:
  - `HD2`: `-30.28 dBc` -> **`-56.62 dBc`** (**`↓26.3 dB`**)
  - `HD3`: `-25.34 dBc` -> **`-50.49 dBc`** (**`↓25.2 dB`**)
  - `HD4`: `-32.66 dBc` -> **`-65.24 dBc`** (**`↓32.6 dB`**)
  - `HD5`: `-43.80 dBc` -> **`-57.38 dBc`** (**`↓13.6 dB`**)

| Bandwidth / OSR | Baseline `SNDR` (`ENOB`) | Upgraded `W2` `SNDR` (dB) | Upgraded `W2` `ENOB` | Improvement |
|---|---:|---:|---:|---:|
| `OSR = 16` (`5.00 MHz`) | `22.35 dB` (`3.42 b`) | **`34.71`** | **`5.47 b`** | `+12.36 dB` (`+2.05 b`) |
| `OSR = 32` (`2.50 MHz`) | `23.12 dB` (`3.55 b`) | **`43.02`** | **`6.85 b`** | `+19.90 dB` (`+3.30 b`) |
| `OSR = 64` (`1.25 MHz`) | `23.29 dB` (`3.58 b`) | **`48.25`** | **`7.72 b`** | **`+24.96 dB` (`+4.14 b`)** |
| `OSR = 128` (`625 kHz`) | `23.52 dB` (`3.61 b`) | **`48.78`** | **`7.81 b`** | **`+25.26 dB` (`+4.20 b`)** |
| `OSR = 256` (`312.5 kHz`) | `28.43 dB` (`4.43 b`) | **`54.13`** | **`8.70 b`** | **`+25.70 dB` (`+4.27 b`)** |

> **Honest Interpretation**: Upgrading `ota_3v3` to `W2_cc16_rz0.5` eliminated the settling-time harmonic bottleneck (`HD3` down `25.2 dB`) and lifted `adc_dsm2_3v3` LVS-extracted dynamic range by **`+4.1 to +4.3 bits`** (`3.58 -> 7.72 b` at `OSR=64`, `4.43 -> 8.70 b` at `OSR=256`). Reaching `>12–14` analog bits in silicon still requires a fully differential modulator with bootstrapped sampling switches.

![Post-Layout ADC Coherent Sine-Wave FFT](images/dynamic_adc_fft.png)

---

## 2b. Post-Layout Coherent Sine-Wave FFT (`dac_1b_3v3`, LVS vs Real R+C PEX)

`4,096` clock cycles at `f_clk = 160 MHz` (`J = 3`, `f_in = 117.1875 kHz`, `.9e` PWL timestamps with end-time assertion, `169,665` LVS / `163,888` PEX rows). Widening `ls_lv2hv_1v8_3v3`'s input inverter from `2.0/1.0` to **`7.0/3.5 µm (nf=2)`** cut TT pulse-width skew 750× (`+150.4 ps -> +0.2 ps`) with zero extra transistors:

| Metric | Old `ls (2/1)` LVS | New `ls (7.0/3.5 nf=2)` LVS | New `ls (7.0/3.5 nf=2)` R+C PEX (`158 R + 132 C`) |
|---|---:|---:|---:|
| Output swing (V) | `[0.5633, 2.7564]` | `[0.5511, 2.7448]` | `[0.5555, 2.7389]` |
| Mean DC offset vs `1.650 V` | `+16.9 mV` (`1.6669 V`) | **`-1.4 mV` (`1.6486 V`)** | **`-2.9 mV` (`1.6471 V`)** |
| `HD2` (dBc) | `-47.81` | **`-65.46`** (`↓17.7 dB`) | **`-60.13`** (`↓12.3 dB`) |
| `HD3` (dBc) | `-65.00` | **`-79.24`** | **`-86.73`** |
| `HD4` / `HD5` (dBc) | `-63.57 / -63.73` | **`-93.23 / -96.85`** | **`-82.61 / -82.94`** |
| `OSR = 16` (`5.00 MHz`) | `46.00 dB` (`7.35 b`) | **`52.21 dB` (`8.38 b`)** | **`52.09 dB` (`8.36 b`)** |
| `OSR = 32` (`2.50 MHz`) | `46.98 dB` (`7.51 b`) | **`58.50 dB` (`9.42 b`)** | **`56.82 dB` (`9.15 b`)** |
| `OSR = 64` (`1.25 MHz`) | `47.32 dB` (`7.57 b`) | **`63.77 dB` (`10.30 b`)** | **`59.50 dB` (`9.59 b`)** |
| `OSR = 128` (`625 kHz`) | `47.51 dB` (`7.60 b`) | **`65.28 dB` (`10.55 b`)** | **`60.07 dB` (`9.69 b`)** |
| `OSR = 256` (`312.5 kHz`) | `47.78 dB` (`7.64 b`) | **`65.44 dB` (`10.58 b`)** | **`60.12 dB` (`9.69 b`)** |

![Post-Layout DAC Coherent Sine-Wave FFT: LVS vs Real R+C PEX](images/dynamic_dac_fft.png)

---

## 2c. Post-Layout PVT Corners & `tt_mm` Monte Carlo (`N = 20`)

### `ota_3v3` (`W2_cc16_rz0.5`, `200 fF`, real `XM_bias 48u nf=8` + `XR_bias l=6.0`)
| Corner | Temp (°C) | `V_DDA` (V) | DC Gain (dB) | UGBW (MHz) | Phase Margin (°) | `V_bias` (V) | `I_vdda` (uA) |
|---|---:|---:|---:|---:|---:|---:|---:|
| `tt` | `25` | `3.30` | `65.79` | `344.84` | **`+55.46`** | `1.058` | `759.1` |
| `ss` | `125` | `2.97` | `61.71` | `227.40` | **`+47.71`** | `1.045` | `739.5` |
| **`ff`** | **`-40`** | **`3.63`** | **`68.43`** | **`594.21`** | **`+55.51`** *(was `+35.64°`!)* | `1.054` | `790.9` |
| `sf` | `25` | `3.30` | `65.44` | `350.79` | **`+49.02`** | `0.992` | `788.1` |
| `fs` | `25` | `3.30` | `65.87` | `333.15` | **`+61.29`** | `1.126` | `730.3` |
| `tt` | `125` | `2.97` | `61.76` | `251.65` | **`+51.46`** | `0.993` | `764.3` |
| `tt` | `-40` | `3.63` | `68.48` | `498.41` | **`+55.14`** | `1.101` | `771.6` |
| **PEX (`tt`)** | `25` | `3.30` | **`65.79`** | **`314.35`** | **`+50.81`** | `1.058` | `759.1` |

*All 7 PVT corners now exceed **`+47.7°`** phase margin (old `ff/-40°C` was `+35.64°`).*

### `dac_1b_3v3` PVT Corners (`160 MHz`, `ls_lv2hv 7.0/3.5 nf=2`)
| Corner | Temp (°C) | `V_DDA` (V) | `vout_avg` (V) | Offset vs `V_DDA/2` | Old Offset (`2/1`) | `vout_pp` (mVpp) |
|---|---:|---:|---:|---:|---:|---:|
| `tt` | `25` | `3.30` | `1.6489` | **`-1.1 mV`** | `+78.9 mV` | `4.34` |
| `ss` | `125` | `2.97` | `1.5038` | **`+18.8 mV`** | `+142.2 mV` | `3.10` |
| `ff` | `-40` | `3.63` | `1.7991` | **`-15.9 mV`** | `+27.4 mV` | `6.51` |
| `sf` | `25` | `3.30` | `1.6494` | **`-0.6 mV`** | `+102.8 mV` | `4.34` |
| `fs` | `25` | `3.30` | `1.6598` | **`+9.8 mV`** | `+76.9 mV` | `4.36` |

### Monte Carlo Mismatch (`tt_mm`, `N = 20 / 20`, 100% Yield)
- **`ota_3v3` (closed-loop DC servo `L=1e6 H, C=1e6 F`)**: `Gain = 65.71 ± 0.07 dB`, `UGBW = 346.72 ± 6.37 MHz`, `PM = +55.83 ± 0.60°`, **`V_os = +1.73 ± 2.82 mV`** (`[-1.84, +6.80] mV`, **33% lower σ** than old `4.22 mV`), `I_vdda = 764.1 ± 7.4 uA`.

![Post-Layout PVT Summary](images/pvt_mc_summary.png)

---

## 2d. Real R+C PEX Findings (`adc_dsm2_3v3`, Magic `extresist`)

Generating real R+C PEX (`make pex`) exposed three genuine physical-layout insights hidden by LVS-only extraction:

| Extraction / Condition | `0.825 V` | `1.650 V` | `2.475 V` | Finding |
|---|---:|---:|---:|---|
| LVS-only (`0 R, 0 C`, `160 MHz`) | `22.7%` | `48.4%` | `74.2%` | Baseline clean linear tracking |
| Full `extresist` (`3,841 R, 1,964 C`, `160 MHz`) | `65.0%` | `64.3%` | `48.6%` | Magic `extresist` extracts `920 / 859 / 469 kΩ` `psub` bulk resistance on `vssa` & `5.6 kΩ` `nwell` resistance on `vdda` (requires PDN/IR tool or `extresist ignore vssa vdda`) |
| Signal R+C PEX (`1,394 R, 1,286 C`, `ignore vssa vdda`, `160 MHz`) | `50.0%` | `50.0%` | `50.0%` | Max signal `R = 568 Ω` (`tgate` poly gate); dominated by C-only effects below |
| C-only PEX (`507 C`, **`160 MHz`**) | `25.0%` | `25.0%` | `25.0%` | Locked: `ONLY_clk (266 C)` (`111 / 104 / 92 / 74 fF` on `phi1/2` driven by tiny `W=3/1.5` `inv_3v3`!) + `ONLY_comp (56 C)` (`n_op=14.81 fF` vs `n_on=12.51 fF`, `+18.4%`) |
| C-only PEX (`NO_CLK_COMP`, `185 C`, `160 MHz`) | **`25.0%`** | **`48.4%`** | **`74.2%`** | `ota0`, `ota1`, `tgate`, `gate`, `other` caps are completely clean at `160 MHz` |
| **C-only PEX (`ALL 507 C`, `80 MHz`)** | **`21.9%`** | **`46.9%`** | **`66.4%`** | **Clean monotonic tracking with ALL 507 real parasitic caps at `f_clk ≤ 80 MHz`** |
| **C-only PEX (`ALL 507 C`, `40 MHz`)** | **`21.9%`** | **`46.9%`** | **`67.2%`** | **Clean monotonic tracking with ALL 507 real parasitic caps at `40 MHz`** |

---

## 2e. Continuous-Time PWL Post-Layout Full-Chain Co-Simulation (Final Silicon, `160 MHz`)

End-to-end 5-point sweep chaining `dac_dsm2` -> **`build/dac_1b_3v3_mag.spice` (`7.0/3.5 nf=2`)** -> actual continuous-time `dac_vout_3v3(t)` `.9e` PWL waveform -> **`build/adc_dsm2_3v3_mag.spice` (`W2_cc16_rz0.5`, `C_f1=14×14`)** -> real **gate-level P&R `Sinc3`** (`build/adc_dac_dig_core_pnr.v` with `sky130_fd_sc_hd.v`):

| `dac_data` | `dac_duty` | `dac_vout_3v3` (avg) | `dac_vout_pp` | `adc_duty` | `adc_data` (`P&R Sinc3`) | `int1` Swing | `int2` Swing |
|---|---|---|---|---|---|---|---|
| `0x2000` (`8192`) | `0.2188` | `0.717 V` | `63.5 mV` | `0.1992` | `13056` | `[+0.23, +1.13] V` | `[+0.61, +2.11] V` |
| `0x4000` (`16384`) | `0.3125` | `1.027 V` | `78.7 mV` | `0.2891` | `18944` | `[+0.67, +1.42] V` | `[+0.68, +2.22] V` |
| `0x8000` (`32768`) | `0.5000` | `1.648 V` | `27.6 mV` | `0.4805` | `31488` | `[+1.28, +2.08] V` | `[+0.70, +2.51] V` |
| `0xC000` (`49152`) | `0.6875` | `2.270 V` | `57.3 mV` | `0.6758` | `44288` | `[+1.92, +2.66] V` | `[+0.96, +2.59] V` |
| `0xE000` (`57344`) | `0.7812` | `2.580 V` | `68.8 mV` | `0.7734` | `50688` | `[+2.22, +2.95] V` | `[+1.09, +2.69] V` |

- **End-to-end linear fit (`dac_data -> P&R Sinc3`)**: slope = **`0.7680`** (ideal `0.7500`), offset = `+6526 LSB` (ideal `+8192`), **`R² = 0.99986`** *(was `0.99521`)*, **max deviation = `0.36% FS`** *(6.5× better than `2.34% FS`!)*.
- **Post-layout ADC linear fit (`dac_vout -> adc_duty`)**: slope = **`0.3092 /V`** (ideal `0.3030 /V`), offset = `-0.0261`, **`R² = 0.99987`** *(was `0.99556`)*, **max error vs ideal `V/3.3` = `2.21% FS`** *(was `3.74% FS`)*.
- **Zero low-input clipping**: `int1 >= +0.23 V` everywhere (was `-0.12 V`!).

![5-Point Continuous-Time PWL Full-Chain Co-Simulation](images/full_chain_cosim.png)

---

## 3. Physical DRC & Connectivity Verification

| Check | Tool / Rule Deck | Target | Result | Report / Artifact |
|---|---|---|---|---|
| **Digital Route DRC** | OpenROAD | `build/adc_dac_dig_core.def` | **0** violations | [`build/dig_route_drc.rpt`](../build/dig_route_drc.rpt) |
| **Digital Core Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/adc_dac_dig_core.gds` (`macro_resolution_mode = 2`) | **0** violations (real stdcell silicon) | `make def2gds` |
| **Analog `ota_3v3` Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/ota_3v3.gds` (`W2_cc16_rz0.5`, `1p41 l=0.50`) | **0** violations | `magic/build_analog_macros.tcl` |
| **Analog `dac_1b_3v3` Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/dac_1b_3v3.gds` (`ls 7.0/3.5 nf=2`, `1p41` LPF) | **0** violations | `magic/build_analog_macros.tcl` |
| **Analog `adc_dsm2_3v3` Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/adc_dsm2_3v3.gds` (`2× W2`, `XM_bias nf=8`, `C_f1=14x14`) | **0** violations | `magic/build_adc_dsm2.tcl` |
| **Top-Level Die Default DRC** | KLayout `sky130A_mr.drc` (default) | `build/sky130_sd16_adcdac.gds` | **0** violations | [`build/klayout_drc_final.lyrdb`](../build/klayout_drc_final.lyrdb) |
| **Top-Level Die Full DRC** | KLayout `sky130A_mr.drc` (full) | `build/sky130_sd16_adcdac.gds` (`432.41 × 202.70 µm`) | **0** violations | `make drc-full` |
| **Hard Macro Full DRC** | KLayout `sky130A_mr.drc` (full) | `macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds` | **0** violations | `make macro` |
| **`met5` Inter-Block Isolation** | KLayout `pya.Region(72,20).merged()` | Die & Macro GDS | **6 distinct polygons**, **0** shorts | Verified directly |
| **BEOL Pin Connectivity & Shorts** | KLayout `pya.Region` direct overlap | `macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds` | **63 / 63** top-level (`314/314` recursive, **46** unique pins), **0** shorts | Verified directly |

---

## 4. Netgen LVS Summary (`build/*_lvs.rpt`)

| Cell | Status | Notes |
|---|---|---|
| `ota_3v3` | **PASS** | `Circuits match uniquely` (`prop_err=0`, `W2_cc16_rz0.5`, 57 fingers merged -> 9 devices) |
| `dac_1b_3v3` | **PASS** | `Circuits match uniquely` (`prop_err=0`, `ls_lv2hv 7.0/3.5 nf=2`) |
| `comp_3v3` | **PASS** | `Circuits match uniquely` |
| `nonov_clk_3v3` | **PASS** | `Circuits match uniquely` |
| `ls_lv2hv_1v8_3v3` | **PASS** | `Circuits match uniquely` (`7.0/3.5 nf=2` input inverter) |
| `ls_hv2lv_3v3_1v8` | **PASS** | `Circuits match uniquely` |
| `tgate_3v3` | **PASS** | `Circuits match uniquely` |
| `nand2_3v3` | **PASS** | `Circuits match uniquely` |
| `inv_3v3` | **PASS** | `Circuits match uniquely` |
| `adc_dsm2_3v3` | **PASS** | `Circuits match uniquely` (`prop_err=0`, `2× W2`, `XM_bias 48u nf=8`, `XR_bias l=6.0`) |

---

## 5. Remaining Gaps Before Foundry Tapeout

1. **`160 MHz` Full-PEX Analog Clock Buffer & Comparator Symmetry**: Under all `507` extracted parasitic capacitances, `adc_dsm2_3v3` operates cleanly at **`≤ 80 MHz`** (`21.9% / 46.9% / 66.4%`). For full `160 MHz` C-PEX operation, buffer `nonov_clk_3v3` outputs (`W_p=12, W_n=6`) to drive `~111 fF` `phi1/phi2` routing and balance `comp_3v3` `n_op`/`n_on` routing (`14.81` vs `12.51 fF`).
2. **Power-Grid IR Signoff & Tapeout Packaging**: Use OpenROAD PSM/dedicated IR extraction (instead of Magic `extresist`'s bulk `psub`/`nwell` resistors), add an ESD/I/O padframe (`sky130_fd_io`), sealring, metal-density fill, antenna checks on `met5`, and unified full-chip Netgen LVS.
3. **High-Resolution Analog Redesign (`>12–14 b`)**: Reaching true 14–16 bit analog ENOB in silicon requires a fully differential SC modulator with bootstrapped sampling switches.
