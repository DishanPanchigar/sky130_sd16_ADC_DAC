# Digital RTL (`rtl/`)

1.8V synthesizable Verilog (`sky130_fd_sc_hd`, `160 MHz` clock domain) and testbench:

- [`adc_dac_dig_core.v`](adc_dac_dig_core.v): Top-level digital core integrating the ADC decimator and DAC modulator.
- [`adc_decim_sinc3.v`](adc_decim_sinc3.v): 25-bit 3rd-order CIC (`Sinc3`) decimation filter (`OSR = 256`, `625 kS/s` 16-bit PCM output) with carry-select accumulators and 3-stage pipelined comb differentiators.
- [`dac_dsm2.v`](dac_dsm2.v): 20-bit 2nd-order Error-Feedback $\Delta\Sigma$ Modulator (EFM2) with 3:2 carry-save reduction and 10+10-bit carry-select adder.
- [`tb_dig.v`](tb_dig.v): 160 MHz loopback testbench (`dac_bs -> adc_bs`). Run with `make sim-rtl` (`iverilog` + `vvp`).

See [`docs/DATASHEET.md`](../docs/DATASHEET.md) and [`docs/OUTPUT_CHARACTERISTICS_REPORT.md`](../docs/OUTPUT_CHARACTERISTICS_REPORT.md) for loopback FFT metrics (`94.27 dB` SNDR, `15.37` ENOB gate-level).
