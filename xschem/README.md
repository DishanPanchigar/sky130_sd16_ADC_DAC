# Schematics & Symbols (`xschem/`)

Xschem schematics and symbols for the analog and top-level mixed-signal blocks:

- To open schematics locally, launch `xschem` with your PDK's `libs.tech/xschem/xschemrc` (`xschem --rcfile $PDK_ROOT/sky130A/libs.tech/xschem/xschemrc`).
- [`build_schematics.py`](build_schematics.py): Scripted schematic/symbol generator.
- Schematics & symbols: `adc_dac_top`, `adc_dac_dig_core`, `adc_dsm2_3v3`, `dac_1b_3v3`, `ota_3v3`, `ls_hv2lv_3v3_1v8`, `ls_lv2hv_1v8_3v3`.

See [`docs/ARCHITECTURE.md`](../docs/ARCHITECTURE.md) for circuit topology details.
