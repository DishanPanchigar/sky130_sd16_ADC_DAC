v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {devices/ipin.sym} -300 -100 0 0 {name=p_in_1v8 lab=in_1v8}
C {devices/opin.sym} -300 -70 0 0 {name=p_out_3v3 lab=out_3v3}
C {devices/iopin.sym} -300 -40 0 0 {name=p_vccd lab=vccd}
C {devices/iopin.sym} -300 -10 0 0 {name=p_vdda lab=vdda}
C {devices/iopin.sym} -300 20 0 0 {name=p_vssa lab=vssa}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -140 -60 0 0 {name=M_invp L=0.5 W=2.0 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} -120 -30 0 0 {name=p_in_b_-120_-30 sig_type=std_logic lab=in_b}
C {devices/lab_pin.sym} -160 -60 0 0 {name=p_in_1v8_-160_-60 sig_type=std_logic lab=in_1v8}
C {devices/lab_pin.sym} -120 -90 0 0 {name=p_vccd_-120_-90 sig_type=std_logic lab=vccd}
C {devices/lab_pin.sym} -120 -60 0 0 {name=p_vccd_-120_-60 sig_type=std_logic lab=vccd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -140 60 0 0 {name=M_invn L=0.5 W=1.0 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} -120 30 0 0 {name=p_in_b_-120_30 sig_type=std_logic lab=in_b}
C {devices/lab_pin.sym} -160 60 0 0 {name=p_in_1v8_-160_60 sig_type=std_logic lab=in_1v8}
C {devices/lab_pin.sym} -120 90 0 0 {name=p_vssa_-120_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} -120 60 0 0 {name=p_vssa_-120_60 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 60 0 0 {name=M_n1 L=0.5 W=6.0 nf=2 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 20 30 0 0 {name=p_n_l_20_30 sig_type=std_logic lab=n_l}
C {devices/lab_pin.sym} -20 60 0 0 {name=p_in_1v8_-20_60 sig_type=std_logic lab=in_1v8}
C {devices/lab_pin.sym} 20 90 0 0 {name=p_vssa_20_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 20 60 0 0 {name=p_vssa_20_60 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 120 60 0 0 {name=M_n2 L=0.5 W=6.0 nf=2 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 140 30 0 0 {name=p_n_r_140_30 sig_type=std_logic lab=n_r}
C {devices/lab_pin.sym} 100 60 0 0 {name=p_in_b_100_60 sig_type=std_logic lab=in_b}
C {devices/lab_pin.sym} 140 90 0 0 {name=p_vssa_140_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 140 60 0 0 {name=p_vssa_140_60 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 -60 0 0 {name=M_p1 L=0.5 W=1.5 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 20 -30 0 0 {name=p_n_l_20_-30 sig_type=std_logic lab=n_l}
C {devices/lab_pin.sym} -20 -60 0 0 {name=p_n_r_-20_-60 sig_type=std_logic lab=n_r}
C {devices/lab_pin.sym} 20 -90 0 0 {name=p_vdda_20_-90 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} 20 -60 0 0 {name=p_vdda_20_-60 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 120 -60 0 0 {name=M_p2 L=0.5 W=1.5 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 140 -30 0 0 {name=p_n_r_140_-30 sig_type=std_logic lab=n_r}
C {devices/lab_pin.sym} 100 -60 0 0 {name=p_n_l_100_-60 sig_type=std_logic lab=n_l}
C {devices/lab_pin.sym} 140 -90 0 0 {name=p_vdda_140_-90 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} 140 -60 0 0 {name=p_vdda_140_-60 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 260 -60 0 0 {name=M_op L=0.5 W=4.0 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 280 -30 0 0 {name=p_n_buf_280_-30 sig_type=std_logic lab=n_buf}
C {devices/lab_pin.sym} 240 -60 0 0 {name=p_n_r_240_-60 sig_type=std_logic lab=n_r}
C {devices/lab_pin.sym} 280 -90 0 0 {name=p_vdda_280_-90 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} 280 -60 0 0 {name=p_vdda_280_-60 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 260 60 0 0 {name=M_on L=0.5 W=2.0 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 280 30 0 0 {name=p_n_buf_280_30 sig_type=std_logic lab=n_buf}
C {devices/lab_pin.sym} 240 60 0 0 {name=p_n_r_240_60 sig_type=std_logic lab=n_r}
C {devices/lab_pin.sym} 280 90 0 0 {name=p_vssa_280_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 280 60 0 0 {name=p_vssa_280_60 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 380 -60 0 0 {name=M_op2 L=0.5 W=4.0 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 400 -30 0 0 {name=p_out_3v3_400_-30 sig_type=std_logic lab=out_3v3}
C {devices/lab_pin.sym} 360 -60 0 0 {name=p_n_buf_360_-60 sig_type=std_logic lab=n_buf}
C {devices/lab_pin.sym} 400 -90 0 0 {name=p_vdda_400_-90 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} 400 -60 0 0 {name=p_vdda_400_-60 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 380 60 0 0 {name=M_on2 L=0.5 W=2.0 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 400 30 0 0 {name=p_out_3v3_400_30 sig_type=std_logic lab=out_3v3}
C {devices/lab_pin.sym} 360 60 0 0 {name=p_n_buf_360_60 sig_type=std_logic lab=n_buf}
C {devices/lab_pin.sym} 400 90 0 0 {name=p_vssa_400_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 400 60 0 0 {name=p_vssa_400_60 sig_type=std_logic lab=vssa}
