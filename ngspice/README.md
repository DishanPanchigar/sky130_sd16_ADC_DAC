# Analog & Post-Layout SPICE Verification (`ngspice/`)

Schematic-level and Magic-extracted post-layout `ngspice` testbenches (SKY130A `tt`, 25°C):

- [`analog_blocks.spice`](analog_blocks.spice): Transistor-level schematic netlists for `ota_3v3`, `dac_1b_3v3`, `adc_dsm2_3v3`, and all 7 hierarchical subcells.
- [`tb_analog.spice`](tb_analog.spice): Schematic verification of `ota_3v3` (AC), `dac_1b_3v3` (transient), and `adc_dsm2_3v3` (160 MHz transient). Run with `make sim-analog`.
- [`tb_ota_postlayout.spice`](tb_ota_postlayout.spice): Post-layout AC testbench for `build/ota_3v3_mag.spice` (`25.86 dB`, `1.658 GHz` UGBW).
- [`tb_dac_postlayout.spice`](tb_dac_postlayout.spice): Post-layout 160 MHz transient testbench for `build/dac_1b_3v3_mag.spice` (`vout_avg = 1.856 V`, `vout_pp = 74.5 mV`).
- [`tb_adc_postlayout.spice`](tb_adc_postlayout.spice): Post-layout 160 MHz 9-port transient testbench for `build/adc_dsm2_3v3_mag.spice` (`adc_bs_1v8` `0V <-> 1.8V`). Run all post-layout sims with `make sim-postlayout`.
- [`analyze_fft.py`](analyze_fft.py): Coherent FFT / SNDR / SFDR / ENOB analysis helper.

See [`docs/OUTPUT_CHARACTERISTICS_REPORT.md`](../docs/OUTPUT_CHARACTERISTICS_REPORT.md) for measured schematic and post-layout results.
