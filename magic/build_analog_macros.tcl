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
    box [expr {int($x)-15}] [expr {int($y)-15}] [expr {int($x)+15}] [expr {int($y)+15}]
    paint mcon
}
proc drop_via1 {x y} {
    box [expr {int($x)-15}] [expr {int($y)-15}] [expr {int($x)+15}] [expr {int($y)+15}]
    paint m2c
}
proc drop_via2 {x y} {
    box [expr {int($x)-18}] [expr {int($y)-18}] [expr {int($x)+18}] [expr {int($y)+18}]
    paint via2
}
proc drop_via3 {x y} {
    box [expr {int($x)-20}] [expr {int($y)-20}] [expr {int($x)+20}] [expr {int($y)+20}]
    paint via3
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
    foreach cname {ota_3v3 M_tail M_in1 M_in2 M_ld1 M_ld2} {
        catch {cellname delete $cname -force}
    }

    load ota_3v3 -force
    box 0 0 0 0

    # Hardcoded pin offsets from probe (lambda relative to placement corner):
    # NFET nf=4: S1_off=(147,897), D2_off=(226,897), G_off=(107,1724), B_off=(226,0)
    # PFET nf=4: S1_off=(146,901), D2_off=(225,901), G_off=(107,1733), B_off=(225,0)
    # Bbox: NFET ~515w x 1858h lambda, PFET ~545w x 1897h lambda
    # Additional source finger at S1_off + (158, 0) [pitch between S/D groups = 79 lambda]

    # Placement (x,y) in lambda. Devices arranged in 3 rows:
    # Row 0 (y=200):  M_tail (nfet)
    # Row 1 (y=2200): M_in1 (nfet, x=300), M_in2 (nfet, x=1700)
    # Row 2 (y=4200): M_ld1 (pfet, x=300), M_ld2 (pfet, x=1700)

    set tail_x  650; set tail_y 200
    set in1_x   250; set in1_y  2200
    set in2_x  1050; set in2_y  2200
    set ld1_x   250; set ld1_y  4200
    set ld2_x  1050; set ld2_y  4200

    # Place gencells (box takes lambda)
    box $tail_x $tail_y $tail_x $tail_y
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_tail w 16.0 l 0.50 nf 4 m 1 conn_gates 1 full_metal 1

    box $in1_x $in1_y $in1_x $in1_y
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_in1 w 16.0 l 0.50 nf 4 m 1 conn_gates 1 full_metal 1

    box $in2_x $in2_y $in2_x $in2_y
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_in2 w 16.0 l 0.50 nf 4 m 1 conn_gates 1 full_metal 1

    box $ld1_x $ld1_y $ld1_x $ld1_y
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_ld1 w 16.0 l 0.50 nf 4 m 1 conn_gates 1 full_metal 1

    box $ld2_x $ld2_y $ld2_x $ld2_y
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_ld2 w 16.0 l 0.50 nf 4 m 1 conn_gates 1 full_metal 1

    # -------------------------------------------------------------------------
    # Hardcoded pin positions (lambda) using placement offset + device offsets.
    # Try pin_xy first; if it fails (degenerate bbox), use hardcoded fallback.
    # -------------------------------------------------------------------------
    proc get_pin_or_hc {inst pin_candidates hc_x hc_y} {
        set r [pin_xy $inst $pin_candidates]
        if {$r ne "" && [lindex $r 0] > 10} {
            # Additional sanity: x must be > 10 lambda (not degenerate)
            return $r
        }
        return [list $hc_x $hc_y]
    }

    # NFET offsets from placement: S1=(147,897), D2=(226,897), G=(107,1724), B=(226,0)
    # M_tail (placed at x=1000, y=200)
    set td_x [lindex [get_pin_or_hc M_tail {D2} [expr {$tail_x+226}] [expr {$tail_y+897}]] 0]
    set td_y [lindex [get_pin_or_hc M_tail {D2} [expr {$tail_x+226}] [expr {$tail_y+897}]] 1]
    set ts_x [lindex [get_pin_or_hc M_tail {S1} [expr {$tail_x+147}] [expr {$tail_y+897}]] 0]
    set ts_y [lindex [get_pin_or_hc M_tail {S1} [expr {$tail_x+147}] [expr {$tail_y+897}]] 1]
    set tg_x [lindex [get_pin_or_hc M_tail {G}  [expr {$tail_x+107}] [expr {$tail_y+1724}]] 0]
    set tg_y [lindex [get_pin_or_hc M_tail {G}  [expr {$tail_x+107}] [expr {$tail_y+1724}]] 1]
    set tb_x [lindex [get_pin_or_hc M_tail {B}  [expr {$tail_x+226}] [expr {$tail_y+0}]] 0]
    set tb_y [lindex [get_pin_or_hc M_tail {B}  [expr {$tail_x+226}] [expr {$tail_y+0}]] 1]

    # M_in1 (placed at x=300, y=2200)
    set i1s_x [lindex [get_pin_or_hc M_in1 {S1} [expr {$in1_x+147}] [expr {$in1_y+897}]] 0]
    set i1s_y [lindex [get_pin_or_hc M_in1 {S1} [expr {$in1_x+147}] [expr {$in1_y+897}]] 1]
    set i1d_x [lindex [get_pin_or_hc M_in1 {D2} [expr {$in1_x+226}] [expr {$in1_y+897}]] 0]
    set i1d_y [lindex [get_pin_or_hc M_in1 {D2} [expr {$in1_x+226}] [expr {$in1_y+897}]] 1]
    set i1g_x [lindex [get_pin_or_hc M_in1 {G}  [expr {$in1_x+107}] [expr {$in1_y+1724}]] 0]
    set i1g_y [lindex [get_pin_or_hc M_in1 {G}  [expr {$in1_x+107}] [expr {$in1_y+1724}]] 1]
    set i1b_x [lindex [get_pin_or_hc M_in1 {B}  [expr {$in1_x+226}] [expr {$in1_y+0}]] 0]
    set i1b_y [lindex [get_pin_or_hc M_in1 {B}  [expr {$in1_x+226}] [expr {$in1_y+0}]] 1]

    # M_in2 (placed at x=1700, y=2200)
    set i2s_x [lindex [get_pin_or_hc M_in2 {S1} [expr {$in2_x+147}] [expr {$in2_y+897}]] 0]
    set i2s_y [lindex [get_pin_or_hc M_in2 {S1} [expr {$in2_x+147}] [expr {$in2_y+897}]] 1]
    set i2d_x [lindex [get_pin_or_hc M_in2 {D2} [expr {$in2_x+226}] [expr {$in2_y+897}]] 0]
    set i2d_y [lindex [get_pin_or_hc M_in2 {D2} [expr {$in2_x+226}] [expr {$in2_y+897}]] 1]
    set i2g_x [lindex [get_pin_or_hc M_in2 {G}  [expr {$in2_x+107}] [expr {$in2_y+1724}]] 0]
    set i2g_y [lindex [get_pin_or_hc M_in2 {G}  [expr {$in2_x+107}] [expr {$in2_y+1724}]] 1]
    set i2b_x [lindex [get_pin_or_hc M_in2 {B}  [expr {$in2_x+226}] [expr {$in2_y+0}]] 0]
    set i2b_y [lindex [get_pin_or_hc M_in2 {B}  [expr {$in2_x+226}] [expr {$in2_y+0}]] 1]

    # PFET offsets from placement: S1=(146,901), D2=(225,901), G=(107,1733), B=(225,0)
    # M_ld1 (placed at x=300, y=4200)
    set l1s_x [lindex [get_pin_or_hc M_ld1 {S1} [expr {$ld1_x+146}] [expr {$ld1_y+901}]] 0]
    set l1s_y [lindex [get_pin_or_hc M_ld1 {S1} [expr {$ld1_x+146}] [expr {$ld1_y+901}]] 1]
    set l1d_x [lindex [get_pin_or_hc M_ld1 {D2} [expr {$ld1_x+225}] [expr {$ld1_y+901}]] 0]
    set l1d_y [lindex [get_pin_or_hc M_ld1 {D2} [expr {$ld1_x+225}] [expr {$ld1_y+901}]] 1]
    set l1g_x [lindex [get_pin_or_hc M_ld1 {G}  [expr {$ld1_x+107}] [expr {$ld1_y+1733}]] 0]
    set l1g_y [lindex [get_pin_or_hc M_ld1 {G}  [expr {$ld1_x+107}] [expr {$ld1_y+1733}]] 1]
    # B is at BOTTOM of PFET (y=yplace+0), NOT top
    set l1b_x [lindex [get_pin_or_hc M_ld1 {B}  [expr {$ld1_x+225}] [expr {$ld1_y+0}]] 0]
    set l1b_y [lindex [get_pin_or_hc M_ld1 {B}  [expr {$ld1_x+225}] [expr {$ld1_y+0}]] 1]

    # M_ld2 (placed at x=1700, y=4200)
    set l2s_x [lindex [get_pin_or_hc M_ld2 {S1} [expr {$ld2_x+146}] [expr {$ld2_y+901}]] 0]
    set l2s_y [lindex [get_pin_or_hc M_ld2 {S1} [expr {$ld2_x+146}] [expr {$ld2_y+901}]] 1]
    set l2d_x [lindex [get_pin_or_hc M_ld2 {D2} [expr {$ld2_x+225}] [expr {$ld2_y+901}]] 0]
    set l2d_y [lindex [get_pin_or_hc M_ld2 {D2} [expr {$ld2_x+225}] [expr {$ld2_y+901}]] 1]
    set l2g_x [lindex [get_pin_or_hc M_ld2 {G}  [expr {$ld2_x+107}] [expr {$ld2_y+1733}]] 0]
    set l2g_y [lindex [get_pin_or_hc M_ld2 {G}  [expr {$ld2_x+107}] [expr {$ld2_y+1733}]] 1]
    set l2b_x [lindex [get_pin_or_hc M_ld2 {B}  [expr {$ld2_x+225}] [expr {$ld2_y+0}]] 0]
    set l2b_y [lindex [get_pin_or_hc M_ld2 {B}  [expr {$ld2_x+225}] [expr {$ld2_y+0}]] 1]

    puts "DEBUG tail S=($ts_x,$ts_y) D=($td_x,$td_y) G=($tg_x,$tg_y) B=($tb_x,$tb_y)"
    puts "DEBUG in1  S=($i1s_x,$i1s_y) D=($i1d_x,$i1d_y)"
    puts "DEBUG ld1  S=($l1s_x,$l1s_y) D=($l1d_x,$l1d_y) G=($l1g_x,$l1g_y) B=($l1b_x,$l1b_y)"
    puts "DEBUG ld2  S=($l2s_x,$l2s_y) D=($l2d_x,$l2d_y) G=($l2g_x,$l2g_y) B=($l2b_x,$l2b_y)"

    # -------------------------------------------------------------------------
    # Finger strapping: connect multi-finger contacts on each FET.
    # NMOS: source goes DOWN (s_off=-80), drain goes UP (d_off=+80)
    # PFET: source goes UP (s_off=+80), drain goes DOWN (d_off=-80)
    # For PFET, S1 is at MIDDLE height (y=901 rel), not top. So +80 strap goes
    # to y=981 (rel) and the separate vdda connect brings it to y=6160.
    # Additional S finger (S3) at x=Sx+158; additional D fingers at Dx-158, Dx+158.
    # -------------------------------------------------------------------------
    foreach {sx sy dx dy s_off d_off} [list \
        $ts_x  $ts_y  $td_x  $td_y  -80  80 \
        $i1s_x $i1s_y $i1d_x $i1d_y -80  80 \
        $i2s_x $i2s_y $i2d_x $i2d_y -80  80 \
        $l1s_x $l1s_y $l1d_x $l1d_y  80 -80 \
        $l2s_x $l2s_y $l2d_x $l2d_y  80 -80] {
        set sy_s [expr {int($sy) + $s_off}]
        drop_via1 $sx $sy; route_v_m2 $sx $sy $sy_s
        drop_via1 [expr {$sx + 158}] $sy; route_v_m2 [expr {$sx + 158}] $sy $sy_s
        box [expr {int($sx)-15}] [expr {$sy_s-15}] [expr {int($sx)+158+15}] [expr {$sy_s+15}]; paint met2

        set dy_s [expr {int($dy) + $d_off}]
        drop_via1 [expr {$dx - 158}] $dy; route_v_m2 [expr {$dx - 158}] $dy $dy_s
        drop_via1 $dx $dy; route_v_m2 $dx $dy $dy_s
        drop_via1 [expr {$dx + 158}] $dy; route_v_m2 [expr {$dx + 158}] $dy $dy_s
        box [expr {int($dx)-158-15}] [expr {$dy_s-15}] [expr {int($dx)+158+15}] [expr {$dy_s+15}]; paint met2
    }

    # =========================================================================
    # Power rails
    # =========================================================================

    # 1. VSSA rail (y=60) — NMOS sources and bodies
    route_h_m3 0 1800 60 120
    label vssa FreeSans 0.3 0 0 0 c met3; port make 1
    connect_to_hbus $ts_x $ts_y 900 60
    drop_viali $tb_x $tb_y;  connect_to_hbus $tb_x $tb_y 900 60
    drop_viali $i1b_x $i1b_y; connect_to_hbus $i1b_x $i1b_y 450 60
    drop_viali $i2b_x $i2b_y; connect_to_hbus $i2b_x $i2b_y 1300 60

    # 2. VDDA rail (y=6160) — PFET sources AND bodies
    route_h_m3 0 1800 6160 120
    label vdda FreeSans 0.3 0 0 0 c met3; port make 2

    # PFET source (S1 at y≈5101): route via met2 UP to y=6160
    connect_to_hbus $l1s_x $l1s_y 450  6160
    connect_to_hbus $l2s_x $l2s_y 1300 6160
    # Also connect S3 (second source group at Sx+158) to vdda
    connect_to_hbus [expr {$l1s_x + 158}] $l1s_y 450  6160
    connect_to_hbus [expr {$l2s_x + 158}] $l2s_y 1300 6160

    # PFET body (B at BOTTOM: y=4200): route LEFT on met1 to clear column, then UP on met2 to vdda rail
    set l1b_col 180
    set l2b_col 980
    drop_viali $l1b_x $l1b_y
    box [expr {$l1b_col-15}] [expr {int($l1b_y)-15}] [expr {int($l1b_x)+15}] [expr {int($l1b_y)+15}]; paint met1
    drop_via1 $l1b_col $l1b_y
    route_v_m2 $l1b_col $l1b_y 6160
    drop_via2 $l1b_col 6160

    drop_viali $l2b_x $l2b_y
    box [expr {$l2b_col-15}] [expr {int($l2b_y)-15}] [expr {int($l2b_x)+15}] [expr {int($l2b_y)+15}]; paint met1
    drop_via1 $l2b_col $l2b_y
    route_v_m2 $l2b_col $l2b_y 6160
    drop_via2 $l2b_col 6160

    # 3. n_tail bus (y=2050): M_tail.D → M_in1.S, M_in2.S
    connect_to_hbus $td_x  $td_y  900 2050
    connect_to_hbus $i1s_x $i1s_y 900 2050
    connect_to_hbus $i2s_x $i2s_y 900 2050

    # 4. n_d1 bus (y=4080): M_in1.D → M_ld1.D, M_ld1.G, M_ld2.G (diode-connected load)
    connect_to_hbus $i1d_x $i1d_y 450 4080
    connect_to_hbus $l1d_x $l1d_y 450 4080
    drop_via1 $l1g_x $l1g_y; drop_via2 $l1g_x $l1g_y
    route_h_m3 100 $l1g_x $l1g_y
    drop_via2 100 $l1g_y; route_v_m2 100 $l1g_y 4080; drop_via2 100 4080
    route_h_m3 100 450 4080

    drop_via1 $l2g_x $l2g_y; drop_via2 $l2g_x $l2g_y
    route_h_m3 900 $l2g_x $l2g_y
    drop_via2 900 $l2g_y; route_v_m2 900 $l2g_y 4080; drop_via2 900 4080
    route_h_m3 900 450 4080

    # 5. out bus (y=3920): M_in2.D → M_ld2.D → port
    connect_to_hbus $i2d_x $i2d_y 1740 3920
    connect_to_hbus $l2d_x $l2d_y 1740 3920
    box 1680 3860 1800 3980; paint met3
    label out FreeSans 0.25 0 0 0 c met3; port make 6

    # 6. Signal ports (route inn/inp horizontally at y=3720 so met3 ports don't touch out at y=3920)
    connect_to_hbus $i1g_x $i1g_y 60 3720
    box 0 3660 120 3780; paint met3
    label inn FreeSans 0.25 0 0 0 c met3; port make 3

    connect_to_hbus $i2g_x $i2g_y 1740 3720
    box 1680 3660 1800 3780; paint met3
    label inp FreeSans 0.25 0 0 0 c met3; port make 4

    connect_to_hbus $tg_x $tg_y 60 1900
    box 0 1840 120 1960; paint met3
    label vbias FreeSans 0.25 0 0 0 c met3; port make 5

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
    foreach cname {dac_1b_3v3 M_n1 M_n2 M_p1 M_p2 M_dn M_dp R_lpf1 R_lpf2 C_lpf1 C_lpf2} {
        catch {cellname delete $cname -force}
    }
    load dac_1b_3v3 -force
    box 0 0 0 0

    # Layout floorplan (lambda):
    #  Col 0 x=200: M_n1(nfet nf=2 w=6)  Col 1 x=900:  M_n2(nfet nf=2 w=6)
    #  Col 2 x=1600: M_dn(nfet nf=2 w=4)
    #  Col 0 x=200: M_p1(pfet nf=2 w=3)  Col 1 x=900:  M_p2(pfet nf=2 w=3) [y=1600 row]
    #  Col 2 x=1600: M_dp(pfet nf=2 w=10)
    #  Resistors: R_lpf1 x=2500, R_lpf2 x=3100  Caps: C_lpf1 x=3700, C_lpf2 x=6200

    # NFET nf=2 placement offsets (from nf2_pins measurements at y=0):
    #   S: (+147, +397), D: (+226, +397), G: (+107, +924), B: (+147, +0)
    # PFET nf=2 placement offsets (from nf2_pins at y=0):
    #   S: (+147, +401), D: (+226, +401), G: (+107, +933), B: (+147, +0)

    # Row 0 NMOS at y=220 (450 lambda pitch)
    set n1x 200;  set ny 220
    set n2x 650
    set dnx 1100
    box $n1x $ny $n1x $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_n1 w 6.0 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $n2x $ny $n2x $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_n2 w 6.0 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $dnx $ny $dnx $ny
    magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 M_dn w 4.0 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1

    # Row 1 PMOS at y=1300 — M_p1/M_p2 nf=2 w=3.0, M_dp nf=2 w=10.0
    set p1x 200;  set py 1300
    set p2x 650
    set dpx 1100
    box $p1x $py $p1x $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_p1 w 3.0 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $p2x $py $p2x $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_p2 w 3.0 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1
    box $dpx $py $dpx $py
    magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 M_dp w 10.0 l 0.50 nf 2 m 1 conn_gates 1 full_metal 1

    # Resistors (packed at x=1650 and x=2050, y=250)
    set r1x 1650; set r2x 2050; set ry 250
    box $r1x $ry $r1x $ry
    magic::gencell sky130::sky130_fd_pr__res_xhigh_po_0p69 R_lpf1 w 0.69 l 20.0 m 1
    box $r2x $ry $r2x $ry
    magic::gencell sky130::sky130_fd_pr__res_xhigh_po_0p69 R_lpf2 w 0.69 l 20.0 m 1

    # MiM caps (packed at x=2450 and x=4850, y=250)
    set c1x 2450; set c2x 4850; set cy 250
    box $c1x $cy $c1x $cy
    magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_lpf1 w 20.0 l 20.0 mf 1
    box $c2x $cy $c2x $cy
    magic::gencell sky130::sky130_fd_pr__cap_mim_m3_1 C_lpf2 w 20.0 l 20.0 mf 1

    # --- Gather pin coordinates via nf2_pins (all transistors now nf=2) ---
    lassign [nf2_pins M_n1 nfet] n1s_x n1s_y n1d_x n1d_y n1g_x n1g_y n1b_x n1b_y
    lassign [nf2_pins M_n2 nfet] n2s_x n2s_y n2d_x n2d_y n2g_x n2g_y n2b_x n2b_y
    lassign [nf2_pins M_dn nfet] dns_x dns_y dnd_x dnd_y dng_x dng_y dnb_x dnb_y
    lassign [nf2_pins M_p1 pfet] p1s_x p1s_y p1d_x p1d_y p1g_x p1g_y p1b_x p1b_y
    lassign [nf2_pins M_p2 pfet] p2s_x p2s_y p2d_x p2d_y p2g_x p2g_y p2b_x p2b_y
    lassign [nf2_pins M_dp pfet] dps_x dps_y dpd_x dpd_y dpg_x dpg_y dpb_x dpb_y

    # Resistor terminals: R1=top, R2=bottom, B=body
    lassign [pin_xy R_lpf1 {R1}] r1t_x r1t_y
    lassign [pin_xy R_lpf1 {R2}] r1b_x r1b_y
    lassign [pin_xy R_lpf1 {B}]  r1bdy_x r1bdy_y
    lassign [pin_xy R_lpf2 {R1}] r2t_x r2t_y
    lassign [pin_xy R_lpf2 {R2}] r2b_x r2b_y
    lassign [pin_xy R_lpf2 {B}]  r2bdy_x r2bdy_y
    # MiM caps: C1=top-plate, C2=bottom-plate
    lassign [pin_xy C_lpf1 {C1}] c1t_x c1t_y
    lassign [pin_xy C_lpf1 {C2}] c1b_x c1b_y
    lassign [pin_xy C_lpf2 {C1}] c2t_x c2t_y
    lassign [pin_xy C_lpf2 {C2}] c2b_x c2b_y

    # --- Strap nf=2 drain fingers (D0 at Sx-79, D2 at Sx+79) on met2 ---
    foreach {sx sy d_off} [list \
        $n1s_x $n1s_y  80 \
        $n2s_x $n2s_y  80 \
        $dns_x $dns_y  80 \
        $p1s_x $p1s_y -80 \
        $p2s_x $p2s_y -80 \
        $dps_x $dps_y -80] {
        set d0x [expr {int($sx) - 79}]; set d2x [expr {int($sx) + 79}]
        set dy_strap [expr {int($sy) + $d_off}]
        drop_via1 $d0x $sy; route_v_m2 $d0x $sy $dy_strap
        drop_via1 $d2x $sy; route_v_m2 $d2x $sy $dy_strap
        box [expr {$d0x-15}] [expr {$dy_strap-15}] [expr {$d2x+15}] [expr {$dy_strap+15}]; paint met2
    }

    # --- Power rails: vssa y=60, vdda y=2960 ---
    set yvss 60
    set yvdd 2960
    route_h_m3 0 7150 $yvss 120; label vssa FreeSans 0.3 0 0 0 c met3; port make 1
    route_h_m3 0 7150 $yvdd 120; label vdda FreeSans 0.3 0 0 0 c met3; port make 2

    # --- NMOS sources and bodies → VSSA (drop_viali needed for body li1→met1) ---
    foreach {px py} [list $n1s_x $n1s_y $n2s_x $n2s_y $dns_x $dns_y] {
        connect_to_hbus $px $py $px $yvss
    }
    foreach {bx by} [list $n1b_x $n1b_y $n2b_x $n2b_y $dnb_x $dnb_y] {
        drop_viali $bx $by
        connect_to_hbus $bx $by $bx $yvss
    }

    # --- PMOS sources → VDDA ---
    foreach {px py} [list $p1s_x $p1s_y $p2s_x $p2s_y $dps_x $dps_y] {
        connect_to_hbus $px $py $px $yvdd
    }

    # --- PMOS bodies → VDDA via drop_viali + met1 horizontal jog + via1→met2 up ---
    # For nf=2 pfet, body (B) is at y = placement_y (bottom of device bbox).
    # Jog left by 150 lambda (clears d0x-15 = sx-94) then route up to vdda rail.
    foreach {bx by} [list $p1b_x $p1b_y $p2b_x $p2b_y $dpb_x $dpb_y] {
        set jx [expr {int($bx) - 150}]
        drop_viali $bx $by
        box $jx [expr {int($by)-12}] [expr {int($bx)+12}] [expr {int($by)+12}]; paint met1
        drop_via1 $jx $by
        route_v_m2 $jx $by $yvdd
        drop_via2 $jx $yvdd
    }

    # --- Resistor bodies → VSSA ---
    if {$r1bdy_x ne ""} { drop_viali $r1bdy_x $r1bdy_y; connect_to_hbus $r1bdy_x $r1bdy_y $r1bdy_x $yvss }
    if {$r2bdy_x ne ""} { drop_viali $r2bdy_x $r2bdy_y; connect_to_hbus $r2bdy_x $r2bdy_y $r2bdy_x $yvss }

    # --- Cap bottom plates → VSSA ---
    if {$c1b_x ne ""} {
        drop_via2 $c1b_x $c1b_y; route_v_m2 $c1b_x $c1b_y $yvss; drop_via2 $c1b_x $yvss
    }
    if {$c2b_x ne ""} {
        set c2b_jx [expr {int($c2b_x) - 120}]
        route_h_m3 $c2b_x $c2b_jx $c2b_y 30
        drop_via2 $c2b_jx $c2b_y; route_v_m2 $c2b_jx $c2b_y $yvss; drop_via2 $c2b_jx $yvss
    }

    # =========================================================================
    # Cross-coupled level-shifter wiring
    # n_a bus: M_n1.D + M_p1.D + M_p2.G + M_n2.G  → met3 horizontal at yA
    # n_b bus: M_n2.D + M_p2.D + M_p1.G + M_dn.G + M_dp.G → met3 at yB
    # =========================================================================
    set yA 1000
    set yB 1140

    # n_a: bring each signal up to met2 then across met3 at yA
    # n_a anchored at n1d_x column
    connect_to_hbus $n1d_x $n1d_y $n1d_x $yA        ;# M_n1.D → yA

    # M_p1.D (PFET drain) → yA:  pfet nf2_pins D = S+79; pfet D at p1d_x,p1d_y
    drop_via1 $p1d_x $p1d_y; route_v_m2 $p1d_x $p1d_y $yA; drop_via2 $p1d_x $yA
    route_h_m3 $p1d_x $n1d_x $yA                     ;# met3 to anchor

    # M_p2.G → yA (jog right on met3 to p2x+290 so met2 doesn't cross M_p2 drain strap)
    set p2g_jx [expr {int($p2x) + 290}]
    drop_via1 $p2g_x $p2g_y; drop_via2 $p2g_x $p2g_y
    route_h_m3 $p2g_x $p2g_jx $p2g_y
    drop_via2 $p2g_jx $p2g_y; route_v_m2 $p2g_jx $p2g_y $yA; drop_via2 $p2g_jx $yA
    route_h_m3 $p2g_jx $n1d_x $yA                     ;# met3 to anchor

    # M_n2.G → yA
    drop_via1 $n2g_x $n2g_y; route_v_m2 $n2g_x $n2g_y $yA; drop_via2 $n2g_x $yA
    route_h_m3 $n2g_x $n1d_x $yA                     ;# met3 to anchor

    # n_b: anchored at n2d_x column
    connect_to_hbus $n2d_x $n2d_y $n2d_x $yB        ;# M_n2.D → yB

    # M_p2.D → yB
    drop_via1 $p2d_x $p2d_y; route_v_m2 $p2d_x $p2d_y $yB; drop_via2 $p2d_x $yB
    route_h_m3 $p2d_x $n2d_x $yB

    # M_p1.G → vssa (ratioed pull-up on n_a so n_a unlatches when dac_bs_1v8=0; M_n1 w=12 overpowers M_p1 w=6)
    set p1g_jx [expr {int($p1x) + 290}]
    drop_via1 $p1g_x $p1g_y; drop_via2 $p1g_x $p1g_y
    route_h_m3 $p1g_x $p1g_jx $p1g_y
    drop_via2 $p1g_jx $p1g_y; route_v_m2 $p1g_jx $p1g_y $yvss; drop_via2 $p1g_jx $yvss

    # M_dn.G → yB (NMOS driver gate)
    drop_via1 $dng_x $dng_y; route_v_m2 $dng_x $dng_y $yB; drop_via2 $dng_x $yB
    route_h_m3 $dng_x $n2d_x $yB

    # M_dp.G → yB (PMOS driver gate; jog right to dpx+330 to clear drain strap & R_lpf1)
    set dpg_jx [expr {int($dpx) + 330}]
    drop_via1 $dpg_x $dpg_y; drop_via2 $dpg_x $dpg_y
    route_h_m3 $dpg_x $dpg_jx $dpg_y
    drop_via2 $dpg_jx $dpg_y; route_v_m2 $dpg_jx $dpg_y $yB; drop_via2 $dpg_jx $yB
    route_h_m3 $dpg_jx $n2d_x $yB

    # =========================================================================
    # Push-pull driver (M_dn.D + M_dp.D) → n_drv → R_lpf1.R2 (bottom of R)
    # =========================================================================
    set yDrv 880
    # M_dn.D (NFET drain) up to yDrv
    drop_via1 $dnd_x $dnd_y; route_v_m2 $dnd_x $dnd_y $yDrv; drop_via2 $dnd_x $yDrv
    drop_via1 $dpd_x $dpd_y; route_v_m2 $dpd_x $dpd_y $yDrv; drop_via2 $dpd_x $yDrv
    # Connect both to R_lpf1.R2 via met3 at yDrv
    if {$r1b_x ne ""} {
        route_h_m3 $dnd_x $r1b_x $yDrv
        drop_via1 $r1b_x $r1b_y; route_v_m2 $r1b_x $r1b_y $yDrv; drop_via2 $r1b_x $yDrv
    }

    # =========================================================================
    # R_lpf1.R1 (top) ↔ R_lpf2.R1 (top) ↔ C_lpf1.C1 (top-plate)
    # Intermediate node n_rc1 on met3 at yMid
    # =========================================================================
    set yMid 2540
    if {$r1t_x ne "" && $r2t_x ne "" && $c1t_x ne ""} {
        # R1 tops up to met3 at yMid
        drop_via1 $r1t_x $r1t_y; route_v_m2 $r1t_x $r1t_y $yMid; drop_via2 $r1t_x $yMid
        drop_via1 $r2t_x $r2t_y; route_v_m2 $r2t_x $r2t_y $yMid; drop_via2 $r2t_x $yMid
        route_h_m3 $r1t_x $r2t_x $yMid
        # met4 bridge across to C_lpf1.C1
        drop_via2 $r2t_x $yMid; drop_via3 $r2t_x $yMid
        route_h_m4 $r2t_x $c1t_x $yMid 34
        # vertical met4 stub at cap pin
        box [expr {int($c1t_x)-20}] [expr {int($c1t_y)-10}] \
            [expr {int($c1t_x)+20}] [expr {int($yMid)+20}]; paint met4
    }

    # =========================================================================
    # R_lpf2.R2 (bottom) → C_lpf2.C1 (top-plate) → dac_vout_3v3
    # =========================================================================
    set yCap2 2720
    if {$r2b_x ne "" && $c2t_x ne ""} {
        # R2 bottom up to met3 at yCap2, jog right, met4 to cap
        set r2b_jx [expr {int($r2b_x) + 150}]
        drop_via1 $r2b_x $r2b_y
        box [expr {int($r2b_x)-15}] [expr {int($r2b_y)-15}] [expr {$r2b_jx+15}] [expr {int($r2b_y)+15}]; paint met2
        route_v_m2 $r2b_jx $r2b_y $yCap2
        drop_via2 $r2b_jx $yCap2; drop_via3 $r2b_jx $yCap2
        route_h_m4 $r2b_jx $c2t_x $yCap2 34
        box [expr {int($c2t_x)-20}] [expr {int($c2t_y)-10}] \
            [expr {int($c2t_x)+20}] [expr {int($yCap2)+20}]; paint met4
        # Output port at right edge (inside 7150)
        set vout_x [expr {int($c2t_x) + 400}]
        route_h_m4 $c2t_x $vout_x $yCap2 34
        drop_via3 $vout_x $yCap2; drop_via2 $vout_x $yCap2
        box [expr {$vout_x-60}] [expr {$yCap2-60}] [expr {$vout_x+60}] [expr {$yCap2+60}]
        paint met3
        label dac_vout_3v3 FreeSans 0.25 0 0 0 c met3; port make 4
    }

    # =========================================================================
    # Input port: dac_bs_1v8 connects to M_n1.G
    # =========================================================================
    # M_n1.G is at n1g_x, n1g_y (~1144); route to yIn=1020? No, yA=1000! Route to yIn=880
    set yIn 880
    drop_via1 $n1g_x $n1g_y; route_v_m2 $n1g_x $n1g_y $yIn; drop_via2 $n1g_x $yIn
    route_h_m3 $n1g_x 60 $yIn
    box 0 [expr {$yIn-60}] 120 [expr {$yIn+60}]; paint met3
    label dac_bs_1v8 FreeSans 0.25 0 0 0 c met3; port make 3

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
