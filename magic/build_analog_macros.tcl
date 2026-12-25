# Magic script: DRC-clean, fully-wired 3.3V analog macros for SKY130A
# Pin geometry verified by probing actual Magic device bbox/label coordinates.
#
# Key pin geometry facts (internal units, relative to placement origin):
#   nfet/pfet nf=4: D2(x=452), S1(x=294), G1(x=373,top), G2(x=531,top), B(y=0 nfet / y=bbox.top pfet)
#   nfet/pfet nf=2: S1 only, G1 only. D has NO label -- computed geometrically.
#   nfet/pfet nf=1: D, S, G, B all exist (single-letter names)
#   res_xhigh_po_0p69: R1(top), R2(bottom), B(body)
#   cap_mim_m3_1: C1(top-plate center), C2(bottom-plate right edge)

drc on
drc euclidean on
addpath /home/dishan0701/ADC_DAC/magic
cd /home/dishan0701/ADC_DAC/magic

# ---------------------------------------------------------------------------
# pin_xy: return {x y} center of a named pin inside instance $inst.
# Only trusts the result if the returned bbox is a point (w==0).
# Returns "" on failure so callers can use computed fallback geometry.
# ---------------------------------------------------------------------------
proc pin_xy {inst candidates} {
    foreach pin $candidates {
        if {![catch {goto "${inst}/${pin}"} msg]} {
            set b [box values]
            set w [expr {[lindex $b 2] - [lindex $b 0]}]
            if {$w < 10} {
                # [box values] is in internal units (2 internal = 1 lambda); divide by 4.0 for lambda center
                set x [expr {([lindex $b 0] + [lindex $b 2]) / 4.0}]
                set y [expr {([lindex $b 1] + [lindex $b 3]) / 4.0}]
                return [list $x $y]
            }
        }
    }
    return ""
}

# ---------------------------------------------------------------------------
# nf2_pins: compute {Sx Sy Dx Dy Gx Gy Bx By} for a nf=2 g5v0d10v5 FET.
# S1 and G1 are reliable labels; D is unlabeled and computed by geometry.
# For nfet: D is at the right of center (mirror of S across bbox center-x).
# For pfet: same geometry.
# ---------------------------------------------------------------------------
proc nf2_pins {inst type} {
    # Get placed bbox in lambda ([box values] is in internal units = 2 * lambda)
    select cell $inst
    set b [box values]
    set llx [expr {[lindex $b 0] / 2.0}]; set lly [expr {[lindex $b 1] / 2.0}]
    set urx [expr {[lindex $b 2] / 2.0}]; set ury [expr {[lindex $b 3] / 2.0}]
    set cx  [expr {($llx + $urx) / 2.0}]

    # S1 and G (with conn_gates 1) are findable
    set S [pin_xy $inst {S1}]
    set G [pin_xy $inst {G G1}]
    set B [pin_xy $inst {B}]

    if {$S eq ""} {
        set Sx [expr {$llx + 0.41*($urx - $llx)}]
        set Sy [expr {$lly + 0.48*($ury - $lly)}]
    } else { lassign $S Sx Sy }

    if {$G eq ""} {
        set Gx [expr {$llx + 0.52*($urx - $llx)}]
        set Gy [expr {$ury - 100}]
    } else { lassign $G Gx Gy }

    if {$B eq ""} {
        set Bx $Sx
        set By [expr {($type eq "nfet") ? $lly : $ury}]
    } else { lassign $B Bx By }

    # Drain: S1 is center diffusion, G1 is right gate, D is outer right diffusion (S1 -> G1 -> D)
    set Dx [expr {$Sx + 79.0}]
    set Dy $Sy

    return [list $Sx $Sy $Dx $Dy $Gx $Gy $Bx $By]
}

# ---------------------------------------------------------------------------
# Routing helpers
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
    box [expr {int($x)-25}] [expr {int($y)-25}] [expr {int($x)+25}] [expr {int($y)+25}]
    paint met3
}
proc drop_via3 {x y} {
    box [expr {int($x)-10}] [expr {int($y)-10}] [expr {int($x)+10}] [expr {int($y)+10}]
    paint via3
    box [expr {int($x)-20}] [expr {int($y)-20}] [expr {int($x)+20}] [expr {int($y)+20}]
    paint met3
    paint met4
}

proc route_v_m2 {x y1 y2 {w 30}} {
    set hw [expr {$w/2}]
    set ya [expr {min(int($y1),int($y2))-$hw}]
    set yb [expr {max(int($y1),int($y2))+$hw}]
    box [expr {int($x)-$hw}] $ya [expr {int($x)+$hw}] $yb
    paint met2
}

proc route_h_m3 {x1 x2 y {w 34}} {
    set hw [expr {$w/2}]
    set xa [expr {min(int($x1),int($x2))-$hw}]
    set xb [expr {max(int($x1),int($x2))+$hw}]
    box $xa [expr {int($y)-$hw}] $xb [expr {int($y)+$hw}]
    paint met3
}

proc route_h_m4 {x1 x2 y {w 34}} {
    set hw [expr {$w/2}]
    set xa [expr {min(int($x1),int($x2))-$hw}]
    set xb [expr {max(int($x1),int($x2))+$hw}]
    box $xa [expr {int($y)-$hw}] $xb [expr {int($y)+$hw}]
    paint met4
}

# Connect point to a horizontal met3 bus
proc connect_to_hbus {px py bx by} {
    drop_via1 $px $py
    route_v_m2 $px $py $by
    drop_via2 $px $by
    route_h_m3 $px $bx $by
}

# ============================================================================
# OTA_3V3 — Compact 5T OTA (nf=4 all, conn_gates 1 full_metal 1)
# Pin offsets verified by probing sky130_fd_pr__[np]fet_g5v0d10v5 nf=4 gencell.
# NFET nf=4 (placed at lambda origin): S1=(147,897), D2=(226,897), G=(107,1724), B=(226,0)
# PFET nf=4 (placed at lambda origin): S1=(146,901), D2=(225,901), G=(107,1733), B=(225,0)
# (S1=left-source-group, D2=center-drain, S3=right-source at S1+158; finger pitch=79 lambda)
# Note: For PFET body (B) is at BOTTOM (y=yplace), not top — unlike our earlier assumption!
# ============================================================================
proc build_ota_3v3 {} {
    # Flush any stale cell definitions from prior runs
    file delete -force /home/dishan0701/ADC_DAC/magic/ota_3v3.mag /home/dishan0701/ADC_DAC/magic/ota_3v3.ext
    foreach cname {ota_3v3 M_tail M_in1 M_in2 M_ld1 M_ld2 M_outp M_outn R_z C_c} {
        catch {cellname delete $cname -force}
    }

    load ota_3v3 -force
    box 0 0 0 0

    # Two-stage Miller OTA (total widths match ngspice/analog_blocks.spice:
    #   M_tail, M_in1, M_in2, M_ld1, M_ld2, M_outn: w=4.0 l=0.80 nf=4 (16u total)
    #   M_outp: w=6.0 l=0.80 nf=6 (36u total), C_c: w=5.0 l=5.0 (50 fF))
    set tail_x  120; set tail_y 200
    set outn_x 1000; set outn_y 200
    set in1_x   120; set in1_y  1400
    set in2_x  1000; set in2_y  1400
    set ld1_x   120; set ld1_y  2600
    set ld2_x  1000; set ld2_y  2600
    set outp_x  120; set outp_y 4300
    set rz_x   1150; set rz_y   4300
    set cc_x    350; set cc_y   5550

    box $tail_x $tail_y $tail_x $tail_y
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_tail w 4.0 l 0.80 nf 4 m 1 conn_gates 1 full_metal 1
    box $outn_x $outn_y $outn_x $outn_y
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_outn w 4.0 l 0.80 nf 4 m 1 conn_gates 1 full_metal 1
    box $in1_x  $in1_y  $in1_x  $in1_y
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_in1  w 4.0 l 0.80 nf 4 m 1 conn_gates 1 full_metal 1
    box $in2_x  $in2_y  $in2_x  $in2_y
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_in2  w 4.0 l 0.80 nf 4 m 1 conn_gates 1 full_metal 1
    box $ld1_x  $ld1_y  $ld1_x  $ld1_y
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_ld1  w 4.0 l 0.80 nf 4 m 1 conn_gates 1 full_metal 1
    box $ld2_x  $ld2_y  $ld2_x  $ld2_y
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_ld2  w 4.0 l 0.80 nf 4 m 1 conn_gates 1 full_metal 1
    box $outp_x $outp_y $outp_x $outp_y
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_outp w 6.0 l 0.80 nf 6 m 1 conn_gates 1 full_metal 1
    box $rz_x   $rz_y   $rz_x   $rz_y
    magic::gencell sky130::sky130_fd_pr__res_xhigh_po_1p41 R_z w 1.41 l 3.07
    box $cc_x   $cc_y   $cc_x   $cc_y
    magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1   C_c    w 12.0 l 12.0 mf 1

    # Strap nf=4 FETs (pitch 109 lambda: D0=S1-109, S1, D2=S1+109, S3=S1+218, D4=S1+327)
    foreach {inst bx by s_off d_off} [list \
        M_tail $tail_x $tail_y -80  80 \
        M_outn $outn_x $outn_y -80  80 \
        M_in1  $in1_x  $in1_y  -80  80 \
        M_in2  $in2_x  $in2_y  -80  80 \
        M_ld1  $ld1_x  $ld1_y   80 -80 \
        M_ld2  $ld2_x  $ld2_y   80 -80] {
        lassign [pin_xy $inst {S1}] sx sy
        lassign [pin_xy $inst {D2}] dx dy
        set sy_s [expr {int($sy) + $s_off}]
        set dy_s [expr {int($dy) + $d_off}]
        drop_via1 $sx $sy; route_v_m2 $sx $sy $sy_s
        drop_via1 [expr {int($sx) + 218}] $sy; route_v_m2 [expr {int($sx) + 218}] $sy $sy_s
        box [expr {int($sx)-15}] [expr {$sy_s-15}] [expr {int($sx)+218+15}] [expr {$sy_s+15}]; paint met2

        drop_via1 [expr {int($dx) - 218}] $dy; route_v_m2 [expr {int($dx) - 218}] $dy $dy_s
        drop_via1 $dx $dy; route_v_m2 $dx $dy $dy_s
        drop_via1 [expr {int($dx) + 218}] $dy; route_v_m2 [expr {int($dx) + 218}] $dy $dy_s
        box [expr {int($dx)-218-15}] [expr {$dy_s-15}] [expr {int($dx)+218+15}] [expr {$dy_s+15}]; paint met2
    }

    # Strap nf=6 M_outp (S1, S3=S1+218, S5=S1+436; D0=D2-218, D2, D4=D2+218, D6=D2+436)
    lassign [pin_xy M_outp {S1}] ops_x ops_y
    lassign [pin_xy M_outp {D2}] opd_x opd_y
    set opsy_s [expr {int($ops_y) + 80}]
    set opdy_s [expr {int($opd_y) - 80}]
    foreach sx_o [list $ops_x [expr {int($ops_x)+218}] [expr {int($ops_x)+436}]] {
        drop_via1 $sx_o $ops_y; route_v_m2 $sx_o $ops_y $opsy_s
    }
    box [expr {int($ops_x)-15}] [expr {$opsy_s-15}] [expr {int($ops_x)+436+15}] [expr {$opsy_s+15}]; paint met2
    foreach dx_o [list [expr {int($opd_x)-218}] $opd_x [expr {int($opd_x)+218}] [expr {int($opd_x)+436}]] {
        drop_via1 $dx_o $opd_y; route_v_m2 $dx_o $opd_y $opdy_s
    }
    box [expr {int($opd_x)-218-15}] [expr {$opdy_s-15}] [expr {int($opd_x)+436+15}] [expr {$opdy_s+15}]; paint met2

    # Pin coordinates
    lassign [pin_xy M_tail {S1}] ts_x ts_y; lassign [pin_xy M_tail {D2}] td_x td_y
    lassign [pin_xy M_tail {G}]  tg_x tg_y; lassign [pin_xy M_tail {B}]  tb_x tb_y
    lassign [pin_xy M_outn {S1}] ons_x ons_y; lassign [pin_xy M_outn {D2}] ond_x ond_y
    lassign [pin_xy M_outn {G}]  ong_x ong_y; lassign [pin_xy M_outn {B}]  onb_x onb_y
    lassign [pin_xy M_in1  {S1}] i1s_x i1s_y; lassign [pin_xy M_in1  {D2}] i1d_x i1d_y
    lassign [pin_xy M_in1  {G}]  i1g_x i1g_y; lassign [pin_xy M_in1  {B}]  i1b_x i1b_y
    lassign [pin_xy M_in2  {S1}] i2s_x i2s_y; lassign [pin_xy M_in2  {D2}] i2d_x i2d_y
    lassign [pin_xy M_in2  {G}]  i2g_x i2g_y; lassign [pin_xy M_in2  {B}]  i2b_x i2b_y
    lassign [pin_xy M_ld1  {S1}] l1s_x l1s_y; lassign [pin_xy M_ld1  {D2}] l1d_x l1d_y
    lassign [pin_xy M_ld1  {G}]  l1g_x l1g_y; lassign [pin_xy M_ld1  {B}]  l1b_x l1b_y
    lassign [pin_xy M_ld2  {S1}] l2s_x l2s_y; lassign [pin_xy M_ld2  {D2}] l2d_x l2d_y
    lassign [pin_xy M_ld2  {G}]  l2g_x l2g_y; lassign [pin_xy M_ld2  {B}]  l2b_x l2b_y
    lassign [pin_xy M_outp {G}]  opg_x opg_y; lassign [pin_xy M_outp {B}]  opb_x opb_y
    lassign [pin_xy R_z    {R1}] rz1_x rz1_y; lassign [pin_xy R_z    {R2}] rz2_x rz2_y; lassign [pin_xy R_z {B}] rzb_x rzb_y
    lassign [pin_xy C_c    {C1}] cc1_x cc1_y; lassign [pin_xy C_c    {C2}] cc2_x cc2_y

    # 1. VSSA rail (y=60)
    route_h_m3 0 1800 60 120
    label vssa FreeSans 0.3 0 0 0 c met3; port make 1
    # M_tail.S (y=416) & M_outn.S (y=416) down to y=60 (oversize met3 pad to satisfy m3.6 min area)
    drop_via2 [expr {int($ts_x)}] [expr {int($ts_y)-80}]
    box [expr {int($ts_x)-25}] [expr {int($ts_y)-80-25}] [expr {int($ts_x)+25}] [expr {int($ts_y)-80+25}]; paint met3
    route_v_m2 [expr {int($ts_x)}] [expr {int($ts_y)-80}] 60; drop_via2 [expr {int($ts_x)}] 60
    drop_via2 [expr {int($ons_x)}] [expr {int($ons_y)-80}]
    box [expr {int($ons_x)-25}] [expr {int($ons_y)-80-25}] [expr {int($ons_x)+25}] [expr {int($ons_y)-80+25}]; paint met3
    route_v_m2 [expr {int($ons_x)}] [expr {int($ons_y)-80}] 60; drop_via2 [expr {int($ons_x)}] 60
    # Body taps for M_tail, M_outn (y=200) & M_in1, M_in2 (y=1400) via dedicated met2/met4 channels
    foreach {bx by cx} [list $tb_x $tb_y 360 $onb_x $onb_y 1240] {
        drop_viali $bx $by
        box [expr {min(int($bx),$cx)-19}] [expr {int($by)-19}] [expr {max(int($bx),$cx)+19}] [expr {int($by)+19}]; paint met1
        drop_via1 $cx $by; route_v_m2 $cx $by 60; drop_via2 $cx 60
    }
    foreach {bx by cx} [list $i1b_x $i1b_y 110 $i2b_x $i2b_y 940] {
        drop_viali $bx $by
        box [expr {min(int($bx),$cx)-19}] [expr {int($by)-19}] [expr {max(int($bx),$cx)+19}] [expr {int($by)+19}]; paint met1
        drop_via1 $cx $by; drop_via2 $cx $by; drop_via3 $cx $by
        box [expr {$cx-20}] 60 [expr {$cx+20}] [expr {int($by)+20}]; paint met4
        drop_via3 $cx 60; drop_via2 $cx 60
    }
    # R_z body tap -> vssa via met4 riser at x=1660 (clear of M_outn/M_in2/M_ld2)
    drop_viali $rzb_x $rzb_y
    box [expr {int($rzb_x)-19}] [expr {int($rzb_y)-19}] 1679 [expr {int($rzb_y)+19}]; paint met1
    drop_via1 1660 $rzb_y; drop_via2 1660 $rzb_y; drop_via3 1660 $rzb_y
    box 1640 60 1680 [expr {int($rzb_y)+20}]; paint met4
    drop_via3 1660 60; drop_via2 1660 60

    # 2. VDDA rail (y=7050, clear above C_c 12x12 @ y=5550..6790)
    route_h_m3 0 1800 7050 120
    label vdda FreeSans 0.3 0 0 0 c met3; port make 2
    # Single shared met4 riser at x=240 for M_ld1.S + M_ld2.S + M_outp.S (clear of C_c @ x=350..1766)
    drop_via2 296 [expr {int($l1s_y)+80}]
    drop_via2 1176 [expr {int($l2s_y)+80}]
    route_h_m3 240 1176 [expr {int($l1s_y)+80}] 44
    drop_via3 240 [expr {int($l1s_y)+80}]
    drop_via2 300 [expr {int($ops_y)+80}]
    route_h_m3 240 300 [expr {int($ops_y)+80}] 44
    drop_via3 240 [expr {int($ops_y)+80}]
    box 220 [expr {int($l1s_y)+60}] 260 7070; paint met4
    drop_via3 240 7050; drop_via2 240 7050
    # Single shared met4 riser at x=20 for all 3 PMOS body taps (M_ld1.B, M_ld2.B, M_outp.B)
    foreach {bx by} [list $l1b_x $l1b_y $l2b_x $l2b_y $opb_x $opb_y] {
        drop_viali $bx $by
        box 1 [expr {int($by)-19}] [expr {int($bx)+19}] [expr {int($by)+19}]; paint met1
        drop_via1 20 $by; drop_via2 20 $by; drop_via3 20 $by
    }
    box 0 2580 40 7070; paint met4
    drop_via3 20 7050; drop_via2 20 7050

    # 3. n_tail bus (y=1100): M_tail.D (y=576) -> M_in1.S (y=1616), M_in2.S (y=1616)
    route_h_m3 297 1177 1100
    route_v_m2 406 [expr {int($td_y)+80}] 1100; drop_via2 406 1100
    route_v_m2 297 [expr {int($i1s_y)-80}] 1100; drop_via2 297 1100
    route_v_m2 1177 [expr {int($i2s_y)-80}] 1100; drop_via2 1177 1100

    # 4. n_d1 bus (y=2350): M_in1.D (y=1776) -> M_ld1.D (y=2821), M_ld1.G (y=3133), M_ld2.G (y=3133)
    route_h_m3 160 960 2350
    route_v_m2 406 [expr {int($i1d_y)+80}] 2350; drop_via2 406 2350
    route_v_m2 405 [expr {int($l1d_y)-80}] 2350; drop_via2 405 2350
    # M_ld1.G -> left to x=160 on met2, down to y=2350
    drop_via1 $l1g_x $l1g_y
    box 145 [expr {int($l1g_y)-15}] [expr {int($l1g_x)+15}] [expr {int($l1g_y)+15}]; paint met2
    route_v_m2 160 $l1g_y 2350; drop_via2 160 2350
    # M_ld2.G -> left to x=960 on met2, down to y=2350
    drop_via1 $l2g_x $l2g_y
    box 945 [expr {int($l2g_y)-15}] [expr {int($l2g_x)+15}] [expr {int($l2g_y)+15}]; paint met2
    route_v_m2 960 $l2g_y 2350; drop_via2 960 2350

    # 5. n_s1 bus (y=3500): M_in2.D (y=1776) -> M_ld2.D (y=2821), M_outp.G (y=5033), R_z.R1 (met1/m2)
    route_h_m3 1020 1600 3500 50
    # M_in2.D (x=1286..1504, y=1776) -> right to x=1600, up to y=3500
    box 1500 [expr {int($i2d_y)+80-15}] 1615 [expr {int($i2d_y)+80+15}]; paint met2
    route_v_m2 1600 [expr {int($i2d_y)+80}] 3500; drop_via2 1600 3500
    # M_ld2.D (x=1067..1503, y=2821) -> right to x=1600 (joins n_s1 riser!)
    box 1500 [expr {int($l2d_y)-80-15}] 1615 [expr {int($l2d_y)-80+15}]; paint met2
    # M_outp.G (y=5033) -> met3 right to x=1020 (jumps over M_outp.S met4@x=300), down on met2 to y=3500
    drop_via1 $opg_x $opg_y; drop_via2 $opg_x $opg_y
    route_h_m3 $opg_x 1020 $opg_y
    drop_via2 1020 $opg_y; route_v_m2 1020 $opg_y 3500; drop_via2 1020 3500
    # R_z.R1 -> jog LEFT to x=1090 (clear of R_z body & R2@x=1450!), DOWN on met2 to n_s1 bus at y=3500
    drop_via1 $rz1_x $rz1_y
    box 1075 [expr {int($rz1_y)-15}] [expr {int($rz1_x)+15}] [expr {int($rz1_y)+15}]; paint met2
    route_v_m2 1090 3500 $rz1_y; drop_via2 1090 3500

    # 5b. n_cz: R_z.R2 -> C_c.C1 (top plate met4) via met2@x=1450 up to y=5380 (clear of R_z 1p41 & C_c capm.2b_a), met4 left to cc1_x, up to C_c bottom edge
    drop_via1 $rz2_x $rz2_y
    box [expr {int($rz2_x)-15}] [expr {int($rz2_y)-15}] 1465 [expr {int($rz2_y)+15}]; paint met2
    route_v_m2 1450 $rz2_y 5380; drop_via2 1450 5380; drop_via3 1450 5380
    route_h_m4 $cc1_x 1450 5380
    box [expr {int($cc1_x)-20}] 5360 [expr {int($cc1_x)+20}] [expr {int($cc1_y)+20}]; paint met4

    # 6. out bus (y=3920): M_outp.D (y=4621) + M_outn.D (y=576) + C_c.C2 -> port out (1800, 3920)
    route_h_m3 405 1800 3920
    route_v_m2 405 [expr {int($opd_y)-80}] 3920; drop_via2 405 3920
    # M_outn.D (x=1068..1504, y=576) -> right to x=1760, up to y=3920
    box 1500 [expr {int($ond_y)+80-15}] 1775 [expr {int($ond_y)+80+15}]; paint met2
    route_v_m2 1760 [expr {int($ond_y)+80}] 3920; drop_via2 1760 3920
    # C_c.C2 (met3 at x=1740, y=5970) -> drop via2, down on met2 to y=3920 (joins out bus!)
    drop_via2 $cc2_x $cc2_y; route_v_m2 $cc2_x $cc2_y 3920; drop_via2 $cc2_x 3920
    box 1680 3860 1800 3980; paint met3
    label out FreeSans 0.25 0 0 0 c met3; port make 6

    # 7. Signal ports: inn (0,3720) -> M_in1.G, inp (1800,3720) -> M_in2.G, vbias (0,1900) -> M_tail.G + M_outn.G
    # inn -> x=100 met2 down to M_in1.G (avoids m2.2 spacing to M_in1 met2)
    box 0 3660 120 3780; paint met3
    label inn FreeSans 0.25 0 0 0 c met3; port make 3
    drop_via2 100 3720; route_v_m2 100 3720 $i1g_y
    drop_via1 $i1g_x $i1g_y
    box 85 [expr {int($i1g_y)-15}] [expr {int($i1g_x)+15}] [expr {int($i1g_y)+15}]; paint met2

    # inp -> x=1700 met2 down to M_in2.G (1122.5, 1924) via met3 jump over x=1600
    box 1680 3660 1800 3780; paint met3
    label inp FreeSans 0.25 0 0 0 c met3; port make 4
    drop_via2 1700 3720; route_v_m2 1700 3720 $i2g_y; drop_via2 1700 $i2g_y
    route_h_m3 $i2g_x 1700 $i2g_y
    drop_via2 $i2g_x $i2g_y; drop_via1 $i2g_x $i2g_y

    # vbias -> x=40 met2 down to y=724, met3 right to M_tail.G + M_outn.G (jumps over M_tail.D met2@x=406)
    box 0 1840 120 1960; paint met3
    label vbias FreeSans 0.25 0 0 0 c met3; port make 5
    drop_via2 40 1900; route_v_m2 40 1900 $tg_y; drop_via2 40 $tg_y
    route_h_m3 40 $ong_x $tg_y
    drop_via2 $tg_x $tg_y; drop_via1 $tg_x $tg_y
    drop_via2 $ong_x $ong_y; drop_via1 $ong_x $ong_y

    drc check; drc catchup
    puts "=== ota_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/ota_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/ota_3v3.mag
    gds write /home/dishan0701/ADC_DAC/build/ota_3v3.gds
    lef write /home/dishan0701/ADC_DAC/build/ota_3v3.lef
}

# ============================================================================
# DAC_1B_3V3 — 1-bit 3.3V DAC cell
# Level-shifter (M_n1/M_n2 cross-coupled NMOS nf=2, M_p1/M_p2 PMOS nf=2 w=3.0)
# + push-pull driver (M_dn NMOS nf=2, M_dp PMOS nf=2)
# + 2nd-order RC LPF: R_lpf1 → C_lpf1 → R_lpf2 → C_lpf2 → dac_vout_3v3
# Cross-coupling: n_a=M_n1.D=M_p1.D=M_p2.G=M_n2.G  n_b=M_n2.D=M_p2.D=M_p1.G=M_dn.G=M_dp.G
# NOTE: M_p1/M_p2 changed to nf=2, w=3.0 (equiv. to nf=1 w=1.5×2 fingers) for
#       reliable nf2_pins geometry — avoids degenerate bbox of gencell nf=1 devices.
# ============================================================================
proc build_dac_1b_3v3 {} {
    # Flush stale cells
    file delete -force /home/dishan0701/ADC_DAC/magic/dac_1b_3v3.mag /home/dishan0701/ADC_DAC/magic/dac_1b_3v3.ext
    foreach cname {dac_1b_3v3 ls_lv2hv_1v8_3v3 M_dn M_dp M_dn2 M_dp2 R_lpf1 R_lpf2 C_lpf1 C_lpf2} {
        catch {cellname delete $cname -force}
    }
    load dac_1b_3v3 -force
    box 0 0 0 0

    # 1.8V -> 3.3V cross-coupled level shifter (exact origin alignment via child 0 0)
    box 120 100 120 100
    getcell /home/dishan0701/ADC_DAC/magic/ls_lv2hv_1v8_3v3.mag child 0 0

    # Driver stage 1 (M_dn/M_dp at x=2500) + stage 2 (M_dn2/M_dp2 at x=3050)
    set dnx  2500; set dn2x 3050; set ny 220
    set dpx  2500; set dp2x 3050; set py 1300
    box $dnx $ny $dnx $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_dn  w 2.0  l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $dn2x $ny $dn2x $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_dn2 w 2.0  l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $dpx $py $dpx $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_dp  w 5.0  l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $dp2x $py $dp2x $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_dp2 w 5.0  l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    # Merge M_dp, M_dp2, and ls_lv2hv vdda nwells to eliminate nwell.2a spacing
    box 2400 1200 3400 2200; paint nwell
    box 2050 1050 2600 2200; paint nwell

    # Resistors (urpm.1a-clean 1p41 w=1.41 l=40.8, ~280 x 4635 lambda each)
    set r1x 3650; set r2x 4250; set ry 250
    box $r1x $ry $r1x $ry
    magic::gencell sky130::sky130_fd_pr__res_xhigh_po_1p41 R_lpf1 w 1.41 l 40.8 m 1
    box $r2x $ry $r2x $ry
    magic::gencell sky130::sky130_fd_pr__res_xhigh_po_1p41 R_lpf2 w 1.41 l 40.8 m 1

    # MiM caps (placed clear of 1p41 resistors)
    set c1x 4900; set c2x 7300; set cy 250
    box $c1x $cy $c1x $cy
    magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_lpf1 w 20.0 l 20.0 mf 1
    box $c2x $cy $c2x $cy
    magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_lpf2 w 20.0 l 20.0 mf 1

    # Gather pin coordinates
    lassign [nf2_pins M_dn  nfet] dns_x  dns_y  dnd_x  dnd_y  dng_x  dng_y  dnb_x  dnb_y
    lassign [nf2_pins M_dn2 nfet] dn2s_x dn2s_y dn2d_x dn2d_y dn2g_x dn2g_y dn2b_x dn2b_y
    lassign [nf2_pins M_dp  pfet] dps_x  dps_y  dpd_x  dpd_y  dpg_x  dpg_y  dpb_x  dpb_y
    lassign [nf2_pins M_dp2 pfet] dp2s_x dp2s_y dp2d_x dp2d_y dp2g_x dp2g_y dp2b_x dp2b_y

    lassign [pin_xy R_lpf1 {R1}] r1t_x r1t_y; lassign [pin_xy R_lpf1 {R2}] r1b_x r1b_y; lassign [pin_xy R_lpf1 {B}] r1bdy_x r1bdy_y
    lassign [pin_xy R_lpf2 {R1}] r2t_x r2t_y; lassign [pin_xy R_lpf2 {R2}] r2b_x r2b_y; lassign [pin_xy R_lpf2 {B}] r2bdy_x r2bdy_y
    lassign [pin_xy C_lpf1 {C1}] c1t_x c1t_y; lassign [pin_xy C_lpf1 {C2}] c1b_x c1b_y
    lassign [pin_xy C_lpf2 {C1}] c2t_x c2t_y; lassign [pin_xy C_lpf2 {C2}] c2b_x c2b_y

    # Strap nf=2 drain fingers on met2
    foreach {sx sy d_off} [list \
        $dns_x  $dns_y   80 \
        $dn2s_x $dn2s_y  80 \
        $dps_x  $dps_y  -80 \
        $dp2s_x $dp2s_y -80] {
        set d0x [expr {int($sx) - 79}]; set d2x [expr {int($sx) + 79}]
        set dy_strap [expr {int($sy) + $d_off}]
        drop_via1 $d0x $sy; route_v_m2 $d0x $sy $dy_strap
        drop_via1 $d2x $sy; route_v_m2 $d2x $sy $dy_strap
        box [expr {$d0x-15}] [expr {$dy_strap-15}] [expr {$d2x+15}] [expr {$dy_strap+15}]; paint met2
    }

    # Power rails: vssa y=60, vdda y=5300 (clear above 1p41 resistors & yCap2, width 9950)
    set yvss 60
    set yvdd 5300
    route_h_m3 0 9950 $yvss 120; label vssa FreeSans 0.3 0 0 0 c met3; port make 1
    route_h_m3 0 9950 $yvdd 120; label vdda FreeSans 0.3 0 0 0 c met3; port make 2

    # Connect ls_lv2hv_1v8_3v3 power pins (placed at 120, 100):
    # vssa at (200, 160) -> yvss=60 on met3
    box 140 60 260 200; paint met3
    # vdda at (1000, 1780) -> met4 up to yvdd=5250
    drop_via3 1000 1780; box 970 1760 1030 [expr {$yvdd+20}]; paint met4
    drop_via3 1000 $yvdd
    # vccd at (120..520, 1780) -> port vccd at (60, 1780) on met3
    route_h_m3 0 160 1780 80
    box 0 1720 120 1840; paint met3
    label vccd FreeSans 0.25 0 0 0 c met3; port make 5

    # Driver NMOS sources and bodies -> VSSA
    foreach {px py} [list $dns_x $dns_y $dn2s_x $dn2s_y] {
        connect_to_hbus $px $py $px $yvss
    }
    foreach {bx by} [list $dnb_x $dnb_y $dn2b_x $dn2b_y] {
        drop_viali $bx $by
        connect_to_hbus $bx $by $bx $yvss
    }

    # Driver PMOS sources & bodies -> VDDA via met4 (completely clears G/D met2 and m2.2!)
    foreach {px py} [list $dps_x $dps_y $dp2s_x $dp2s_y] {
        drop_via1 $px $py; drop_via2 $px $py; drop_via3 $px $py
        box [expr {int($px)-20}] [expr {int($py)-20}] [expr {int($px)+20}] [expr {$yvdd+20}]; paint met4
        drop_via3 $px $yvdd
    }
    foreach {bx by} [list $dpb_x $dpb_y $dp2b_x $dp2b_y] {
        set jx [expr {int($bx) - 150}]
        drop_viali $bx $by
        box $jx [expr {int($by)-12}] [expr {int($bx)+12}] [expr {int($by)+12}]; paint met1
        drop_via1 $jx $by; route_v_m2 $jx $by $yvdd; drop_via2 $jx $yvdd
    }

    # Resistor bodies -> VSSA
    if {$r1bdy_x ne ""} { drop_viali $r1bdy_x $r1bdy_y; connect_to_hbus $r1bdy_x $r1bdy_y $r1bdy_x $yvss }
    if {$r2bdy_x ne ""} { drop_viali $r2bdy_x $r2bdy_y; connect_to_hbus $r2bdy_x $r2bdy_y $r2bdy_x $yvss }

    # Cap bottom plates -> VSSA
    if {$c1b_x ne ""} {
        drop_via2 $c1b_x $c1b_y; route_v_m2 $c1b_x $c1b_y $yvss; drop_via2 $c1b_x $yvss
    }
    if {$c2b_x ne ""} {
        set c2b_jx [expr {int($c2b_x) - 120}]
        route_h_m3 $c2b_x $c2b_jx $c2b_y 30
        drop_via2 $c2b_jx $c2b_y; route_v_m2 $c2b_jx $c2b_y $yvss; drop_via2 $c2b_jx $yvss
    }

    # bs_3v3: ls.out_3v3 (2240, 840) -> met3@y=1020 -> M_dn.G + M_dp.G
    set yBs 1020
    drop_via2 2240 840; route_v_m2 2240 840 $yBs; drop_via2 2240 $yBs
    route_h_m3 2240 2860 $yBs
    drop_via1 $dng_x $dng_y; route_v_m2 $dng_x $dng_y $yBs; drop_via2 $dng_x $yBs
    route_h_m3 $dng_x 2860 $yBs
    set dpg_jx [expr {int($dpx) + 360}]
    drop_via1 $dpg_x $dpg_y; drop_via2 $dpg_x $dpg_y
    route_h_m3 $dpg_x $dpg_jx $dpg_y
    drop_via2 $dpg_jx $dpg_y; route_v_m2 $dpg_jx $dpg_y $yBs; drop_via2 $dpg_jx $yBs

    # n_drv: M_dn.D + M_dp.D -> met3@y=1140 -> M_dn2.G + M_dp2.G
    set yDrv1 1140
    drop_via1 $dnd_x $dnd_y; route_v_m2 $dnd_x $dnd_y $yDrv1; drop_via2 $dnd_x $yDrv1
    drop_via1 $dpd_x $dpd_y; route_v_m2 $dpd_x $dpd_y $yDrv1; drop_via2 $dpd_x $yDrv1
    route_h_m3 $dnd_x 3410 $yDrv1
    drop_via1 $dn2g_x $dn2g_y; route_v_m2 $dn2g_x $dn2g_y $yDrv1; drop_via2 $dn2g_x $yDrv1
    set dp2g_jx [expr {int($dp2x) + 360}]
    drop_via1 $dp2g_x $dp2g_y; drop_via2 $dp2g_x $dp2g_y
    route_h_m3 $dp2g_x $dp2g_jx $dp2g_y
    drop_via2 $dp2g_jx $dp2g_y; route_v_m2 $dp2g_jx $dp2g_y $yDrv1; drop_via2 $dp2g_jx $yDrv1

    # n_drv2: M_dn2.D + M_dp2.D -> met3@y=880 -> R_lpf1.R2
    set yDrv2 880
    drop_via1 $dn2d_x $dn2d_y; route_v_m2 $dn2d_x $dn2d_y $yDrv2; drop_via2 $dn2d_x $yDrv2
    drop_via1 $dp2d_x $dp2d_y; route_v_m2 $dp2d_x $dp2d_y $yDrv2; drop_via2 $dp2d_x $yDrv2
    if {$r1b_x ne ""} {
        route_h_m3 $dn2d_x $r1b_x $yDrv2
        drop_via1 $r1b_x $r1b_y; route_v_m2 $r1b_x $r1b_y $yDrv2; drop_via2 $r1b_x $yDrv2
    }

    # R_lpf1.R1 <-> R_lpf2.R1 <-> C_lpf1.C1 (n_rc1)
    set yMid 4980
    if {$r1t_x ne "" && $r2t_x ne "" && $c1t_x ne ""} {
        drop_via1 $r1t_x $r1t_y; route_v_m2 $r1t_x $r1t_y $yMid; drop_via2 $r1t_x $yMid
        drop_via1 $r2t_x $r2t_y; route_v_m2 $r2t_x $r2t_y $yMid; drop_via2 $r2t_x $yMid
        route_h_m3 $r1t_x $r2t_x $yMid
        drop_via2 $r2t_x $yMid; drop_via3 $r2t_x $yMid
        route_h_m4 $r2t_x $c1t_x $yMid 34
        box [expr {int($c1t_x)-20}] [expr {int($c1t_y)-10}] \
            [expr {int($c1t_x)+20}] [expr {int($yMid)+20}]; paint met4
    }

    # R_lpf2.R2 -> C_lpf2.C1 -> dac_vout_3v3
    set yCap2 5100
    if {$r2b_x ne "" && $c2t_x ne ""} {
        set r2b_jx [expr {int($r2b_x) + 150}]
        drop_via1 $r2b_x $r2b_y
        box [expr {int($r2b_x)-15}] [expr {int($r2b_y)-15}] [expr {$r2b_jx+15}] [expr {int($r2b_y)+15}]; paint met2
        route_v_m2 $r2b_jx $r2b_y $yCap2
        drop_via2 $r2b_jx $yCap2; drop_via3 $r2b_jx $yCap2
        route_h_m4 $r2b_jx $c2t_x $yCap2 34
        box [expr {int($c2t_x)-20}] [expr {int($c2t_y)-10}] \
            [expr {int($c2t_x)+20}] [expr {int($yCap2)+20}]; paint met4
        set vout_x [expr {int($c2t_x) + 400}]
        route_h_m4 $c2t_x $vout_x $yCap2 34
        drop_via3 $vout_x $yCap2; drop_via2 $vout_x $yCap2
        box [expr {$vout_x-60}] [expr {$yCap2-60}] [expr {$vout_x+60}] [expr {$yCap2+60}]
        paint met3
        label dac_vout_3v3 FreeSans 0.25 0 0 0 c met3; port make 4
    }

    # Input port: dac_bs_1v8 at (60, 880) -> met4 up to (60, 1060) -> right to ls.in_1v8 (160, 1060)
    set yIn 880
    box 0 [expr {$yIn-60}] 120 [expr {$yIn+60}]; paint met3
    label dac_bs_1v8 FreeSans 0.25 0 0 0 c met3; port make 3
    drop_via3 60 $yIn
    box 40 [expr {$yIn-20}] 80 1080; paint met4
    route_h_m4 60 160 1060 34
    drop_via3 160 1060

    drc check; drc catchup
    puts "=== dac_1b_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/dac_1b_3v3_mag.spice
    save /home/dishan0701/ADC_DAC/magic/dac_1b_3v3.mag
    gds write /home/dishan0701/ADC_DAC/build/dac_1b_3v3.gds
    lef write /home/dishan0701/ADC_DAC/build/dac_1b_3v3.lef
}

# ============================================================================
# ADC_DSM2_3V3 — 2nd-order ΔΣ ADC modulator
# Two OTA_3V3 side-by-side + switched-cap MiM array
# ============================================================================
proc build_adc_dsm2_3v3 {} {
    catch {cellname delete adc_dsm2_3v3 -force}
    load adc_dsm2_3v3 -force
    box 0 0 0 0

    # OTA1 at x=0 (0..1800), OTA2 at x=1960 (1960..3760)
    getcell /home/dishan0701/ADC_DAC/magic/ota_3v3.mag
    box 1960 0 1960 0
    getcell /home/dishan0701/ADC_DAC/magic/ota_3v3.mag

    # MiM cap array (packed at x=3950..6340), 2 columns
    # Col-A x=3950: C_s1 (7x7, y=300), C_f1 (10x10, y=1800)
    # Col-B x=5420: C_s2 (5x5, y=300), C_f2 (7x7, y=1500), C_fb2 (7x7, y=2900)
    box 3950 300  3950 300;  magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_s1  w  7.0 l  7.0 mf 1
    box 3950 1800 3950 1800; magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_f1  w 10.0 l 10.0 mf 1
    box 5420 300  5420 300;  magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_s2  w  5.0 l  5.0 mf 1
    box 5420 1500 5420 1500; magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_f2  w  7.0 l  7.0 mf 1
    box 5420 2900 5420 2900; magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_fb2 w  7.0 l  7.0 mf 1

    # Query cap pins
    lassign [pin_xy C_s1  {C1}] cs1_1x cs1_1y; lassign [pin_xy C_s1  {C2}] cs1_2x cs1_2y
    lassign [pin_xy C_f1  {C1}] cf1_1x cf1_1y; lassign [pin_xy C_f1  {C2}] cf1_2x cf1_2y
    lassign [pin_xy C_s2  {C1}] cs2_1x cs2_1y; lassign [pin_xy C_s2  {C2}] cs2_2x cs2_2y
    lassign [pin_xy C_f2  {C1}] cf2_1x cf2_1y; lassign [pin_xy C_f2  {C2}] cf2_2x cf2_2y
    lassign [pin_xy C_fb2 {C1}] cfb_1x cfb_1y; lassign [pin_xy C_fb2 {C2}] cfb_2x cfb_2y

    # Top-level power rails (spanning both OTAs and cap array, 0..6600)
    route_h_m3 0 6600 60   120; label vssa FreeSans 0.3 0 0 0 c met3; port make 1
    route_h_m3 0 6600 6160 120; label vdda FreeSans 0.3 0 0 0 c met3; port make 2

    # Bias & reference tie-offs for OTA1 (x=0) and OTA2 (x=1960):
    # Route both vbias (60,1900) and (2020,1900) on met3 to gap x=1860, then met2 up to vdda (6160)
    route_h_m3 60   1860 1900
    route_h_m3 2020 1860 1900
    drop_via2 1860 1900; route_v_m2 1860 1900 6160; drop_via2 1860 6160
    # inp (1740,3720) and (3700,3720) -> met2 down to vssa (60) (avoids out at y=3920)
    foreach rx {1740 3700} {
        drop_via2 $rx 3720; route_v_m2 $rx 3720 60; drop_via2 $rx 60
    }

    # Signal port: vin (0..120, y=2960) -> C_s1.C1 (met4; jog down at x=3820 left of C_f1)
    box 0 2900 120 3020; paint met3
    label vin FreeSans 0.25 0 0 0 c met3; port make 3
    drop_via2 60 2960; drop_via3 60 2960
    route_h_m4 60 3820 2960 34
    box [expr {3820-20}] [expr {int($cs1_1y)-20}] [expr {3820+20}] [expr {2960+20}]; paint met4
    route_h_m4 3820 $cs1_1x $cs1_1y 34

    # n_sum1: C_s1.C2 + C_f1.C2 -> OTA1.inn (60,3720) (met2 at x=5240 up to y=4550, met4 to x=20!)
    set sum1_x 5240
    drop_via2 $cs1_2x $cs1_2y; route_h_m3 $cs1_2x $sum1_x $cs1_2y; drop_via2 $sum1_x $cs1_2y
    drop_via2 $cf1_2x $cf1_2y; route_h_m3 $cf1_2x $sum1_x $cf1_2y; drop_via2 $sum1_x $cf1_2y
    route_v_m2 $sum1_x $cs1_2y 4550
    drop_via2 $sum1_x 4550; drop_via3 $sum1_x 4550
    route_h_m4 $sum1_x 20 4550 34
    drop_via3 20 4550; drop_via2 20 4550
    route_v_m2 20 4550 3720; drop_via2 20 3720
    route_h_m3 20 60 3720

    # n_int1: OTA1.out (1740,3920) -> C_f1.C1 + C_s2.C1
    # Jog down at x=3620 (left of OTA2.out=3700) to y=3100 (above vin=2960), then x=3880 (right of vin=3820) to cf1_1y
    drop_via2 1740 3920; drop_via3 1740 3920
    box [expr {1740-20}] 3900 [expr {1740+20}] 4170; paint met4
    route_h_m4 1740 3620 4150 34
    box [expr {3620-20}] 3080 [expr {3620+20}] 4170; paint met4
    route_h_m4 3620 3880 3100 34
    box [expr {3880-20}] [expr {min(3100,int($cf1_1y))-20}] [expr {3880+20}] [expr {max(3100,int($cf1_1y))+20}]; paint met4
    route_h_m4 3880 $cf1_1x $cf1_1y 34
    # Bridge C_f1.C1 -> C_s2.C1 at y=1200 on met4
    box [expr {int($cf1_1x)-20}] 1180 [expr {int($cf1_1x)+20}] [expr {int($cf1_1y)+20}]; paint met4
    route_h_m4 $cf1_1x $cs2_1x 1200 34
    box [expr {int($cs2_1x)-20}] [expr {int($cs2_1y)-20}] [expr {int($cs2_1x)+20}] 1220; paint met4

    # n_sum2: C_s2.C2 + C_f2.C2 + C_fb2.C2 -> OTA2.inn (2020,3720) (met4 at y=4350, drop at gap x=1920!)
    set sum2_x 6400
    foreach {cx cy} [list $cs2_2x $cs2_2y $cf2_2x $cf2_2y $cfb_2x $cfb_2y] {
        drop_via2 $cx $cy; route_h_m3 $cx $sum2_x $cy; drop_via2 $sum2_x $cy
    }
    route_v_m2 $sum2_x $cs2_2y 4350
    drop_via2 $sum2_x 4350; drop_via3 $sum2_x 4350
    route_h_m4 $sum2_x 1920 4350 34
    drop_via3 1920 4350; drop_via2 1920 4350
    route_v_m2 1920 4350 3720; drop_via2 1920 3720
    route_h_m3 1920 2020 3720

    # adc_bs_1v8: OTA2.out (3700,3920) -> C_f2.C1 + C_fb2.C1 -> right edge port (stay at y=3920 above C_fb2!)
    drop_via2 3700 3920; drop_via3 3700 3920
    route_h_m4 3700 6540 3920 34
    box [expr {5320-20}] [expr {min(3920,int($cf2_1y))-20}] [expr {5320+20}] [expr {max(3920,int($cfb_1y))+20}]; paint met4
    route_h_m4 5320 $cf2_1x $cf2_1y 34
    route_h_m4 5320 $cfb_1x $cfb_1y 34
    drop_via3 6540 3920; drop_via2 6540 3920
    route_v_m2 6540 3920 2960; drop_via2 6540 2960
    box 6480 2900 6600 3020; paint met3
    label adc_bs_1v8 FreeSans 0.25 0 0 0 c met3; port make 4

    drc check; drc catchup
    puts "=== adc_dsm2_3v3 DRC count: [drc count] ==="
    extract all; ext2spice lvs
    ext2spice -o /home/dishan0701/ADC_DAC/build/adc_dsm2_3v3_mag.spice

    save /home/dishan0701/ADC_DAC/magic/adc_dsm2_3v3.mag
    gds write /home/dishan0701/ADC_DAC/build/adc_dsm2_3v3.gds
    lef write /home/dishan0701/ADC_DAC/build/adc_dsm2_3v3.lef
}

build_ota_3v3
writeall force
build_dac_1b_3v3
writeall force
source /home/dishan0701/ADC_DAC/magic/build_adc_dsm2.tcl
quit -noprompt
