# Convert OpenROAD DEF to full GDS using SKY130A standard cell GDS
lef read /home/PDKs/sky130A/libs.ref/sky130_fd_sc_hd/techlef/sky130_fd_sc_hd__nom.tlef
lef read /home/PDKs/sky130A/libs.ref/sky130_fd_sc_hd/lef/sky130_fd_sc_hd.lef
def read /home/dishan0701/ADC_DAC/build/adc_dac_dig_core.def
gds readonly true
gds rescale false
gds read /home/PDKs/sky130A/libs.ref/sky130_fd_sc_hd/gds/sky130_fd_sc_hd.gds
load adc_dac_dig_core
select top cell
gds write /home/dishan0701/ADC_DAC/build/adc_dac_dig_core.gds
quit -noprompt
