# Magic script: Hierarchical DRC-clean, LVS-clean 3.3V ADC DSM2 macro for SKY130A
# Leaf cells: inv_3v3, nand2_3v3, tgate_3v3, ls_hv2lv_3v3_1v8, ls_lv2hv_1v8_3v3
# Mid cells:  nonov_clk_3v3, comp_3v3 (reuses ota_3v3.mag)
# Top cell:   adc_dsm2_3v3

drc on
drc euclidean on
addpath /home/dishan0701/ADC_DAC/magic
cd /home/dishan0701/ADC_DAC/magic

# ---------------------------------------------------------------------------
# Routing helpers (1 lambda = 10 nm in sky130A)
# ---------------------------------------------------------------------------
proc drop_viali {x y} {
    box [expr {int($x)-8}] [expr {int($y)-8}] [expr {int($x)+9}] [expr {int($y)+9}]
    paint mcon
    box [expr {int($x)-15}] [expr {int($y)-15}] [expr {int($x)+16}] [expr {int($y)+16}]
    paint li1
    paint met1
}
proc drop_via1 {x y} {
    box [expr {int($x)-7}] [expr {int($y)-7}] [expr {int($x)+8}] [expr {int($y)+8}]
    paint m2c
    box [expr {int($x)-17}] [expr {int($y)-17}] [expr {int($x)+18}] [expr {int($y)+18}]
    paint met1
    paint met2
}
proc drop_via2 {x y} {
    box [expr {int($x)-10}] [expr {int($y)-10}] [expr {int($x)+10}] [expr {int($y)+10}]
    paint via2
    box [expr {int($x)-20}] [expr {int($y)-20}] [expr {int($x)+20}] [expr {int($y)+20}]
    paint met2
    paint met3
}
proc drop_via3 {x y} {
    box [expr {int($x)-20}] [expr {int($x)+20}] ;# unused
}
proc drop_via3_xy {x y} {
    box [expr {int($x)-10}] [expr {int($y)-10}] [expr {int($x)+10}] [expr {int($y)+10}]
    paint via3
    box [expr {int($x)-25}] [expr {int($y)-25}] [expr {int($x)+25}] [expr {int($y)+25}]
    paint met3
    box [expr {int($x)-20}] [expr {int($y)-20}] [expr {int($x)+20}] [expr {int($y)+20}]
    paint met4
}
proc drop_via3_m3 {x y} {
    box [expr {int($x)-10}] [expr {int($y)-10}] [expr {int($x)+10}] [expr {int($y)+10}]
    paint via3
    box [expr {int($x)-25}] [expr {int($y)-25}] [expr {int($x)+25}] [expr {int($y)+25}]
    paint met3
    box [expr {int($x)-20}] [expr {int($y)-20}] [expr {int($x)+20}] [expr {int($y)+20}]
    paint met4
}

proc route_h_m1 {x1 x2 y {w 30}} {
    set hw [expr {$w/2}]
    set xa [expr {min(int($x1),int($x2))-$hw}]
    set xb [expr {max(int($x1),int($x2))+$hw}]
    box $xa [expr {int($y)-$hw}] $xb [expr {int($y)+$hw}]
    paint met1
}
proc route_v_m2 {x y1 y2 {w 30}} {
    set hw [expr {$w/2}]
    set ya [expr {min(int($y1),int($y2))-$hw}]
    set yb [expr {max(int($y1),int($y2))+$hw}]
    box [expr {int($x)-$hw}] $ya [expr {int($x)+$hw}] $yb
    paint met2
}
proc route_h_m2 {x1 x2 y {w 30}} {
    set hw [expr {$w/2}]
    set xa [expr {min(int($x1),int($x2))-$hw}]
    set xb [expr {max(int($x1),int($x2))+$hw}]
    box $xa [expr {int($y)-$hw}] $xb [expr {int($y)+$hw}]
    paint met2
}
proc route_h_m3 {x1 x2 y {w 34}} {
    set hw [expr {$w/2}]
    set xa [expr {min(int($x1),int($x2))-$hw}]
    set xb [expr {max(int($x1),int($x2))+$hw}]
    box $xa [expr {int($y)-$hw}] $xb [expr {int($y)+$hw}]
    paint met3
}
proc route_v_m3 {x y1 y2 {w 34}} {
    set hw [expr {$w/2}]
    set ya [expr {min(int($y1),int($y2))-$hw}]
    set yb [expr {max(int($y1),int($y2))+$hw}]
    box [expr {int($x)-$hw}] $ya [expr {int($x)+$hw}] $yb
    paint met3
}
proc route_h_m4 {x1 x2 y {w 34}} {
    set hw [expr {$w/2}]
    set xa [expr {min(int($x1),int($x2))-$hw}]
    set xb [expr {max(int($x1),int($x2))+$hw}]
    box $xa [expr {int($y)-$hw}] $xb [expr {int($y)+$hw}]
    paint met4
}
proc route_v_m4 {x y1 y2 {w 34}} {
    set hw [expr {$w/2}]
    set ya [expr {min(int($y1),int($y2))-$hw}]
    set yb [expr {max(int($y1),int($y2))+$hw}]
    box [expr {int($x)-$hw}] $ya [expr {int($x)+$hw}] $yb
    paint met4
}

proc make_port {name x y layer idx {sz 30}} {
    set hs [expr {$sz/2}]
    box [expr {int($x)-$hs}] [expr {int($y)-$hs}] [expr {int($x)+$hs}] [expr {int($y)+$hs}]
    paint $layer
    label $name FreeSans 0.2 0 0 0 c $layer
    port make $idx
}

# ============================================================================
# 1. INV_3V3 (width=360, height=1500, vssa@y=60, vdda@y=1440)
#    XM_p: W=3.0 L=0.5 nf=1, XM_n: W=1.5 L=0.5 nf=1
# ============================================================================
proc build_inv_3v3 {} {
    file delete -force /home/dishan0701/ADC_DAC/magic/inv_3v3.mag /home/dishan0701/ADC_DAC/magic/inv_3v3.ext
    catch {cellname delete inv_3v3 -force}
    load inv_3v3 -force
    box 0 0 0 0

    set nx 80; set ny 200
    set px 80; set py 750
    box $nx $ny $nx $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_n w 1.5 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $px $py $px $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_p w 3.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1

    # Power rails
    route_h_m3 0 360 60 80;   label vssa FreeSans 0.2 0 0 0 c met3; port make 3
    route_h_m3 0 360 1440 80; label vdda FreeSans 0.2 0 0 0 c met3; port make 4

    # NFET: S=(nx+147, ny+96.5), D=(nx+68, ny+96.5), G=(nx+107.5, ny+199), B=(nx+107.5, ny)
    # PFET: S=(px+146, py+176), D=(px+67, py+176), G=(px+106.5, py+358), B=(px+106.5, py)
    # Connect S_n to vssa (y=60); jog B_n down on li1 to y=125 (clears XM_n.D/S met1 & m1.1/m1.2!)
    # Use ny+151 (exact vertical center of XM_n S/D met1, 735 nm clear of G straps!)
    drop_via1 [expr {$nx+147}] [expr {$ny+151}]
    route_v_m2 [expr {$nx+147}] [expr {$ny+151}] 60
    drop_via2 [expr {$nx+147}] 60
    box [expr {$nx+99}] 115 [expr {$nx+116}] $ny; paint li1
    box [expr {$nx+25}] 115 [expr {$nx+116}] 132; paint li1
    drop_viali [expr {$nx+33}] 123
    drop_via1  [expr {$nx+33}] 123
    route_v_m2 [expr {$nx+33}] 123 60
    drop_via2  [expr {$nx+33}] 60

    # Connect S_p to vdda (y=1440) jogging right +20 to clear G_p met2 (fixes m2.2!); B_p left-jog to x=30
    drop_via1 [expr {$px+146}] [expr {$py+231}]
    route_h_m2 [expr {$px+146}] [expr {$px+170}] [expr {$py+231}]
    route_v_m2 [expr {$px+170}] [expr {$py+231}] 1440
    drop_via2 [expr {$px+170}] 1440
    drop_viali [expr {$px+106}] $py
    route_h_m1 30 [expr {$px+106}] $py
    drop_via1 30 $py
    route_v_m2 30 $py 1440
    drop_via2 30 1440

    # Gate input 'a' -> connect G_n & G_p via met3 at x=40 (avoids met2 passing between D_p & S_p!)
    drop_via1  [expr {$nx+107}] [expr {$ny+274}]
    route_v_m2 [expr {$nx+107}] [expr {$ny+274}] 650
    drop_via2  [expr {$nx+107}] 650
    drop_via1  [expr {$px+106}] [expr {$py+433}]
    drop_via2  [expr {$px+106}] [expr {$py+433}]
    route_h_m3 40 [expr {$px+106}] [expr {$py+433}]
    route_v_m3 40 650 [expr {$py+433}]
    route_h_m3 40 [expr {$nx+107}] 650
    make_port a 40 650 met3 1 50

    # Drain output 'y' -> connect D_n (nx+68, ny+151) & D_p (px+67, py+231) on met2 at x=85 (clears B_p@30!)
    drop_via1 [expr {$nx+68}] [expr {$ny+151}]
    route_h_m2 85 [expr {$nx+68}] [expr {$ny+151}]
    drop_via1 [expr {$px+67}] [expr {$py+231}]
    route_h_m2 85 [expr {$px+67}] [expr {$py+231}]
    route_v_m2 85 [expr {$ny+151}] [expr {$py+231}]
    drop_via2 85 560
    route_h_m3 85 320 560
    make_port y 320 560 met3 2 50

    drc check; drc catchup
    puts "=== inv_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/inv_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/inv_3v3.mag
}

# ============================================================================
# 2. NAND2_3V3 (width=620, height=1500, vssa@y=60, vdda@y=1440)
#    XM_p1, XM_p2: W=3.0 L=0.5 nf=1; XM_n1, XM_n2: W=2.5 L=0.5 nf=1
# ============================================================================
proc build_nand2_3v3 {} {
    file delete -force /home/dishan0701/ADC_DAC/magic/nand2_3v3.mag /home/dishan0701/ADC_DAC/magic/nand2_3v3.ext
    catch {cellname delete nand2_3v3 -force}
    load nand2_3v3 -force
    box 0 0 0 0

    set n1x 60;  set n2x 340; set ny 200
    set p1x 60;  set p2x 340; set py 750
    box $n1x $ny $n1x $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_n1 w 2.5 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $n2x $ny $n2x $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_n2 w 2.5 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $p1x $py $p1x $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_p1 w 3.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $p2x $py $p2x $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_p2 w 3.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1

    # Power rails
    route_h_m3 0 620 60 80;   label vssa FreeSans 0.2 0 0 0 c met3; port make 4
    route_h_m3 0 620 1440 80; label vdda FreeSans 0.2 0 0 0 c met3; port make 5

    # NFET W=2.5: S=(x+147, y+146), D=(x+68, y+146), G=(x+107.5, y+299), B=(x+107.5, y)
    # PFET W=3.0: S=(x+146, y+176), D=(x+67, y+176), G=(x+106.5, y+358), B=(x+106.5, y)
    # XM_n2.S -> vssa, XM_n1.B & XM_n2.B -> vssa (jog B down on li1 to y=123 & left to nx+33, clears S!)
    drop_via1 [expr {$n2x+147}] [expr {$ny+146}]
    route_v_m2 [expr {$n2x+147}] [expr {$ny+146}] 60
    drop_via2 [expr {$n2x+147}] 60
    foreach nx [list $n1x $n2x] {
        box [expr {$nx+99}] 115 [expr {$nx+116}] $ny; paint li1
        box [expr {$nx+25}] 115 [expr {$nx+116}] 132; paint li1
        drop_viali [expr {$nx+33}] 123
        drop_via1  [expr {$nx+33}] 123
        route_v_m2 [expr {$nx+33}] 123 60
        drop_via2  [expr {$nx+33}] 60
    }

    # XM_n1.S -> XM_n2.D (nmid) on met2 at y=346
    drop_via1 [expr {$n1x+147}] [expr {$ny+146}]
    drop_via1 [expr {$n2x+68}]  [expr {$ny+146}]
    route_h_m2 [expr {$n1x+147}] [expr {$n2x+68}] [expr {$ny+146}]

    # XM_p1.S, XM_p2.S -> vdda (jog right +26 to clear G); XM_p1.B, XM_p2.B -> vdda (via x=25, x=305)
    foreach {px bcol} [list $p1x 25 $p2x 305] {
        drop_via1 [expr {$px+146}] [expr {$py+176}]
        route_h_m2 [expr {$px+146}] [expr {$px+172}] [expr {$py+176}]
        route_v_m2 [expr {$px+172}] [expr {$py+176}] 1440
        drop_via2 [expr {$px+172}] 1440
        drop_viali [expr {$px+106}] $py
        route_h_m1 $bcol [expr {$px+106}] $py
        drop_via1 $bcol $py
        route_v_m2 $bcol $py 1440
        drop_via2 $bcol 1440
    }

    # Input 'a': XM_n1.G + XM_p1.G via met4 jumper (zero m2.2, zero crossing with 'b'!)
    drop_via1  [expr {$n1x+107}] [expr {$ny+374}]
    route_v_m2 [expr {$n1x+107}] [expr {$ny+374}] 650
    drop_via2  [expr {$n1x+107}] 650
    drop_via1  [expr {$p1x+106}] [expr {$py+433}]
    drop_via2  [expr {$p1x+106}] [expr {$py+433}]
    drop_via3_xy [expr {$n1x+107}] 650
    drop_via3_xy [expr {$p1x+106}] [expr {$py+433}]
    route_v_m4 [expr {$n1x+107}] 650 [expr {$py+433}]
    route_h_m3 40 [expr {$n1x+107}] 650
    make_port a 40 650 met3 1 50

    # Input 'b': XM_n2.G + XM_p2.G via met4 jumper (zero m2.2, zero crossing with 'a'!)
    drop_via1  [expr {$n2x+107}] [expr {$ny+374}]
    route_v_m2 [expr {$n2x+107}] [expr {$ny+374}] 750
    drop_via2  [expr {$n2x+107}] 750
    drop_via1  [expr {$p2x+106}] [expr {$py+433}]
    drop_via2  [expr {$p2x+106}] [expr {$py+433}]
    drop_via3_xy [expr {$n2x+107}] 750
    drop_via3_xy [expr {$p2x+106}] [expr {$py+433}]
    route_v_m4 [expr {$n2x+107}] 750 [expr {$py+433}]
    route_h_m3 40 [expr {$n2x+107}] 750
    make_port b 40 750 met3 2 50

    # Output 'y': XM_n1.D + XM_p1.D + XM_p2.D (jog p2.D to x=385 on met2 down to y=560)
    drop_via1 [expr {$n1x+68}] [expr {$ny+146}]
    drop_via1 [expr {$p1x+67}] [expr {$py+176}]
    drop_via1 [expr {$p2x+67}] [expr {$py+176}]
    route_h_m2 75 [expr {$n1x+68}] [expr {$ny+146}]
    route_h_m2 75 [expr {$p1x+67}] [expr {$py+176}]
    route_v_m2 75 [expr {$ny+146}] [expr {$py+176}]
    drop_via2 75 560
    route_h_m2 385 [expr {$p2x+67}] [expr {$py+176}]
    route_v_m2 385 560 [expr {$py+176}]
    drop_via2 385 560
    route_h_m3 75 580 560
    make_port y 580 560 met3 3 50

    drc check; drc catchup
    puts "=== nand2_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/nand2_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/nand2_3v3.mag
}

# ============================================================================
# 3. TGATE_3V3 (width=360, height=2200, vssa@y=60, vdda@y=2140)
#    XM_n: W=4.0 L=0.5 nf=1, XM_p: W=8.0 L=0.5 nf=1
# ============================================================================
proc build_tgate_3v3 {} {
    file delete -force /home/dishan0701/ADC_DAC/magic/tgate_3v3.mag /home/dishan0701/ADC_DAC/magic/tgate_3v3.ext
    catch {cellname delete tgate_3v3 -force}
    load tgate_3v3 -force
    box 0 0 0 0

    set nx 80; set ny 200
    set px 80; set py 950
    box $nx $ny $nx $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_n w 4.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $px $py $px $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_p w 8.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1

    # Power rails
    route_h_m3 0 360 60 80;   label vssa FreeSans 0.2 0 0 0 c met3; port make 5
    route_h_m3 0 360 2140 80; label vdda FreeSans 0.2 0 0 0 c met3; port make 6

    # NFET W=4.0: D=(nx+68, ny+221.5), S=(nx+147, ny+221.5), G=(nx+107.5, ny+449), B=(nx+107.5, ny)
    # PFET W=8.0: D=(px+67, py+426),   S=(px+146, py+426),   G=(px+106.5, py+858), B=(px+106.5, py)
    # Body ties (B_p at x=18 clears a@70 -> fixes m2.2!)
    drop_viali [expr {$nx+107}] $ny; drop_via1 [expr {$nx+107}] $ny
    route_v_m2 [expr {$nx+107}] $ny 60; drop_via2 [expr {$nx+107}] 60

    drop_viali [expr {$px+106}] $py; route_h_m1 18 [expr {$px+106}] $py
    drop_via1 18 $py; route_v_m2 18 $py 2140; drop_via2 18 2140

    # 'a' connects D_n & D_p at left (x=70, port y=830 clears phi@724 -> fixes m3.2!)
    drop_via1 [expr {$nx+68}] [expr {$ny+221}]
    route_h_m2 70 [expr {$nx+68}] [expr {$ny+221}]
    drop_via1 [expr {$px+67}] [expr {$py+426}]
    route_h_m2 70 [expr {$px+67}] [expr {$py+426}]
    route_v_m2 70 [expr {$ny+221}] [expr {$py+426}]
    drop_via2 70 830
    route_h_m3 40 70 830
    make_port a 40 830 met3 1 50

    # 'b' connects S_n & S_p at right (x=280)
    drop_via1 [expr {$nx+147}] [expr {$ny+221}]
    route_h_m2 [expr {$nx+147}] 280 [expr {$ny+221}]
    drop_via1 [expr {$px+146}] [expr {$py+426}]
    route_h_m2 [expr {$px+146}] 280 [expr {$py+426}]
    route_v_m2 280 [expr {$ny+221}] [expr {$py+426}]
    drop_via2 280 830
    route_h_m3 280 320 830
    make_port b 320 830 met3 2 50

    # 'phi' -> G_n (nx+107, ny+524)
    drop_via1  [expr {$nx+107}] [expr {$ny+524}]
    drop_via2  [expr {$nx+107}] [expr {$ny+524}]
    route_h_m3 40 [expr {$nx+107}] [expr {$ny+524}]
    make_port phi 40 [expr {$ny+524}] met3 3 50

    # 'phib' -> G_p (px+106, py+933)
    drop_via1  [expr {$px+106}] [expr {$py+933}]
    drop_via2  [expr {$px+106}] [expr {$py+933}]
    route_h_m3 40 [expr {$px+106}] [expr {$py+933}]
    make_port phib 40 [expr {$py+933}] met3 4 50

    drc check; drc catchup
    puts "=== tgate_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/tgate_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/tgate_3v3.mag
}

# ============================================================================
# 4. LS_HV2LV_3V3_1V8 (width=620, height=1500, vssa@y=60, vccd@y=1440)
#    2 cascaded inverters on 1.8V vccd using 3.3V thick-oxide FETs
# ============================================================================
proc build_ls_hv2lv_3v3_1v8 {} {
    file delete -force /home/dishan0701/ADC_DAC/magic/ls_hv2lv_3v3_1v8.mag /home/dishan0701/ADC_DAC/magic/ls_hv2lv_3v3_1v8.ext
    catch {cellname delete ls_hv2lv_3v3_1v8 -force}
    load ls_hv2lv_3v3_1v8 -force
    box 0 0 0 0

    set n1x 80; set n2x 360; set ny 200
    set p1x 80; set p2x 360; set py 750
    box $n1x $ny $n1x $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_n1 w 1.5 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $n2x $ny $n2x $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_n2 w 1.5 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $p1x $py $p1x $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_p1 w 3.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $p2x $py $p2x $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_p2 w 3.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1

    route_h_m3 0 620 60 80;   label vssa FreeSans 0.2 0 0 0 c met3; port make 4
    route_h_m3 0 620 1440 80; label vccd FreeSans 0.2 0 0 0 c met3; port make 3

    foreach nx [list $n1x $n2x] {
        drop_via1 [expr {$nx+147}] [expr {$ny+151}]
        route_v_m2 [expr {$nx+147}] [expr {$ny+151}] 60
        drop_via2 [expr {$nx+147}] 60
        box [expr {$nx+99}] 115 [expr {$nx+116}] $ny; paint li1
        box [expr {$nx+25}] 115 [expr {$nx+116}] 132; paint li1
        drop_viali [expr {$nx+33}] 123
        drop_via1  [expr {$nx+33}] 123
        route_v_m2 [expr {$nx+33}] 123 60
        drop_via2  [expr {$nx+33}] 60
    }
    foreach {px bcol} [list $p1x 30 $p2x 310] {
        drop_via1 [expr {$px+146}] [expr {$py+231}]
        route_h_m2 [expr {$px+146}] [expr {$px+170}] [expr {$py+231}]
        route_v_m2 [expr {$px+170}] [expr {$py+231}] 1440
        drop_via2 [expr {$px+170}] 1440
        drop_viali [expr {$px+106}] $py
        route_h_m1 $bcol [expr {$px+106}] $py
        drop_via1 $bcol $py; route_v_m2 $bcol $py 1440; drop_via2 $bcol 1440
    }

    # in_3v3 -> stage 1 gates via met3 (clears D_p/S_p met2!)
    drop_via1 [expr {$n1x+107}] [expr {$ny+274}]
    route_v_m2 [expr {$n1x+107}] [expr {$ny+274}] 650
    drop_via2 [expr {$n1x+107}] 650
    drop_via1 [expr {$p1x+106}] [expr {$py+433}]
    drop_via2 [expr {$p1x+106}] [expr {$py+433}]
    route_h_m3 40 [expr {$p1x+106}] [expr {$py+433}]
    route_v_m3 40 650 [expr {$py+433}]
    route_h_m3 40 [expr {$n1x+107}] 650
    make_port in_3v3 40 650 met3 1 50

    # n1: stage 1 drains -> stage 2 gates via met3 (x=85 clears B_p@30!)
    drop_via1 [expr {$n1x+68}] [expr {$ny+151}]; route_h_m2 85 [expr {$n1x+68}] [expr {$ny+151}]
    drop_via1 [expr {$p1x+67}] [expr {$py+231}]; route_h_m2 85 [expr {$p1x+67}] [expr {$py+231}]
    route_v_m2 85 [expr {$ny+151}] [expr {$py+231}]
    drop_via2 85 560
    drop_via1 [expr {$n2x+107}] [expr {$ny+274}]
    route_v_m2 [expr {$n2x+107}] [expr {$ny+274}] 560
    drop_via2 [expr {$n2x+107}] 560
    drop_via1 [expr {$p2x+106}] [expr {$py+433}]
    drop_via2 [expr {$p2x+106}] [expr {$py+433}]
    route_h_m3 285 [expr {$p2x+106}] [expr {$py+433}]
    route_v_m3 285 560 [expr {$py+433}]
    route_h_m3 85 [expr {$n2x+107}] 560

    # out_1v8: stage 2 drains (x=365 clears B_p2@310!)
    drop_via1 [expr {$n2x+68}] [expr {$ny+151}]; route_h_m2 365 [expr {$n2x+68}] [expr {$ny+151}]
    drop_via1 [expr {$p2x+67}] [expr {$py+231}]; route_h_m2 365 [expr {$p2x+67}] [expr {$py+231}]
    route_v_m2 365 [expr {$ny+151}] [expr {$py+231}]
    drop_via2 365 650
    route_h_m3 365 580 650
    make_port out_1v8 580 650 met3 2 50

    drc check; drc catchup
    puts "=== ls_hv2lv_3v3_1v8 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/ls_hv2lv_3v3_1v8_mag.spice
    save /home/dishan0701/ADC_DAC/magic/ls_hv2lv_3v3_1v8.mag
}

# ============================================================================
# 5. LS_LV2HV_1V8_3V3 (width=2160, height=1800, vssa@y=60, vdda@y=1680, vccd@y=1680 left)
#    1.8V -> 3.3V cross-coupled level shifter (10 FETs)
# ============================================================================
proc build_ls_lv2hv_1v8_3v3 {} {
    file delete -force /home/dishan0701/ADC_DAC/magic/ls_lv2hv_1v8_3v3.mag /home/dishan0701/ADC_DAC/magic/ls_lv2hv_1v8_3v3.ext
    catch {cellname delete ls_lv2hv_1v8_3v3 -force}
    load ls_lv2hv_1v8_3v3 -force
    box 0 0 0 0

    set ny 200; set py 1020
    set x_inv 40; set x_1 560; set x_2 980; set x_o1 1400; set x_o2 1820

    # Input inverter sized 7.0/3.5 nf=2 (~0.2 ps TT pulse-width skew across PVT, fits below vccd@1680)
    box $x_inv $ny $x_inv $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_invn w 1.75 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $x_1   $ny $x_1   $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_n1   w 3.0 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $x_2   $ny $x_2   $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_n2   w 3.0 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $x_o1  $ny $x_o1  $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_on   w 2.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x_o2  $ny $x_o2  $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_on2  w 2.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1

    box $x_inv $py $x_inv $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_invp w 3.5 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $x_1   $py $x_1   $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_p1   w 1.5 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x_2   $py $x_2   $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_p2   w 1.5 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x_o1  $py $x_o1  $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_op   w 4.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x_o2  $py $x_o2  $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_op2  w 4.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    # Merge vdda PFET nwells (XM_p1..XM_op2); XM_invp remains isolated on 1.8V vccd (gap >1.30 um)
    box 520 970 2120 1680; paint nwell

    # Power rails: vssa@y=60, vccd@y=1680 (left x=0..400), vdda@y=1680 (right x=520..2160)
    route_h_m3 0 2160 60 80;    label vssa FreeSans 0.2 0 0 0 c met3; port make 5
    route_h_m3 0 400 1680 80;   label vccd FreeSans 0.2 0 0 0 c met3; port make 3
    route_h_m3 520 2160 1680 80; label vdda FreeSans 0.2 0 0 0 c met3; port make 4

    # NMOS S & B -> vssa (jog B down on li1 to y=123 & left to nx+33, clears S!)
    # invn(w=1.75 nf=2: S1=(+147,+184), B=(+147,0)), on/on2(w=2.0: S=(+147,+196)), n1/n2(w=3.0 nf=2: S1=(+147,+246), B=(+147,0))
    foreach {nx sy bx} [list $x_inv [expr {$ny+184}] [expr {$x_inv+147}] $x_1 [expr {$ny+246}] [expr {$x_1+147}] $x_2 [expr {$ny+246}] [expr {$x_2+147}] $x_o1 [expr {$ny+196}] [expr {$x_o1+107}] $x_o2 [expr {$ny+196}] [expr {$x_o2+107}]] {
        drop_via1 [expr {$nx+147}] $sy; route_v_m2 [expr {$nx+147}] $sy 60; drop_via2 [expr {$nx+147}] 60
        box [expr {$bx-8}] 115 [expr {$bx+9}] $ny; paint li1
        box [expr {$nx+25}] 115 [expr {$bx+9}] 132; paint li1
        drop_viali [expr {$nx+33}] 123; drop_via1 [expr {$nx+33}] 123
        route_v_m2 [expr {$nx+33}] 123 60; drop_via2 [expr {$nx+33}] 60
    }

    # PMOS S & B -> vccd (invp) or vdda (p1, p2, op, op2)
    # Jog S right by +26 lambda to clear G met2; invp B=(+146,0)
    foreach {px sy bx bcol} [list $x_inv [expr {$py+276}] [expr {$x_inv+146}] 5 $x_1 [expr {$py+176}] [expr {$x_1+106}] 510 $x_2 [expr {$py+176}] [expr {$x_2+106}] 930 $x_o1 [expr {$py+301}] [expr {$x_o1+106}] 1350 $x_o2 [expr {$py+301}] [expr {$x_o2+106}] 1770] {
        drop_via1 [expr {$px+146}] $sy
        route_h_m2 [expr {$px+146}] [expr {$px+172}] $sy
        route_v_m2 [expr {$px+172}] $sy 1680; drop_via2 [expr {$px+172}] 1680
        drop_viali $bx $py; route_h_m1 $bcol $bx $py
        drop_via1 $bcol $py; route_v_m2 $bcol $py 1680; drop_via2 $bcol 1680
    }

    # Strap nf=2 drains (D0=+68, D2=+226) on invn, n1, n2, and invp
    foreach {nx sy ys} [list $x_inv [expr {$ny+184}] [expr {$ny+244}] $x_1 [expr {$ny+246}] [expr {$ny+310}] $x_2 [expr {$ny+246}] [expr {$ny+310}]] {
        drop_via1 [expr {$nx+68}]  $sy
        drop_via1 [expr {$nx+226}] $sy
        route_v_m2 [expr {$nx+68}]  $sy $ys
        route_v_m2 [expr {$nx+226}] $sy $ys
        route_h_m2 [expr {$nx+68}] [expr {$nx+226}] $ys
    }
    # invp nf=2 drain strap (D0=+67, D2=+225) below S/G at y=py+206 (clears invp.S@276 & invp.G@483!)
    drop_via1 [expr {$x_inv+67}]  [expr {$py+276}]
    drop_via1 [expr {$x_inv+225}] [expr {$py+276}]
    route_v_m2 [expr {$x_inv+67}]  [expr {$py+276}] [expr {$py+206}]
    route_v_m2 [expr {$x_inv+225}] [expr {$py+276}] [expr {$py+206}]
    route_h_m2 [expr {$x_inv+67}] [expr {$x_inv+225}] [expr {$py+206}]

    # in_1v8 -> XM_invn.G, XM_invp.G, XM_n1.G (bus at y=960; connect invp.G via met4 so zero m2.2!)
    drop_via1 [expr {$x_inv+107}] [expr {$ny+299}]
    route_v_m2 [expr {$x_inv+107}] [expr {$ny+299}] 960
    drop_via2 [expr {$x_inv+107}] 960
    drop_via1 [expr {$x_inv+106}] [expr {$py+483}]; drop_via2 [expr {$x_inv+106}] [expr {$py+483}]
    drop_via3_xy [expr {$x_inv+106}] [expr {$py+483}]; drop_via3_xy [expr {$x_inv+107}] 960
    route_v_m4 [expr {$x_inv+107}] 960 [expr {$py+483}]
    drop_via1 [expr {$x_1+107}] [expr {$ny+424}]
    route_v_m2 [expr {$x_1+107}] [expr {$ny+424}] 960
    drop_via2 [expr {$x_1+107}] 960
    route_h_m3 40 [expr {$x_1+107}] 960
    make_port in_1v8 40 960 met3 1 50

    # in_b: XM_invn.D + XM_invp.D -> XM_n2.G (bus at y=860, drain col at x_inv+15=55, clears bcol=5 by 20 lambda!)
    route_h_m2 [expr {$x_inv+15}] [expr {$x_inv+68}] [expr {$ny+244}]
    route_h_m2 [expr {$x_inv+15}] [expr {$x_inv+67}] [expr {$py+206}]
    route_v_m2 [expr {$x_inv+15}] [expr {$ny+244}] [expr {$py+206}]
    drop_via2 [expr {$x_inv+15}] 860
    drop_via1 [expr {$x_2+107}] [expr {$ny+424}]
    route_v_m2 [expr {$x_2+107}] [expr {$ny+424}] 860
    drop_via2 [expr {$x_2+107}] 860
    route_h_m3 [expr {$x_inv+15}] [expr {$x_2+107}] 860

    # n_l: XM_n1.D + XM_p1.D + XM_p2.G (bus at y=740, drain col at x_1+10=570)
    route_h_m2 [expr {$x_1+10}] [expr {$x_1+68}] [expr {$ny+310}]
    drop_via2 [expr {$x_1+10}] [expr {$ny+310}]; route_v_m3 [expr {$x_1+10}] [expr {$ny+310}] 740
    drop_via1 [expr {$x_1+67}] [expr {$py+176}]; route_h_m2 [expr {$x_1+10}] [expr {$x_1+67}] [expr {$py+176}]
    route_v_m2 [expr {$x_1+10}] [expr {$py+176}] 740; drop_via2 [expr {$x_1+10}] 740
    drop_via1 [expr {$x_2+106}] [expr {$py+283}]; drop_via2 [expr {$x_2+106}] [expr {$py+283}]
    route_h_m3 [expr {$x_2+106}] [expr {$x_2+290}] [expr {$py+283}]
    drop_via2 [expr {$x_2+290}] [expr {$py+283}]; route_v_m2 [expr {$x_2+290}] [expr {$py+283}] 740
    drop_via2 [expr {$x_2+290}] 740
    route_h_m3 [expr {$x_1+10}] [expr {$x_2+290}] 740

    # n_r: XM_n2.D + XM_p2.D + XM_p1.G + XM_op.G + XM_on.G (bus at y=620, drain col at x_2+10=990)
    route_h_m2 [expr {$x_2+10}] [expr {$x_2+68}] [expr {$ny+310}]
    drop_via2 [expr {$x_2+10}] [expr {$ny+310}]; route_v_m3 [expr {$x_2+10}] [expr {$ny+310}] 620
    drop_via1 [expr {$x_2+67}] [expr {$py+176}]; route_h_m2 [expr {$x_2+10}] [expr {$x_2+67}] [expr {$py+176}]
    route_v_m2 [expr {$x_2+10}] [expr {$py+176}] 620; drop_via2 [expr {$x_2+10}] 620
    # p1.G
    drop_via1 [expr {$x_1+106}] [expr {$py+283}]; drop_via2 [expr {$x_1+106}] [expr {$py+283}]
    route_h_m3 [expr {$x_1+106}] [expr {$x_1+290}] [expr {$py+283}]
    drop_via2 [expr {$x_1+290}] [expr {$py+283}]; route_v_m2 [expr {$x_1+290}] [expr {$py+283}] 620
    drop_via2 [expr {$x_1+290}] 620
    # op.G + on.G (connect op.G via met4 so zero m2.2 between D/S!)
    drop_via1 [expr {$x_o1+107}] [expr {$ny+324}]
    route_v_m2 [expr {$x_o1+107}] [expr {$ny+324}] 620
    drop_via2 [expr {$x_o1+107}] 620
    drop_via1 [expr {$x_o1+106}] [expr {$py+533}]; drop_via2 [expr {$x_o1+106}] [expr {$py+533}]
    drop_via3_xy [expr {$x_o1+106}] [expr {$py+533}]; drop_via3_xy [expr {$x_o1+107}] 620
    route_v_m4 [expr {$x_o1+107}] 620 [expr {$py+533}]
    route_h_m3 [expr {$x_1+290}] [expr {$x_o1+107}] 620

    # n_buf: XM_on.D + XM_op.D -> XM_on2.G + XM_op2.G (bus at y=500, drain col at x_o1+10=1410)
    drop_via1 [expr {$x_o1+68}] [expr {$ny+196}]; route_h_m2 [expr {$x_o1+10}] [expr {$x_o1+68}] [expr {$ny+196}]
    drop_via1 [expr {$x_o1+67}] [expr {$py+301}]; route_h_m2 [expr {$x_o1+10}] [expr {$x_o1+67}] [expr {$py+301}]
    route_v_m2 [expr {$x_o1+10}] [expr {$ny+196}] [expr {$py+301}]; drop_via2 [expr {$x_o1+10}] 500
    drop_via1 [expr {$x_o2+107}] [expr {$ny+324}]
    route_v_m2 [expr {$x_o2+107}] [expr {$ny+324}] 500
    drop_via2 [expr {$x_o2+107}] 500
    drop_via1 [expr {$x_o2+106}] [expr {$py+533}]; drop_via2 [expr {$x_o2+106}] [expr {$py+533}]
    drop_via3_xy [expr {$x_o2+106}] [expr {$py+533}]; drop_via3_xy [expr {$x_o2+107}] 500
    route_v_m4 [expr {$x_o2+107}] 500 [expr {$py+533}]
    route_h_m3 [expr {$x_o1+10}] [expr {$x_o2+107}] 500

    # out_3v3: XM_on2.D + XM_op2.D (drain col at x_o2+10=1830)
    drop_via1 [expr {$x_o2+68}] [expr {$ny+196}]; route_h_m2 [expr {$x_o2+10}] [expr {$x_o2+68}] [expr {$ny+196}]
    drop_via1 [expr {$x_o2+67}] [expr {$py+301}]; route_h_m2 [expr {$x_o2+10}] [expr {$x_o2+67}] [expr {$py+301}]
    route_v_m2 [expr {$x_o2+10}] [expr {$ny+196}] [expr {$py+301}]; drop_via2 [expr {$x_o2+10}] 740
    route_h_m3 [expr {$x_o2+10}] 2120 740
    make_port out_3v3 2120 740 met3 2 50

    drc check; drc catchup
    puts "=== ls_lv2hv_1v8_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/ls_lv2hv_1v8_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/ls_lv2hv_1v8_3v3.mag
}

build_inv_3v3; writeall force
build_nand2_3v3; writeall force
build_tgate_3v3; writeall force
build_ls_hv2lv_3v3_1v8; writeall force
build_ls_lv2hv_1v8_3v3; writeall force

# ============================================================================
# Helper: connect two points on met4 with via3 to met3
# ============================================================================
proc route_m4_pt2pt {x1 y1 x2 y2 {ymid ""}} {
    drop_via3_xy $x1 $y1
    drop_via3_xy $x2 $y2
    if {$ymid eq ""} {
        route_h_m4 $x1 $x2 $y1
        route_v_m4 $x2 $y1 $y2
    } else {
        route_v_m4 $x1 $y1 $ymid
        route_h_m4 $x1 $x2 $ymid
        route_v_m4 $x2 $ymid $y2
    }
}

# ============================================================================
# 6. NONOV_CLK_3V3 (width=2700, height=3100)
#    10 inv_3v3 + 2 nand2_3v3
# ============================================================================
proc build_nonov_clk_3v3 {} {
    file delete -force /home/dishan0701/ADC_DAC/magic/nonov_clk_3v3.mag /home/dishan0701/ADC_DAC/magic/nonov_clk_3v3.ext
    catch {cellname delete nonov_clk_3v3 -force}
    load nonov_clk_3v3 -force
    box 0 0 0 0

    # Row 0 (y=0): inv_clk(0), nd1(400), d1a(1060), d1b(1460), o1(1860), o1b(2260)
    # Row 1 (y=1600): nd2(400), d2a(1060), d2b(1460), o2(1860), o2b(2260)
    # Merge same-domain vdda nwells across StrongARM PMOS row (eliminates nwell.2a spacing)
    foreach {inst cell x y} {
        X_inv_clk inv_3v3   0    0
        X_nd1     nand2_3v3 400  0
        X_d1a     inv_3v3   1060 0
        X_d1b     inv_3v3   1460 0
        X_o1      inv_3v3   1860 0
        X_o1b     inv_3v3   2260 0
        X_nd2     nand2_3v3 400  1600
        X_d2a     inv_3v3   1060 1600
        X_d2b     inv_3v3   1460 1600
        X_o2      inv_3v3   1860 1600
        X_o2b     inv_3v3   2260 1600
    } {
        box $x $y $x $y
        getcell /home/dishan0701/ADC_DAC/magic/${cell}.mag child 0 0
    }

    # Power rails: vssa (y=60, y=1660) on left (-120), vdda (y=1440, y=3040) on right (2820)
    # Merge same-domain vdda nwells across both rows to eliminate nwell.2a spacing
    box 0 650 2620 1350; paint nwell
    box 400 2250 2620 2950; paint nwell
    route_h_m3 -120 2620 60 80;    route_h_m3 -120 2620 1660 80
    route_v_m3 -120 60 1660 60;    label vssa FreeSans 0.25 0 0 0 c met3; port make 6
    route_h_m3 60 2820 1440 80;    route_h_m3 60 2820 3040 80
    route_v_m3 2820 1440 3040 60;  label vdda FreeSans 0.25 0 0 0 c met3; port make 7

    # clk -> X_inv_clk.a (40,650) & X_nd1.a (440,650) via met4@y=420 (below y=560)
    drop_via3_xy 40 650; drop_via3_xy 440 650
    route_v_m4 40 650 420; route_h_m4 10 440 420; route_v_m4 440 420 650
    make_port clk 10 420 met4 1 50

    # clkb: X_inv_clk.y (320,560) -> met4 up to (320,1100) -> via x=240 to X_nd2.a (440,2250)
    drop_via3_xy 320 560; drop_via3_xy 440 2250
    route_v_m4 320 560 1100; route_h_m4 240 320 1100; route_v_m4 240 1100 2250; route_h_m4 240 440 2250

    # n1: X_nd1.y (980,560) -> X_d1a.a (1100,650) (straight met4 @ y=560 clears m4.2!)
    route_m4_pt2pt 980 560 1100 650
    # d1a: X_d1a.y (1380,560) -> X_d1b.a (1500,650)
    route_m4_pt2pt 1380 560 1500 650
    # fb1: X_d1b.y (1780,560) -> X_o1.a (1900,650)
    route_m4_pt2pt 1780 560 1900 650
    # phi1 (TRUE non-overlapping output): X_o1.y (2180,560) -> X_o1b.a (2300,650) & port phi1 (2660,560)
    # Jumps under phi1b@y=420 via met3 at x=2180 (y=560..340, no 500 via!)
    route_m4_pt2pt 2180 560 2300 650
    drop_via3_xy 2180 560; route_v_m3 2180 560 340; drop_via3_xy 2180 340
    route_h_m4 2180 2660 340; route_v_m4 2660 340 560
    make_port phi1 2660 560 met4 2 50
    # phi1b: X_o1b.y (2580,560) -> port phi1b (2180,420) AND cross-coupled feedback to X_nd2.b (440,2350)
    # Use y=1255 (clears X_nd1.a met4 top@1203 by 52 lambda!)
    drop_via3_xy 2580 560
    route_v_m4 2580 420 560; route_h_m4 2180 2580 420
    make_port phi1b 2180 420 met4 4 50
    route_v_m4 2580 560 1255; route_h_m4 2580 330 1255; route_v_m4 330 1255 2180
    drop_via3_xy 330 2180; route_v_m3 330 2180 2350; route_h_m3 330 440 2350

    # n2: X_nd2.y (980,2160) -> X_d2a.a (1100,2250) (straight met4 @ y=2160 clears m4.2!)
    route_m4_pt2pt 980 2160 1100 2250
    # d2a: X_d2a.y (1380,2160) -> X_d2b.a (1500,2250)
    route_m4_pt2pt 1380 2160 1500 2250
    # fb2: X_d2b.y (1780,2160) -> X_o2.a (1900,2250)
    route_m4_pt2pt 1780 2160 1900 2250
    # phi2 (TRUE non-overlapping output): X_o2.y (2180,2160) -> X_o2b.a (2300,2250) & port phi2 (2660,2160)
    # Jumps under phi2b@y=2020 via met3 at x=2180 (y=2160..1940, no 2100 via!)
    route_m4_pt2pt 2180 2160 2300 2250
    drop_via3_xy 2180 2160; route_v_m3 2180 2160 1940; drop_via3_xy 2180 1940
    route_h_m4 2180 2660 1940; route_v_m4 2660 1940 2160
    make_port phi2 2660 2160 met4 3 50
    # phi2b: X_o2b.y (2580,2160) -> port phi2b (2180,2020) AND cross-coupled feedback to X_nd1.b (440,750)
    # Jumps under phi2@y=1940 via met3 at x=2580 (y=2020..1860); drop at x=420 -> met3 to X_nd1.b (440,750)
    drop_via3_xy 2580 2160
    route_v_m4 2580 2020 2160; route_h_m4 2180 2580 2020
    make_port phi2b 2180 2020 met4 5 50
    drop_via3_xy 2580 2020; route_v_m3 2580 2020 1860; drop_via3_xy 2580 1860
    route_v_m4 2580 1860 1340; route_h_m4 2580 420 1340
    drop_via3_xy 420 1340; route_v_m3 420 1340 750; route_h_m3 420 440 750 50

    drc check; drc catchup
    puts "=== nonov_clk_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/nonov_clk_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/nonov_clk_3v3.mag
}

build_nonov_clk_3v3; writeall force

# ============================================================================
# 7. COMP_3V3 (width=2360, height=3500)
#    StrongARM dynamic comparator (11 FETs) + SR latch (2 nand2_3v3)
# ============================================================================
proc build_comp_3v3 {} {
    file delete -force /home/dishan0701/ADC_DAC/magic/comp_3v3.mag /home/dishan0701/ADC_DAC/magic/comp_3v3.ext
    catch {cellname delete comp_3v3 -force}
    load comp_3v3 -force
    box 0 0 0 0

    # Merge same-domain vdda nwells across StrongARM PMOS row (eliminates nwell.2a spacing)
    box 60 970 2280 1580; paint nwell

    set ny 200; set py 1020
    set x0 80; set x1 460; set x2 840; set x3 1220; set x4 1600; set x5 1980

    # NMOS row (y=200): ct(w=4), ip(w=4), in(w=4), ln1(w=2), ln2(w=2)
    box $x0 $ny $x0 $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_ct  w 4.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x1 $ny $x1 $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_ip  w 4.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x2 $ny $x2 $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_in  w 4.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x3 $ny $x3 $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_ln1 w 2.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x4 $ny $x4 $ny; magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_ln2 w 2.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1

    # PMOS row (y=1020): pr1(w=2), pr2(w=2), pr3(w=2), lp1(w=3), lp2(w=3), pr4(w=2)
    box $x0 $py $x0 $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_pr1 w 2.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x1 $py $x1 $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_pr2 w 2.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x2 $py $x2 $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_pr3 w 2.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x3 $py $x3 $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_lp1 w 3.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x4 $py $x4 $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_lp2 w 3.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1
    box $x5 $py $x5 $py; magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 XM_pr4 w 2.0 l 0.50 nf 1 m 1 conn_gates 1 full_metal 1

    # SR Latch NAND2s (y=2000, exact origin via child 0 0)
    box 200  2000 200  2000; getcell /home/dishan0701/ADC_DAC/magic/nand2_3v3.mag child 0 0
    box 1100 2000 1100 2000; getcell /home/dishan0701/ADC_DAC/magic/nand2_3v3.mag child 0 0

    # Power rails: vssa (y=60, y=2060) on left (-120), vdda (y=1840, y=3440) on right (2440)
    route_h_m3 -120 2300 60 80;    route_h_m3 -120 2300 2060 80
    route_v_m3 -120 60 2060 60;    label vssa FreeSans 0.25 0 0 0 c met3; port make 7
    route_h_m3 60 2440 1840 80;    route_h_m3 60 2440 3440 80
    route_v_m3 2440 1840 3440 60;  label vdda FreeSans 0.25 0 0 0 c met3; port make 6

    # NMOS bodies -> vssa (jog B down on li1 to y=123 & left to nx+33 so zero m2.2 with XM_ct.S!); XM_ct.S -> vssa
    foreach nx [list $x0 $x1 $x2 $x3 $x4] {
        box [expr {$nx+99}] 115 [expr {$nx+116}] $ny; paint li1
        box [expr {$nx+25}] 115 [expr {$nx+116}] 132; paint li1
        drop_viali [expr {$nx+33}] 123; drop_via1 [expr {$nx+33}] 123
        route_v_m2 [expr {$nx+33}] 123 60; drop_via2 [expr {$nx+33}] 60
    }
    drop_via1 [expr {$x0+147}] [expr {$ny+296}]; route_v_m2 [expr {$x0+147}] [expr {$ny+296}] 60; drop_via2 [expr {$x0+147}] 60

    # PMOS S & B -> vdda (jog S right +26 lambda to clear G met2)
    foreach {px sy} [list $x0 [expr {$py+201}] $x1 [expr {$py+201}] $x2 [expr {$py+201}] $x3 [expr {$py+251}] $x4 [expr {$py+251}] $x5 [expr {$py+201}]] {
        set bcol [expr {$px-50}]
        drop_via1 [expr {$px+146}] $sy
        route_h_m2 [expr {$px+146}] [expr {$px+172}] $sy
        route_v_m2 [expr {$px+172}] $sy 1840; drop_via2 [expr {$px+172}] 1840
        drop_viali [expr {$px+106}] $py; route_h_m1 $bcol [expr {$px+106}] $py
        drop_via1 $bcol $py; route_v_m2 $bcol $py 1840; drop_via2 $bcol 1840
    }

    # clk -> XM_ct.G (x0+107, ny+524) via met4 at x=140 up to met3 clk@1580 (zero m2.2 & zero m4.2!)
    drop_via1 [expr {$x0+107}] [expr {$ny+524}]; drop_via2 [expr {$x0+107}] [expr {$ny+524}]
    drop_via3_xy [expr {$x0+107}] [expr {$ny+524}]; route_h_m4 140 [expr {$x0+107}] [expr {$ny+524}] 40
    route_v_m4 140 [expr {$ny+524}] 1580 40; drop_via3_xy 140 1580
    foreach px [list $x0 $x1 $x2 $x5] {
        drop_via1 [expr {$px+106}] [expr {$py+333}]
        route_v_m2 [expr {$px+106}] [expr {$py+333}] 1580; drop_via2 [expr {$px+106}] 1580
    }
    route_h_m3 0 [expr {$x5+106}] 1580 50
    make_port clk 0 1580 met3 3 50

    # inp -> XM_ip.G (x1+107, ny+524) via met2@x1+230 & met3@y=1660
    drop_via1 [expr {$x1+107}] [expr {$ny+524}]
    route_h_m2 [expr {$x1+107}] [expr {$x1+230}] [expr {$ny+524}]
    route_v_m2 [expr {$x1+230}] [expr {$ny+524}] 1660; drop_via2 [expr {$x1+230}] 1660
    route_h_m3 0 [expr {$x1+230}] 1660
    make_port inp 0 1660 met3 1 50

    # inn -> XM_in.G (x2+107, ny+524) via met2@x2+230 & met3@y=1740
    drop_via1 [expr {$x2+107}] [expr {$ny+524}]
    route_h_m2 [expr {$x2+107}] [expr {$x2+230}] [expr {$ny+524}]
    route_v_m2 [expr {$x2+230}] [expr {$ny+524}] 1740; drop_via2 [expr {$x2+230}] 1740
    route_h_m3 0 [expr {$x2+230}] 1740
    make_port inn 0 1740 met3 2 50

    # n_ct (y=640 met3, below y=724): XM_ct.D (x0+68, ny+296) -> XM_ip.S (x1+147, ny+296) + XM_in.S (x2+147, ny+296)
    drop_via1 [expr {$x0+68}]  [expr {$ny+296}]; route_v_m2 [expr {$x0+68}]  [expr {$ny+296}] 640; drop_via2 [expr {$x0+68}]  640
    drop_via1 [expr {$x1+147}] [expr {$ny+296}]; route_v_m2 [expr {$x1+147}] [expr {$ny+296}] 640; drop_via2 [expr {$x1+147}] 640
    drop_via1 [expr {$x2+147}] [expr {$ny+296}]; route_v_m2 [expr {$x2+147}] [expr {$ny+296}] 640; drop_via2 [expr {$x2+147}] 640
    route_h_m3 [expr {$x0+68}] [expr {$x2+147}] 640

    # n_dp (y=860 met3): XM_ip.D (jog left -26 to clear G!) + XM_pr1.D + XM_ln1.S (jog right +26 to clear G!)
    drop_via1 [expr {$x1+68}]  [expr {$ny+296}]; route_h_m2 [expr {$x1+42}] [expr {$x1+68}] [expr {$ny+296}]
    route_v_m2 [expr {$x1+42}] [expr {$ny+296}] 860; drop_via2 [expr {$x1+42}] 860
    drop_via1 [expr {$x0+67}]  [expr {$py+201}]; route_h_m2 [expr {$x0+10}] [expr {$x0+67}] [expr {$py+201}]
    route_v_m2 [expr {$x0+10}] [expr {$py+201}] 860; drop_via2 [expr {$x0+10}] 860
    drop_via1 [expr {$x3+147}] [expr {$ny+196}]; route_h_m2 [expr {$x3+147}] [expr {$x3+173}] [expr {$ny+196}]
    route_v_m2 [expr {$x3+173}] [expr {$ny+196}] 860; drop_via2 [expr {$x3+173}] 860
    route_h_m3 [expr {$x0+10}] [expr {$x3+173}] 860

    # n_dn (y=940 met3): XM_in.D (jog left -26 to clear G!) + XM_pr2.D + XM_ln2.S (jog right +26 to clear G!)
    drop_via1 [expr {$x2+68}]  [expr {$ny+296}]; route_h_m2 [expr {$x2+42}] [expr {$x2+68}] [expr {$ny+296}]
    route_v_m2 [expr {$x2+42}] [expr {$ny+296}] 940; drop_via2 [expr {$x2+42}] 940
    drop_via1 [expr {$x1+67}]  [expr {$py+201}]; route_h_m2 [expr {$x1+10}] [expr {$x1+67}] [expr {$py+201}]
    route_v_m2 [expr {$x1+10}] [expr {$py+201}] 940; drop_via2 [expr {$x1+10}] 940
    drop_via1 [expr {$x4+147}] [expr {$ny+196}]; route_h_m2 [expr {$x4+147}] [expr {$x4+173}] [expr {$ny+196}]
    route_v_m2 [expr {$x4+173}] [expr {$ny+196}] 940; drop_via2 [expr {$x4+173}] 940
    route_h_m3 [expr {$x1+10}] [expr {$x4+173}] 940

    # n_op: collect on met3@y=1020 (80 lambda pitch above n_dn=940!), connect XM_lp2.G via met4 (zero m2.2!)
    drop_via1 [expr {$x3+68}] [expr {$ny+196}]; route_h_m2 [expr {$x3+10}] [expr {$x3+68}] [expr {$ny+196}]
    drop_via1 [expr {$x3+67}] [expr {$py+251}]; route_h_m2 [expr {$x3+10}] [expr {$x3+67}] [expr {$py+251}]
    route_v_m2 [expr {$x3+10}] [expr {$ny+196}] [expr {$py+251}]; drop_via2 [expr {$x3+10}] 1020

    drop_via1 [expr {$x2+67}] [expr {$py+201}]; route_h_m2 [expr {$x2+10}] [expr {$x2+67}] [expr {$py+201}]
    route_v_m2 [expr {$x2+10}] 1020 [expr {$py+201}]; drop_via2 [expr {$x2+10}] 1020

    drop_via1 [expr {$x4+107}] [expr {$ny+324}]
    route_v_m2 [expr {$x4+107}] [expr {$ny+324}] 1020; drop_via2 [expr {$x4+107}] 1020
    drop_via1 [expr {$x4+106}] [expr {$py+433}]; drop_via2 [expr {$x4+106}] [expr {$py+433}]
    drop_via3_xy [expr {$x4+106}] [expr {$py+433}]; drop_via3_xy [expr {$x4+107}] 1020
    route_v_m4 [expr {$x4+107}] 1020 [expr {$py+433}]

    route_h_m3 240 [expr {$x4+107}] 1020
    drop_via2 240 1020; drop_via3_xy 240 1020
    drop_via3_xy 240 2650; route_v_m4 240 1020 2650

    # n_on: collect on met3@y=1100 (80 lambda pitch above n_op=1020!), connect XM_lp1.G via met4 (zero m2.2!)
    drop_via1 [expr {$x4+68}] [expr {$ny+196}]; route_h_m2 [expr {$x4+10}] [expr {$x4+68}] [expr {$ny+196}]
    drop_via1 [expr {$x4+67}] [expr {$py+251}]; route_h_m2 [expr {$x4+10}] [expr {$x4+67}] [expr {$py+251}]
    route_v_m2 [expr {$x4+10}] [expr {$ny+196}] [expr {$py+251}]; drop_via2 [expr {$x4+10}] 1100

    drop_via1 [expr {$x5+67}] [expr {$py+201}]; route_h_m2 [expr {$x5+10}] [expr {$x5+67}] [expr {$py+201}]
    route_v_m2 [expr {$x5+10}] 1100 [expr {$py+201}]; drop_via2 [expr {$x5+10}] 1100

    drop_via1 [expr {$x3+107}] [expr {$ny+324}]
    route_v_m2 [expr {$x3+107}] [expr {$ny+324}] 1100; drop_via2 [expr {$x3+107}] 1100
    drop_via1 [expr {$x3+106}] [expr {$py+433}]; drop_via2 [expr {$x3+106}] [expr {$py+433}]
    drop_via3_xy [expr {$x3+106}] [expr {$py+433}]; drop_via3_xy [expr {$x3+107}] 1100
    route_v_m4 [expr {$x3+107}] 1100 [expr {$py+433}]

    route_h_m3 [expr {$x3+107}] [expr {$x5+10}] 1100
    drop_via3_xy [expr {$x3+107}] 1100
    # Route n_on up at x3+107 (1327) to y=2480 (below X_sr2.a@2650!), jog LEFT on met3 to x=1140, up on met4 to X_sr2.a (1140,2650)
    route_v_m4 [expr {$x3+107}] 1100 2480; drop_via3_xy [expr {$x3+107}] 2480
    route_h_m3 1140 [expr {$x3+107}] 2480; drop_via3_xy 1140 2480
    drop_via3_xy 1140 2650; route_v_m4 1140 2480 2650

    # q: X_sr1.y (780,2560) -> met4 UP to y=3265 (30 lambda below qb@3345 & above nand2_3v3@3203!)
    drop_via3_xy 780 2560; drop_via3_xy 1140 2750
    route_v_m4 780 2560 3265; route_h_m4 780 2280 3265
    route_v_m4 1140 2750 3265
    make_port q 2280 3265 met4 4 50

    # qb: X_sr2.y (1680,2560) -> met4 UP to y=3345 (35 lambda above q@3270 & 30 lambda below vdda@3400!)
    route_v_m3 1680 2560 3345; drop_via3_xy 1680 3345; drop_via3_xy 240 2750
    route_h_m4 240 2280 3345; route_v_m4 240 2750 3345
    make_port qb 2280 3345 met4 5 50

    drc check; drc catchup
    puts "=== comp_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/comp_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/comp_3v3.mag
}

build_comp_3v3; writeall force

# ============================================================================
# 8. ADC_DSM2_3V3 — Complete 2nd-Order Switched-Capacitor Sigma-Delta ADC
#    Ports: vin vcm vrefp vrefn clk_1v8 adc_bs_1v8 vccd vdda vssa
# ============================================================================
proc build_adc_dsm2_3v3 {} {
    file delete -force /home/dishan0701/ADC_DAC/magic/adc_dsm2_3v3.mag /home/dishan0701/ADC_DAC/magic/adc_dsm2_3v3.ext
    catch {cellname delete adc_dsm2_3v3 -force}
    load adc_dsm2_3v3 -force
    box 0 0 0 0

    # Offsets:
    #   DX = 1680 for widened W2_cc16_rz0.5 ota_3v3 (2640 x 7660 each at x=0 and x=2800)
    #   CX = 2280 (DX + 600) shifts MiM cap bank right so XM_bias (nf=8, width 1040) clears C_s1/C_f2
    #   DY = 600 shifts top global buses from 7400..9020 -> 8000..9620 (clears vdda rail @ y=7600)
    set DX 1680
    set CX 2280
    set DY 600

    # --- 1. Place OTAs (left: x=0..5440, y=0..7660) ---
    box 0    0 0    0; getcell ota_3v3 child 0 0
    box 2800 0 2800 0; getcell ota_3v3 child 0 0

    # --- 2. Place 14 Transmission Gates (2 rows x 7 cols, x=3950+DX..6750+DX) ---
    set tg_pitch 400
    for {set i 0} {$i < 7} {incr i} {
        set tx [expr {3950 + $DX + $i * $tg_pitch}]
        box $tx 0    $tx 0;    getcell tgate_3v3 child 0 0
        box $tx 2400 $tx 2400; getcell tgate_3v3 child 0 0
    }

    # --- 3. Place 5 MiM Capacitors (far-right, C_f1=14x14 trimmed for int1 >= 0 V!) ---
    set cs1x [expr {13300+$CX}]; set cf1x [expr {14500+$CX}]; set cs2x [expr {16500+$CX}]
    box $cs1x 200  $cs1x 200;  magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_s1  w  5.0 l  5.0 mf 1
    box $cf1x 200  $cf1x 200;  magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_f1  w 14.0 l 14.0 mf 1
    box $cs2x 200  $cs2x 200;  magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_s2  w  5.0 l  5.0 mf 1
    box $cs1x 1800 $cs1x 1800; magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_f2  w  7.0 l  7.0 mf 1
    box $cf1x 1800 $cf1x 1800; magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_fb2 w  5.0 l  5.0 mf 1

    # Query MiM cap pin coordinates (C1=top plate met4, C2=bottom plate met3)
    foreach {cname p1 p2} {C_s1 cs1_1 cs1_2 C_f1 cf1_1 cf1_2 C_s2 cs2_1 cs2_2 C_f2 cf2_1 cf2_2 C_fb2 cfb_1 cfb_2} {
        goto "${cname}/C1"; set b [box values]
        set ${p1}x [expr {int(([lindex $b 0]+[lindex $b 2])/4.0)}]
        set ${p1}y [expr {int(([lindex $b 1]+[lindex $b 3])/4.0)}]
        goto "${cname}/C2"; set b [box values]
        set ${p2}x [expr {int(([lindex $b 0]+[lindex $b 2])/4.0)}]
        set ${p2}y [expr {int(([lindex $b 1]+[lindex $b 3])/4.0)}]
    }

    # --- 4. Place Clock Gen, Comparator, Level Shifters, Gating, Bias ---
    box [expr {3950+$DX}] 900  [expr {6750+$DX}] 2050; paint nwell
    box [expr {3950+$DX}] 3300 [expr {6750+$DX}] 4450; paint nwell
    box [expr {10350+$DX}] 4400 [expr {12560+$DX}] 5100; paint nwell
    box [expr {7150+$DX}] 0    [expr {7150+$DX}] 0;    getcell nonov_clk_3v3 child 0 0
    box [expr {7150+$DX}] 3300 [expr {7150+$DX}] 3300; getcell comp_3v3 child 0 0

    box [expr {10350+$DX}] 0    [expr {10350+$DX}] 0;    getcell ls_lv2hv_1v8_3v3 child 0 0
    box [expr {10350+$DX}] 2000 [expr {10350+$DX}] 2000; getcell ls_hv2lv_3v3_1v8 child 0 0
    box [expr {10350+$DX}] 3700 [expr {10350+$DX}] 3700; getcell nand2_3v3 child 0 0
    box [expr {11050+$DX}] 3700 [expr {11050+$DX}] 3700; getcell nand2_3v3 child 0 0
    box [expr {11750+$DX}] 3700 [expr {11750+$DX}] 3700; getcell inv_3v3 child 0 0
    box [expr {12200+$DX}] 3700 [expr {12200+$DX}] 3700; getcell inv_3v3 child 0 0

    # Bias generator matched to W2_cc16_rz0.5: XM_bias (w=6 nf=8 l=0.80 -> 48u total), XR_bias (1p41 l=6.0)
    set bx0 [expr {12700+$DX}]
    box $bx0 200  $bx0 200;  magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 XM_bias w 6.0 l 0.80 nf 8 m 1 conn_gates 1 full_metal 1
    box $bx0 2400 $bx0 2400; magic::gencell sky130::sky130_fd_pr__res_xhigh_po_1p41 XR_bias w 1.41 l 6.0
    foreach {pname var} {XM_bias/S1 bs1 XM_bias/D2 bd2 XM_bias/G bg XM_bias/B bb XR_bias/R1 rr1 XR_bias/R2 rr2 XR_bias/B rrb} {
        goto $pname; set b [box values]
        set ${var}x [expr {int(([lindex $b 0]+[lindex $b 2])/4.0)}]
        set ${var}y [expr {int(([lindex $b 1]+[lindex $b 3])/4.0)}]
    }

    # --- 5. Power Rails (vssa, vdda, vccd) ---
    # End vssa rail at 13600+DX (clears C_s1 capm.2b_a while covering XM_bias S1..S7 & XR_bias!)
    route_h_m3 0 [expr {13600+$DX}] 60 120; label vssa FreeSans 0.3 0 0 0 c met3; port make 9
    route_h_m3 [expr {3950+$DX}] [expr {6750+$DX}] 2460 80
    route_h_m3 [expr {10350+$DX}] [expr {12560+$DX}] 2060 80; route_h_m3 [expr {10350+$DX}] [expr {12560+$DX}] 3760 80
    foreach vx [list [expr {7030+$DX}] [expr {10240+$DX}] [expr {12630+$DX}]] {
        drop_via3_m3 $vx 60; route_v_m4 $vx 60 3760
    }
    drop_via3_m3 [expr {7030+$DX}] 2460; box [expr {7005+$DX}] 2435 [expr {7055+$DX}] 2485; paint met3
    drop_via3_m3 [expr {10240+$DX}] 2060; drop_via3_m3 [expr {10240+$DX}] 3760; drop_via3_m3 [expr {12630+$DX}] 3760
    route_h_m3 [expr {10240+$DX}] [expr {10350+$DX}] 2060 80; route_h_m3 [expr {10240+$DX}] [expr {10350+$DX}] 3760 80
    route_h_m3 [expr {12560+$DX}] [expr {12630+$DX}] 3760 80
    # Connect XM_bias (nf=8: 4 sources S1,S3,S5,S7) -> vssa, B -> vssa, XR_bias.B -> vssa
    set bsy_s [expr {$bs1y - 80}]
    foreach k {0 1 2 3} {
        set sxx [expr {$bs1x + $k * 218}]
        drop_via1 $sxx $bs1y; route_v_m2 $sxx $bs1y $bsy_s
    }
    route_h_m2 $bs1x [expr {$bs1x + 3*218}] $bsy_s
    route_v_m2 $bs1x $bsy_s 60; drop_via2 $bs1x 60
    drop_viali $bbx $bby; drop_via1 $bbx $bby; route_v_m2 $bbx $bby 60; drop_via2 $bbx 60
    drop_viali $rrbx $rrby; drop_via1 $rrbx $rrby; route_h_m2 [expr {12630+$DX}] $rrbx $rrby
    drop_via2 [expr {12630+$DX}] $rrby; drop_via3_m3 [expr {12630+$DX}] $rrby
    box [expr {12605+$DX}] [expr {$rrby-25}] [expr {12655+$DX}] [expr {$rrby+25}]; paint met3

    # vdda: OTA1/2 top rail (y=7600, 0..5440) -> met4 at x=5530 down to y=2140 & y=6740 -> right to x=10170+DX -> down to y=5140 & x=12560+DX
    set vx_d [expr {3850+$DX}]
    route_h_m3 0 5440 7600 120; label vdda FreeSans 0.3 0 0 0 c met3; port make 8
    route_h_m3 [expr {3950+$DX}] [expr {6750+$DX}] 2140 80; route_h_m3 [expr {3950+$DX}] [expr {6750+$DX}] 4540 80
    route_h_m3 [expr {10350+$DX}] [expr {12560+$DX}] 5140 80
    drop_via3_m3 $vx_d 7600; drop_via3_m3 $vx_d 4540; drop_via3_m3 $vx_d 2140; drop_via3_m3 $vx_d 6740
    route_v_m4 $vx_d 2140 7600 34
    route_h_m3 $vx_d [expr {3950+$DX}] 4540 80; route_h_m3 $vx_d [expr {3950+$DX}] 2140 80; route_h_m3 5440 $vx_d 7600 80
    route_h_m3 $vx_d [expr {10170+$DX}] 6740 80
    route_h_m3 [expr {9970+$DX}] [expr {10170+$DX}] 3040 80
    drop_via3_m3 [expr {10170+$DX}] 3040; drop_via3_m3 [expr {10170+$DX}] 5140; drop_via3_m3 [expr {10170+$DX}] 6740
    route_v_m4 [expr {10170+$DX}] 3040 6740
    route_h_m3 [expr {10170+$DX}] [expr {10350+$DX}] 5140 80
    drop_via3_m3 [expr {12560+$DX}] 1680; drop_via3_m3 [expr {12560+$DX}] 5140; route_v_m4 [expr {12560+$DX}] 1680 5140
    # Connect XR_bias.R1 -> vdda (5140)
    drop_via1 $rr1x $rr1y; route_v_m2 $rr1x $rr1y 5140; drop_via2 $rr1x 5140; route_h_m3 [expr {12560+$DX}] $rr1x 5140 80

    # vccd: ls_lv2hv + ls_hv2lv -> port vccd at (10500+DX, 3440)
    drop_via3_m3 [expr {10500+$DX}] 1680; drop_via3_m3 [expr {10500+$DX}] 3440; route_v_m4 [expr {10500+$DX}] 1680 3440
    make_port vccd [expr {10500+$DX}] 3440 met3 7 80

    # --- 6. Helper for global horizontal met3 buses ---
    proc tg_pin {row idx pin} {
        set tx [expr {3950 + 1680 + $idx * 400}]
        set y0 [expr {$row eq "A" ? 0 : 2400}]
        if {$pin eq "a"}    { return [list [expr {$tx+40}]  [expr {$y0+830}] met3] }
        if {$pin eq "b"}    { return [list [expr {$tx+320}] [expr {$y0+830}] met3] }
        if {$pin eq "phi"}  {
            route_h_m3 [expr {$tx+40}] [expr {$tx+110}] [expr {$y0+724}] 50
            return [list [expr {$tx+110}] [expr {$y0+724}] met3]
        }
        if {$pin eq "phib"} {
            route_h_m3 [expr {$tx+40}] [expr {$tx+180}] [expr {$y0+1883}]
            return [list [expr {$tx+180}] [expr {$y0+1883}] met3]
        }
    }

    proc bus_m3 {y_bus pins} {
        set xmin 999999; set xmax -999999
        foreach p $pins {
            lassign $p px py lay
            if {$px < $xmin} { set xmin $px }
            if {$px > $xmax} { set xmax $px }
            if {$lay eq "met3"} { drop_via3_m3 $px $py }
            drop_via3_m3 $px $y_bus
            route_v_m4 $px $py $y_bus
        }
        route_h_m3 $xmin $xmax $y_bus
    }

    # --- 7. Wire all signal nets (top buses shifted +600 to 8000..9620) ---
    # vbias: XM_bias.D (nf=8: 5 drains k=-1..3) + XR_bias.R2 -> OTA1.vbias(60,1900) + OTA2.vbias(2860,1900)
    set bdy_s [expr {$bd2y + 80}]
    foreach k {-1 0 1 2 3} {
        set dxx [expr {$bd2x + $k * 218}]
        drop_via1 $dxx $bd2y; route_v_m2 $dxx $bd2y $bdy_s
    }
    route_h_m2 [expr {$bd2x - 218}] [expr {$bd2x + 3*218}] $bdy_s
    drop_via1 $bgx $bgy; route_h_m2 $bgx $bd2x $bgy
    route_v_m2 $bd2x $bdy_s $rr2y; route_h_m2 $rr2x $bd2x $rr2y; drop_via1 $rr2x $rr2y
    drop_via2 $bd2x $rr2y
    box [expr {$bd2x-25}] [expr {$rr2y-25}] [expr {$bd2x+25}] [expr {$rr2y+25}]; paint met3
    route_h_m3 -440 60 1900
    route_h_m3 2860 2940 1900
    bus_m3 [expr {7400+$DY}] [list {-440 1900 met3} {2940 1900 met3} [list $bd2x $rr2y met3]]

    # clk_1v8 -> X_ls_clk.in_1v8
    make_port clk_1v8 [expr {10310+$DX}] 960 met3 5 60; route_h_m3 [expr {10310+$DX}] [expr {10390+$DX}] 960 60

    # clk_3v3: X_ls_clk.out_3v3 -> X_nonov.clk
    bus_m3 -150 [list [list [expr {7160+$DX}] 420 met4] [list [expr {12470+$DX}] 740 met3]]

    # phi1
    drop_via3_m3 [expr {7150+$DX}] 4880; route_h_m4 [expr {6800+$DX}] [expr {7150+$DX}] 4880
    bus_m3 -240 [list [list [expr {9810+$DX}] 560 met4] [tg_pin A 0 phi] [tg_pin A 3 phi] [tg_pin A 5 phi] [list [expr {10030+$DX}] -240 met3]]
    bus_m3 [expr {7490+$DY}] [list [list [expr {10030+$DX}] -240 met3] [list [expr {6800+$DX}] 4880 met4]         [tg_pin B 0 phi] [tg_pin B 2 phi] [tg_pin B 5 phi]]

    # phi1b
    route_h_m4 [expr {9170+$DX}] [expr {9330+$DX}] 420
    bus_m3 -330 [list [list [expr {9170+$DX}] 420 met4] [tg_pin A 0 phib] [tg_pin A 3 phib] [tg_pin A 5 phib] [list [expr {10100+$DX}] -330 met3]]
    bus_m3 [expr {7580+$DY}] [list [list [expr {10100+$DX}] -330 met3] [tg_pin B 0 phib] [tg_pin B 2 phib] [tg_pin B 5 phib]]

    # phi2
    route_h_m3 [expr {10390+$DX}] [expr {10530+$DX}] 4350 50; route_h_m3 [expr {11000+$DX}] [expr {11090+$DX}] 4350 50
    bus_m3 [expr {7670+$DY}] [list [list [expr {9810+$DX}] 2160 met4] [tg_pin B 1 phi] [tg_pin B 6 phi] [list [expr {10530+$DX}] 4350 met3] [list [expr {11000+$DX}] 4350 met3] [list [expr {9960+$DX}] [expr {7670+$DY}] met3]]
    bus_m3 -420 [list [list [expr {9960+$DX}] [expr {7670+$DY}] met3] [tg_pin A 4 phi] [tg_pin A 6 phi]]

    # phi2b
    route_h_m4 [expr {9730+$DX}] [expr {9890+$DX}] 1340
    bus_m3 -510 [list [list [expr {9890+$DX}] 1340 met4] [tg_pin A 4 phib] [tg_pin A 6 phib] [list [expr {9890+$DX}] -510 met3]]
    bus_m3 [expr {7760+$DY}] [list [list [expr {9890+$DX}] -510 met3] [tg_pin B 1 phib] [tg_pin B 6 phib]]

    # y_3v3
    route_v_m4 [expr {9430+$DX}] 6500 6565 50; route_h_m4 [expr {9430+$DX}] [expr {9730+$DX}] 6500
    route_h_m3 [expr {10310+$DX}] [expr {10390+$DX}] 2650 50
    bus_m3 [expr {7850+$DY}] [list [list [expr {9730+$DX}] 6500 met4] [list [expr {10390+$DX}] 4450 met3] [list [expr {10310+$DX}] 2650 met3]]

    # yb_3v3
    route_h_m4 [expr {9430+$DX}] [expr {9660+$DX}] 6645
    bus_m3 [expr {7940+$DY}] [list [list [expr {9660+$DX}] 6645 met4] [list [expr {11090+$DX}] 4450 met3]]

    # adc_bs_1v8
    make_port adc_bs_1v8 [expr {10930+$DX}] 2650 met3 6 80

    # phi2_y1b
    bus_m3 -600 [list [list [expr {10870+$DX}] 4260 met3] [tg_pin A 1 phib]]
    route_h_m3 [expr {10870+$DX}] [expr {10930+$DX}] 4260 50
    bus_m3 [expr {8030+$DY}] [list [list [expr {10870+$DX}] 4260 met3] [list [expr {11790+$DX}] 4350 met3] [tg_pin B 3 phib]]

    # phi2_y1
    bus_m3 -690 [list [list [expr {12070+$DX}] 4260 met3] [tg_pin A 1 phi]]
    bus_m3 [expr {8120+$DY}] [list [list [expr {12070+$DX}] 4260 met3] [tg_pin B 3 phi]]

    # phi2_y0b
    bus_m3 -780 [list [list [expr {11570+$DX}] 4260 met3] [tg_pin A 2 phib]]
    route_h_m3 [expr {11570+$DX}] [expr {11630+$DX}] 4260 50
    bus_m3 [expr {8210+$DY}] [list [list [expr {11570+$DX}] 4260 met3] [list [expr {12240+$DX}] 4350 met3] [tg_pin B 4 phib]]

    # phi2_y0
    route_h_m3 [expr {12380+$DX}] [expr {12520+$DX}] 4260 50
    bus_m3 -870 [list [list [expr {12380+$DX}] 4260 met3] [tg_pin A 2 phi]]
    bus_m3 [expr {8300+$DY}] [list [list [expr {12380+$DX}] 4260 met3] [tg_pin B 4 phi]]

    # --- Analog Signal & Reference Nets ---
    # vin
    make_port vin -360 2960 met3 1 80
    bus_m3 -960 [list {-360 2960 met3} [tg_pin A 0 a]]

    # vcm: OTA1.inp(2580->2660,3720) + OTA2.inp(5380->5600,3720) + X_comp.inn + Row A(3,6) + Row B(0,2,5)
    make_port vcm -280 3160 met3 2 80
    route_h_m3 2580 2660 3720 50
    route_h_m3 5380 5600 3720 50
    drop_via3_m3 [expr {7150+$DX}] 5040; route_h_m4 [expr {6940+$DX}] [expr {7150+$DX}] 5040
    bus_m3 -1050 [list {-280 3160 met3} [tg_pin A 3 a] [tg_pin A 6 a]]
    bus_m3 [expr {8390+$DY}] [list {-280 3160 met3} {2660 3720 met3} {5600 3720 met3} [list [expr {6940+$DX}] 5040 met4] [tg_pin B 0 a] [tg_pin B 2 a] [tg_pin B 5 a]]
    route_h_m3 5600 5670 [expr {8390+$DY}] 50

    # vrefp
    make_port vrefp -200 3360 met3 3 80
    bus_m3 -1140 [list {-200 3360 met3} [tg_pin A 1 a]]
    bus_m3 [expr {8480+$DY}] [list {-200 3360 met3} [tg_pin B 3 a]]

    # vrefn
    make_port vrefn -120 3560 met3 4 80
    bus_m3 -1230 [list {-120 3560 met3} [tg_pin A 2 a]]
    bus_m3 [expr {8570+$DY}] [list {-120 3560 met3} [tg_pin B 4 a]]

    # n_s1a
    bus_m3 -1320 [list [tg_pin A 0 b] [tg_pin A 1 b] [tg_pin A 2 b] [list $cs1_1x $cs1_1y met4]]

    # n_s1b
    bus_m3 -1410 [list [tg_pin A 3 b] [tg_pin A 4 a] [list $cs1_2x $cs1_2y met3]]

    # n_sum1: OTA1.inn(60,3720 -> -50)
    route_h_m3 -50 60 3720 50
    bus_m3 -1500 [list [tg_pin A 4 b] [list $cf1_1x $cf1_1y met4] {-50 3720 met3}]

    # int1_out: OTA1.out(2580,3980) + C_f1.C2 + sw_in2.a(A 5 a)
    route_h_m3 2580 2580 3980 50
    bus_m3 -1590 [list {2580 3980 met3} [list $cf1_2x $cf1_2y met3] [tg_pin A 5 a]]

    # n_s2a
    bus_m3 -1680 [list [tg_pin A 5 b] [tg_pin A 6 b] [list $cs2_1x $cs2_1y met4]]

    # n_s2b
    set s2_jog [expr {17150+$CX}]
    route_h_m3 $cs2_2x $s2_jog $cs2_2y
    bus_m3 [expr {8660+$DY}] [list [tg_pin B 0 b] [tg_pin B 1 a] [list $s2_jog $cs2_2y met3]]

    # n_f2a
    bus_m3 [expr {8750+$DY}] [list [tg_pin B 2 b] [tg_pin B 3 b] [tg_pin B 4 b] [list $cfb_1x $cfb_1y met4]]

    # n_f2b
    bus_m3 [expr {8840+$DY}] [list [tg_pin B 5 b] [tg_pin B 6 a] [list $cfb_2x $cfb_2y met3]]

    # n_sum2: OTA2.inn(2860,3720 -> 2740)
    route_h_m3 2740 2860 3720 50
    bus_m3 [expr {8930+$DY}] [list [tg_pin B 1 b] [tg_pin B 6 b] [list $cf2_1x $cf2_1y met4] {2740 3720 met3}]

    # int2_out: OTA2.out(5380,3980 -> 5460) + C_f2.C2 + X_comp.inp
    drop_via3_m3 [expr {7150+$DX}] 4960; route_h_m4 [expr {6870+$DX}] [expr {7150+$DX}] 4960
    bus_m3 [expr {9020+$DY}] [list {5460 3980 met3} [list $cf2_2x $cf2_2y met3] [list [expr {6870+$DX}] 4960 met4]]
    route_h_m3 5380 5460 3980 50

    drc check; drc catchup
    puts "=== adc_dsm2_3v3 DRC count: [drc count] ==="
    select top cell; expand
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/adc_dsm2_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/adc_dsm2_3v3.mag
    writeall force
    gds write /home/dishan0701/ADC_DAC/build/adc_dsm2_3v3.gds
    lef write /home/dishan0701/ADC_DAC/build/adc_dsm2_3v3.lef
}

build_adc_dsm2_3v3; writeall force
quit -noprompt
