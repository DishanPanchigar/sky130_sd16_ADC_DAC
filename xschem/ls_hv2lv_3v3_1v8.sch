v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {devices/ipin.sym} -300 -100 0 0 {name=p_in_3v3 lab=in_3v3}
C {devices/opin.sym} -300 -70 0 0 {name=p_out_1v8 lab=out_1v8}
C {devices/iopin.sym} -300 -40 0 0 {name=p_vccd lab=vccd}
C {devices/iopin.sym} -300 -10 0 0 {name=p_vssa lab=vssa}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 -60 0 0 {name=M_p1 L=0.5 W=3.0 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 20 -30 0 0 {name=p_n1_20_-30 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} -20 -60 0 0 {name=p_in_3v3_-20_-60 sig_type=std_logic lab=in_3v3}
C {devices/lab_pin.sym} 20 -90 0 0 {name=p_vccd_20_-90 sig_type=std_logic lab=vccd}
C {devices/lab_pin.sym} 20 -60 0 0 {name=p_vccd_20_-60 sig_type=std_logic lab=vccd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 60 0 0 {name=M_n1 L=0.5 W=1.5 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 20 30 0 0 {name=p_n1_20_30 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} -20 60 0 0 {name=p_in_3v3_-20_60 sig_type=std_logic lab=in_3v3}
C {devices/lab_pin.sym} 20 90 0 0 {name=p_vssa_20_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 20 60 0 0 {name=p_vssa_20_60 sig_type=std_logic lab=vssa}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 140 -60 0 0 {name=M_p2 L=0.5 W=3.0 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 160 -30 0 0 {name=p_out_1v8_160_-30 sig_type=std_logic lab=out_1v8}
C {devices/lab_pin.sym} 120 -60 0 0 {name=p_n1_120_-60 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 160 -90 0 0 {name=p_vccd_160_-90 sig_type=std_logic lab=vccd}
C {devices/lab_pin.sym} 160 -60 0 0 {name=p_vccd_160_-60 sig_type=std_logic lab=vccd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 140 60 0 0 {name=M_n2 L=0.5 W=1.5 nf=1 mult=1 ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
C {devices/lab_pin.sym} 160 30 0 0 {name=p_out_1v8_160_30 sig_type=std_logic lab=out_1v8}
C {devices/lab_pin.sym} 120 60 0 0 {name=p_n1_120_60 sig_type=std_logic lab=n1}
C {devices/lab_pin.sym} 160 90 0 0 {name=p_vssa_160_90 sig_type=std_logic lab=vssa}
C {devices/lab_pin.sym} 160 60 0 0 {name=p_vssa_160_60 sig_type=std_logic lab=vssa}
