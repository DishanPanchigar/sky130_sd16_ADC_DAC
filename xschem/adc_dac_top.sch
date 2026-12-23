v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {devices/ipin.sym} -300 -100 0 0 {name=p_vin lab=vin}
C {devices/ipin.sym} -300 -70 0 0 {name=p_vcm lab=vcm}
C {devices/ipin.sym} -300 -40 0 0 {name=p_vrefp lab=vrefp}
C {devices/ipin.sym} -300 -10 0 0 {name=p_vrefn lab=vrefn}
C {devices/ipin.sym} -300 20 0 0 {name=p_clk_160m lab=clk_160m}
C {devices/ipin.sym} -300 50 0 0 {name=p_rst_n lab=rst_n}
C {devices/ipin.sym} -300 80 0 0 {name=p_adc_en lab=adc_en}
C {devices/ipin.sym} -300 110 0 0 {name=p_dac_en lab=dac_en}
C {devices/ipin.sym} -300 140 0 0 {name=p_dac_data[15:0] lab=dac_data[15:0]}
C {devices/opin.sym} -300 170 0 0 {name=p_adc_data[15:0] lab=adc_data[15:0]}
C {devices/opin.sym} -300 200 0 0 {name=p_adc_valid lab=adc_valid}
C {devices/opin.sym} -300 230 0 0 {name=p_dac_vout_3v3 lab=dac_vout_3v3}
C {devices/iopin.sym} -300 260 0 0 {name=p_vccd lab=vccd}
C {devices/iopin.sym} -300 290 0 0 {name=p_vssd lab=vssd}
C {devices/iopin.sym} -300 320 0 0 {name=p_vdda lab=vdda}
C {devices/iopin.sym} -300 350 0 0 {name=p_vssa lab=vssa}
C {adc_dsm2_3v3.sym} -220 0 0 0 {name=X_adc_analog}
C {adc_dac_dig_core.sym} 40 0 0 0 {name=X_dig_core}
C {dac_1b_3v3.sym} 300 0 0 0 {name=X_dac_analog}
T {16-bit 160 MHz Sigma-Delta ADC+DAC Combo (3.3V Analog/IO + 1.8V SKY130HD Core)} -300 -180 0 0 0.35 0.35 {}
