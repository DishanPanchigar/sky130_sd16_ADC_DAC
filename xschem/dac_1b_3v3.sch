v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {devices/ipin.sym} -300 -100 0 0 {name=p_dac_bs_1v8 lab=dac_bs_1v8}
C {devices/opin.sym} -300 -70 0 0 {name=p_dac_vout_3v3 lab=dac_vout_3v3}
C {devices/iopin.sym} -300 -40 0 0 {name=p_vccd lab=vccd}
C {devices/iopin.sym} -300 -10 0 0 {name=p_vdda lab=vdda}
C {devices/iopin.sym} -300 20 0 0 {name=p_vssa lab=vssa}
C {ls_lv2hv_1v8_3v3.sym} -120 0 0 0 {name=X_ls}
C {devices/lab_pin.sym} -200 -30 0 0 {name=p_dac_bs_1v8_-200_-30 sig_type=std_logic lab=dac_bs_1v8}
C {devices/lab_pin.sym} -40 -30 0 0 {name=p_bs_3v3_-40_-30 sig_type=std_logic lab=bs_3v3}
C {devices/lab_pin.sym} -40 -10 0 0 {name=p_vccd_-40_-10 sig_type=std_logic lab=vccd}
C {devices/lab_pin.sym} -40 10 0 0 {name=p_vdda_-40_10 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} -40 30 0 0 {name=p_vssa_-40_30 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 60 -60 0 0 {name=M_dp L=0.5 W=10.0 nf=2 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 80 -30 0 0 {name=p_n_drv_80_-30 sig_type=std_logic lab=n_drv}
C {devices/lab_pin.sym} 40 -60 0 0 {name=p_bs_3v3_40_-60 sig_type=std_logic lab=bs_3v3}
C {devices/lab_pin.sym} 80 -90 0 0 {name=p_vdda_80_-90 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} 80 -60 0 0 {name=p_vdda_80_-60 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 60 60 0 0 {name=M_dn L=0.5 W=4.0 nf=2 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 80 30 0 0 {name=p_n_drv_80_30 sig_type=std_logic lab=n_drv}
C {devices/lab_pin.sym} 40 60 0 0 {name=p_bs_3v3_40_60 sig_type=std_logic lab=bs_3v3}
C {devices/lab_pin.sym} 80 90 0 0 {name=p_vssa_80_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 80 60 0 0 {name=p_vssa_80_60 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 180 -60 0 0 {name=M_dp2 L=0.5 W=10.0 nf=2 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 200 -30 0 0 {name=p_n_drv2_200_-30 sig_type=std_logic lab=n_drv2}
C {devices/lab_pin.sym} 160 -60 0 0 {name=p_n_drv_160_-60 sig_type=std_logic lab=n_drv}
C {devices/lab_pin.sym} 200 -90 0 0 {name=p_vdda_200_-90 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} 200 -60 0 0 {name=p_vdda_200_-60 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 180 60 0 0 {name=M_dn2 L=0.5 W=4.0 nf=2 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 200 30 0 0 {name=p_n_drv2_200_30 sig_type=std_logic lab=n_drv2}
C {devices/lab_pin.sym} 160 60 0 0 {name=p_n_drv_160_60 sig_type=std_logic lab=n_drv}
C {devices/lab_pin.sym} 200 90 0 0 {name=p_vssa_200_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 200 60 0 0 {name=p_vssa_200_60 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/res_xhigh_po.sym} 300 -40 0 0 {name=R_lpf1 model=res_xhigh_po W=1.0 L=25.0 mult=1 spiceprefix=X}
C {devices/lab_pin.sym} 300 -70 0 0 {name=p_n_drv2_300_-70 sig_type=std_logic lab=n_drv2}
C {devices/lab_pin.sym} 300 -10 0 0 {name=p_n_rc1_300_-10 sig_type=std_logic lab=n_rc1}
C {devices/lab_pin.sym} 280 -40 0 0 {name=p_vssa_280_-40 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/cap_mim_m3_1.sym} 300 80 0 0 {name=C_lpf1 model=cap_mim_m3_1 W=20.0 L=20.0 MF=1 spiceprefix=X}
C {devices/lab_pin.sym} 300 50 0 0 {name=p_n_rc1_300_50 sig_type=std_logic lab=n_rc1}
C {devices/lab_pin.sym} 300 110 0 0 {name=p_vssa_300_110 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/res_xhigh_po.sym} 440 -40 0 0 {name=R_lpf2 model=res_xhigh_po W=1.0 L=25.0 mult=1 spiceprefix=X}
C {devices/lab_pin.sym} 440 -70 0 0 {name=p_n_rc1_440_-70 sig_type=std_logic lab=n_rc1}
C {devices/lab_pin.sym} 440 -10 0 0 {name=p_dac_vout_3v3_440_-10 sig_type=std_logic lab=dac_vout_3v3}
C {devices/lab_pin.sym} 420 -40 0 0 {name=p_vssa_420_-40 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/cap_mim_m3_1.sym} 440 80 0 0 {name=C_lpf2 model=cap_mim_m3_1 W=20.0 L=20.0 MF=1 spiceprefix=X}
C {devices/lab_pin.sym} 440 50 0 0 {name=p_dac_vout_3v3_440_50 sig_type=std_logic lab=dac_vout_3v3}
C {devices/lab_pin.sym} 440 110 0 0 {name=p_vssa_440_110 sig_type=std_logic lab=vssa}
