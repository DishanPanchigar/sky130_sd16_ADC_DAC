v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {devices/ipin.sym} -300 -100 0 0 {name=p_inp lab=inp}
C {devices/ipin.sym} -300 -70 0 0 {name=p_inn lab=inn}
C {devices/ipin.sym} -300 -40 0 0 {name=p_vbias lab=vbias}
C {devices/opin.sym} -300 -10 0 0 {name=p_out lab=out}
C {devices/iopin.sym} -300 20 0 0 {name=p_vdda lab=vdda}
C {devices/iopin.sym} -300 50 0 0 {name=p_vssa lab=vssa}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 120 0 0 {name=M_tail L=0.5 W=16.0 nf=4 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 20 90 0 0 {name=p_n_tail_20_90 sig_type=std_logic lab=n_tail}
C {devices/lab_pin.sym} -20 120 0 0 {name=p_vbias_-20_120 sig_type=std_logic lab=vbias}
C {devices/lab_pin.sym} 20 150 0 0 {name=p_vssa_20_150 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 20 120 0 0 {name=p_vssa_20_120 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} -80 0 0 0 {name=M_in1 L=0.5 W=16.0 nf=4 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} -60 -30 0 0 {name=p_n_d1_-60_-30 sig_type=std_logic lab=n_d1}
C {devices/lab_pin.sym} -100 0 0 0 {name=p_inn_-100_0 sig_type=std_logic lab=inn}
C {devices/lab_pin.sym} -60 30 0 0 {name=p_n_tail_-60_30 sig_type=std_logic lab=n_tail}
C {devices/lab_pin.sym} -60 0 0 0 {name=p_vssa_-60_0 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 80 0 0 0 {name=M_in2 L=0.5 W=16.0 nf=4 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 100 -30 0 0 {name=p_out_100_-30 sig_type=std_logic lab=out}
C {devices/lab_pin.sym} 60 0 0 0 {name=p_inp_60_0 sig_type=std_logic lab=inp}
C {devices/lab_pin.sym} 100 30 0 0 {name=p_n_tail_100_30 sig_type=std_logic lab=n_tail}
C {devices/lab_pin.sym} 100 0 0 0 {name=p_vssa_100_0 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} -80 -120 0 0 {name=M_ld1 L=0.5 W=16.0 nf=4 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} -60 -90 0 0 {name=p_n_d1_-60_-90 sig_type=std_logic lab=n_d1}
C {devices/lab_pin.sym} -100 -120 0 0 {name=p_n_d1_-100_-120 sig_type=std_logic lab=n_d1}
C {devices/lab_pin.sym} -60 -150 0 0 {name=p_vdda_-60_-150 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} -60 -120 0 0 {name=p_vdda_-60_-120 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 80 -120 0 0 {name=M_ld2 L=0.5 W=16.0 nf=4 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 100 -90 0 0 {name=p_out_100_-90 sig_type=std_logic lab=out}
C {devices/lab_pin.sym} 60 -120 0 0 {name=p_n_d1_60_-120 sig_type=std_logic lab=n_d1}
C {devices/lab_pin.sym} 100 -150 0 0 {name=p_vdda_100_-150 sig_type=std_logic lab=vdda}
C {devices/lab_pin.sym} 100 -120 0 0 {name=p_vdda_100_-120 sig_type=std_logic lab=vdda}
