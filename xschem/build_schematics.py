#!/usr/bin/env python3
"""Generate clean, netlistable Xschem schematics and symbols for SKY130A 3.3V ADC+DAC."""
import os

OUT_DIR = "/home/dishan0701/ADC_DAC/xschem"

HEADER = """v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
"""


def lab_pin(x, y, net, rot=0, flip=0):
    return f'C {{devices/lab_pin.sym}} {x} {y} {rot} {flip} {{name=p_{net}_{x}_{y} sig_type=std_logic lab={net}}}\n'


def port_pin(kind, x, y, net):
    sym = {"in": "devices/ipin.sym", "out": "devices/opin.sym", "inout": "devices/iopin.sym"}[kind]
    return f'C {{{sym}}} {x} {y} 0 0 {{name=p_{net} lab={net}}}\n'


def nfet(x, y, name, d, g, s, b, w="4.0", l="0.5", nf="1", m="1"):
    s_out = f'C {{sky130_fd_pr/nfet_g5v0d10v5.sym}} {x} {y} 0 0 {{name={name} L={l} W={w} nf={nf} mult={m} ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}}\n'
    s_out += lab_pin(x + 20, y - 30, d)
    s_out += lab_pin(x - 20, y, g)
    s_out += lab_pin(x + 20, y + 30, s)
    s_out += lab_pin(x + 20, y, b)
    return s_out


def pfet(x, y, name, d, g, s, b, w="4.0", l="0.5", nf="1", m="1"):
    s_out = f'C {{sky130_fd_pr/pfet_g5v0d10v5.sym}} {x} {y} 0 0 {{name={name} L={l} W={w} nf={nf} mult={m} ad="int((nf+1)/2) * W/nf * 0.29" pd="2*int((nf+1)/2) * (W/nf + 0.29)" as="int((nf+2)/2) * W/nf * 0.29" ps="2*int((nf+2)/2) * (W/nf + 0.29)" nrd="0.29 / W" nrs="0.29 / W" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}}\n'
    s_out += lab_pin(x + 20, y + 30, d)
    s_out += lab_pin(x - 20, y, g)
    s_out += lab_pin(x + 20, y - 30, s)
    s_out += lab_pin(x + 20, y, b)
    return s_out


def cap_mim(x, y, name, c0, c1, w="10.0", l="10.0", mf="1"):
    s_out = f'C {{sky130_fd_pr/cap_mim_m3_1.sym}} {x} {y} 0 0 {{name={name} model=cap_mim_m3_1 W={w} L={l} MF={mf} spiceprefix=X}}\n'
    s_out += lab_pin(x, y - 30, c0)
    s_out += lab_pin(x, y + 30, c1)
    return s_out


def res_poly(x, y, name, p, m, b, w="1.0", l="10.0"):
    s_out = f'C {{sky130_fd_pr/res_xhigh_po.sym}} {x} {y} 0 0 {{name={name} model=res_xhigh_po W={w} L={l} mult=1 spiceprefix=X}}\n'
    s_out += lab_pin(x, y - 30, p)
    s_out += lab_pin(x, y + 30, m)
    s_out += lab_pin(x - 20, y, b)
    return s_out


def make_sym(name, in_pins, out_pins, inout_pins):
    n_left = len(in_pins)
    n_right = len(out_pins) + len(inout_pins)
    h = max(n_left, n_right, 2) * 20 + 20
    txt = f'v {{xschem version=3.4.4 file_version=1.2}}\nG {{}}\nK {{type=subcircuit\nformat="@name @pinlist @symname"\ntemplate="name=x1"}}\nV {{}}\nS {{}}\nE {{}}\n'
    txt += f'L 4 -60 {-h//2} 60 {-h//2} {{}}\nL 4 60 {-h//2} 60 {h//2} {{}}\nL 4 60 {h//2} -60 {h//2} {{}}\nL 4 -60 {h//2} -60 {-h//2} {{}}\n'
    txt += f'T {{@symname}} -45 {-h//2 - 18} 0 0 0.25 0.25 {{}}\n'
    txt += f'T {{@name}} -45 {h//2 + 6} 0 0 0.2 0.2 {{}}\n'
    for i, p in enumerate(in_pins):
        py = -h // 2 + 20 + i * 20
        txt += f'L 4 -80 {py} -60 {py} {{}}\n'
        txt += f'B 5 -82.5 {py-2.5} -77.5 {py+2.5} {{name={p} dir=in}}\n'
        txt += f'T {{{p}}} -55 {py-5} 0 0 0.18 0.18 {{}}\n'
    for i, p in enumerate(out_pins + inout_pins):
        py = -h // 2 + 20 + i * 20
        d = "out" if p in out_pins else "inout"
        txt += f'L 4 60 {py} 80 {py} {{}}\n'
        txt += f'B 5 77.5 {py-2.5} 82.5 {py+2.5} {{name={p} dir={d}}}\n'
        txt += f'T {{{p}}} 55 {py-5} 0 1 0.18 0.18 {{}}\n'
    with open(os.path.join(OUT_DIR, f"{name}.sym"), "w") as f:
        f.write(txt)


def write_sch(name, body, in_pins, out_pins, inout_pins):
    txt = HEADER
    y = -100
    for p in in_pins:
        txt += port_pin("in", -300, y, p)
        y += 30
    for p in out_pins:
        txt += port_pin("out", -300, y, p)
        y += 30
    for p in inout_pins:
        txt += port_pin("inout", -300, y, p)
        y += 30
    txt += body
    with open(os.path.join(OUT_DIR, f"{name}.sch"), "w") as f:
        f.write(txt)
    make_sym(name, in_pins, out_pins, inout_pins)


# 1. ota_3v3
b = ""
b += nfet(0, 120, "M_tail", "n_tail", "vbias", "vssa", "vssa", w="16.0", l="0.5", nf="4")
b += nfet(-80, 0, "M_in1", "n_d1", "inn", "n_tail", "vssa", w="16.0", l="0.5", nf="4")
b += nfet(80, 0, "M_in2", "out", "inp", "n_tail", "vssa", w="16.0", l="0.5", nf="4")
b += pfet(-80, -120, "M_ld1", "n_d1", "n_d1", "vdda", "vdda", w="16.0", l="0.5", nf="4")
b += pfet(80, -120, "M_ld2", "out", "n_d1", "vdda", "vdda", w="16.0", l="0.5", nf="4")
write_sch("ota_3v3", b, ["inp", "inn", "vbias"], ["out"], ["vdda", "vssa"])

# 2. ls_lv2hv_1v8_3v3
b = ""
b += pfet(-140, -60, "M_invp", "in_b", "in_1v8", "vccd", "vccd", w="2.0", l="0.5", nf="1")
b += nfet(-140, 60, "M_invn", "in_b", "in_1v8", "vssa", "vssa", w="1.0", l="0.5", nf="1")
b += nfet(0, 60, "M_n1", "n_l", "in_1v8", "vssa", "vssa", w="6.0", l="0.5", nf="2")
b += nfet(120, 60, "M_n2", "n_r", "in_b", "vssa", "vssa", w="6.0", l="0.5", nf="2")
b += pfet(0, -60, "M_p1", "n_l", "n_r", "vdda", "vdda", w="1.5", l="0.5", nf="1")
b += pfet(120, -60, "M_p2", "n_r", "n_l", "vdda", "vdda", w="1.5", l="0.5", nf="1")
b += pfet(260, -60, "M_op", "n_buf", "n_r", "vdda", "vdda", w="4.0", l="0.5", nf="1")
b += nfet(260, 60, "M_on", "n_buf", "n_r", "vssa", "vssa", w="2.0", l="0.5", nf="1")
b += pfet(380, -60, "M_op2", "out_3v3", "n_buf", "vdda", "vdda", w="4.0", l="0.5", nf="1")
b += nfet(380, 60, "M_on2", "out_3v3", "n_buf", "vssa", "vssa", w="2.0", l="0.5", nf="1")
write_sch("ls_lv2hv_1v8_3v3", b, ["in_1v8"], ["out_3v3"], ["vccd", "vdda", "vssa"])

# 3. ls_hv2lv_3v3_1v8
b = ""
b += pfet(0, -60, "M_p1", "n1", "in_3v3", "vccd", "vccd", w="3.0", l="0.5", nf="1")
b += nfet(0, 60, "M_n1", "n1", "in_3v3", "vssa", "vssa", w="1.5", l="0.5", nf="1")
b += pfet(140, -60, "M_p2", "out_1v8", "n1", "vccd", "vccd", w="3.0", l="0.5", nf="1")
b += nfet(140, 60, "M_n2", "out_1v8", "n1", "vssa", "vssa", w="1.5", l="0.5", nf="1")
write_sch("ls_hv2lv_3v3_1v8", b, ["in_3v3"], ["out_1v8"], ["vccd", "vssa"])

# 4. dac_1b_3v3 (references ls_lv2hv_1v8_3v3 + 3.3V driver + 2nd-order RC LPF)
b = 'C {ls_lv2hv_1v8_3v3.sym} -120 0 0 0 {name=X_ls}\n'
b += lab_pin(-200, -30, "dac_bs_1v8")
b += lab_pin(-40, -30, "bs_3v3")
b += lab_pin(-40, -10, "vccd")
b += lab_pin(-40, 10, "vdda")
b += lab_pin(-40, 30, "vssa")
b += pfet(60, -60, "M_dp", "n_drv", "bs_3v3", "vdda", "vdda", w="10.0", l="0.5", nf="2")
b += nfet(60, 60, "M_dn", "n_drv", "bs_3v3", "vssa", "vssa", w="4.0", l="0.5", nf="2")
b += pfet(180, -60, "M_dp2", "n_drv2", "n_drv", "vdda", "vdda", w="10.0", l="0.5", nf="2")
b += nfet(180, 60, "M_dn2", "n_drv2", "n_drv", "vssa", "vssa", w="4.0", l="0.5", nf="2")
b += res_poly(300, -40, "R_lpf1", "n_drv2", "n_rc1", "vssa", w="1.0", l="25.0")
b += cap_mim(300, 80, "C_lpf1", "n_rc1", "vssa", w="20.0", l="20.0")
b += res_poly(440, -40, "R_lpf2", "n_rc1", "dac_vout_3v3", "vssa", w="1.0", l="25.0")
b += cap_mim(440, 80, "C_lpf2", "dac_vout_3v3", "vssa", w="20.0", l="20.0")
write_sch("dac_1b_3v3", b, ["dac_bs_1v8"], ["dac_vout_3v3"], ["vccd", "vdda", "vssa"])

# 5. adc_dsm2_3v3 symbol (backed by ngspice netlist & magic layout)
make_sym("adc_dsm2_3v3", ["vin", "vcm", "vrefp", "vrefn", "clk_1v8"], ["adc_bs_1v8"], ["vccd", "vdda", "vssa"])

# 6. Top-level mixed-signal schematic (adc_dac_top.sch)
make_sym("adc_dac_dig_core", ["clk", "rst_n", "adc_en", "dac_en", "adc_bs", "dac_data[15:0]"], ["dac_bs", "adc_data[15:0]", "adc_valid"], ["vccd", "vssd"])
top_b = ""
top_b += 'C {adc_dsm2_3v3.sym} -220 0 0 0 {name=X_adc_analog}\n'
top_b += 'C {adc_dac_dig_core.sym} 40 0 0 0 {name=X_dig_core}\n'
top_b += 'C {dac_1b_3v3.sym} 300 0 0 0 {name=X_dac_analog}\n'
top_b += 'T {16-bit 160 MHz Sigma-Delta ADC+DAC Combo (3.3V Analog/IO + 1.8V SKY130HD Core)} -300 -180 0 0 0.35 0.35 {}\n'
write_sch("adc_dac_top", top_b, ["vin", "vcm", "vrefp", "vrefn", "clk_160m", "rst_n", "adc_en", "dac_en", "dac_data[15:0]"], ["adc_data[15:0]", "adc_valid", "dac_vout_3v3"], ["vccd", "vssd", "vdda", "vssa"])

print("Generated Xschem schematics and symbols in", OUT_DIR)
