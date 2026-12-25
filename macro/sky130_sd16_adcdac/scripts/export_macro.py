import os
import re
import pya


def parse_all_def_pins(def_path):
    """Parse all pins from OpenROAD DEF as {name: (direction, use, layer, x1, y1, x2, y2)} in nm."""
    with open(def_path) as f:
        text = f.read()

    m_units = re.search(r"UNITS\s+DISTANCE\s+MICRONS\s+(\d+)", text)
    dbu_per_um = int(m_units.group(1)) if m_units else 1000
    s = 1000.0 / dbu_per_um

    m_sec = re.search(r"PINS\s+\d+\s*;(.*?)END\s+PINS", text, re.DOTALL)
    pins = {}
    if not m_sec:
        return pins

    for entry in m_sec.group(1).split(";"):
        entry = entry.strip()
        if not entry.startswith("-"):
            continue
        m_name = re.match(r"-\s+(\S+)\s+\+\s+NET\s+\S+\s+\+\s+DIRECTION\s+(\S+)\s+\+\s+USE\s+(\S+)", entry)
        m_lay = re.search(
            r"\+\s+LAYER\s+(\S+)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)"
            r".*?PLACED\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)",
            entry,
            re.DOTALL,
        )
        if m_name and m_lay:
            name, direction, use = m_name.group(1), m_name.group(2), m_name.group(3)
            layer = m_lay.group(1)
            px, py = int(m_lay.group(6)), int(m_lay.group(7))
            x1 = int(round((px + min(int(m_lay.group(2)), int(m_lay.group(4)))) * s))
            x2 = int(round((px + max(int(m_lay.group(2)), int(m_lay.group(4)))) * s))
            y1 = int(round((py + min(int(m_lay.group(3)), int(m_lay.group(5)))) * s))
            y2 = int(round((py + max(int(m_lay.group(3)), int(m_lay.group(5)))) * s))
            pins[name] = (direction, use, layer, x1, y1, x2, y2)
    return pins


def snap5(v):
    return int(round(v / 5.0)) * 5


def main():
    repo_root = "/home/dishan0701/ADC_DAC"
    macro_dir = os.path.join(repo_root, "macro", "sky130_sd16_adcdac")
    os.makedirs(os.path.join(macro_dir, "gds"), exist_ok=True)
    os.makedirs(os.path.join(macro_dir, "lef"), exist_ok=True)

    in_gds = os.path.join(repo_root, "build", "sky130_sd16_adcdac.gds")
    def_path = os.path.join(repo_root, "build", "adc_dac_dig_core.def")
    out_gds = os.path.join(macro_dir, "gds", "sky130_sd16_adcdac.gds")
    out_lef = os.path.join(macro_dir, "lef", "sky130_sd16_adcdac.lef")

    layout = pya.Layout()
    layout.dbu = 0.001
    layout.read(in_gds)
    top = layout.top_cell()
    top_bb = top.bbox()

    # Shift entire top cell so lower-left corner sits at exact (0, 0)
    dx_shift = -top_bb.left
    dy_shift = -top_bb.bottom
    if dx_shift != 0 or dy_shift != 0:
        top.transform(pya.Trans(pya.Point(dx_shift, dy_shift)))
    bb = top.bbox()
    w_nm = snap5(bb.width())
    h_nm = snap5(bb.height())
    w_um = w_nm * 0.001
    h_um = h_nm * 0.001

    def load_bbox(path):
        l_tmp = pya.Layout()
        l_tmp.read(path)
        return l_tmp.top_cell().bbox()

    dig_bb = load_bbox(os.path.join(repo_root, "build", "adc_dac_dig_core.gds"))
    adc_bb = load_bbox(os.path.join(repo_root, "build", "adc_dsm2_3v3.gds"))
    dac_bb = load_bbox(os.path.join(repo_root, "build", "dac_1b_3v3.gds"))

    outer_margin, iso_gap, clk_chan_h, ana_v_gap = 12000, 18000, 10000, 6000
    core_x0, core_y0 = outer_margin, outer_margin
    dig_x = snap5(core_x0 - dig_bb.left) + dx_shift
    dig_y = snap5(core_y0 + clk_chan_h - dig_bb.bottom) + dy_shift
    analog_x = snap5(core_x0 + dig_bb.width() + iso_gap)
    adc_x = snap5(analog_x - adc_bb.left) + dx_shift
    adc_y = snap5(core_y0 + clk_chan_h - adc_bb.bottom) + dy_shift
    dac_x = snap5(analog_x - dac_bb.left) + dx_shift
    dac_y = snap5(core_y0 + clk_chan_h + adc_bb.height() + ana_v_gap - dac_bb.bottom) + dy_shift

    # Drawing, via, pin & label GDS layers
    met2 = layout.layer(69, 20)
    via2 = layout.layer(69, 44)
    met3 = layout.layer(70, 20)
    via3 = layout.layer(70, 44)
    met4 = layout.layer(71, 20)

    pin_layers = {
        "met2": (layout.layer(69, 16), layout.layer(69, 5)),
        "met3": (layout.layer(70, 16), layout.layer(70, 5)),
        "met4": (layout.layer(71, 16), layout.layer(71, 5)),
        "met5": (layout.layer(72, 16), layout.layer(72, 5)),
    }

    macro_pins = []

    def add_pin(name, direction, use, rects):
        macro_pins.append((name, direction, use, rects))
        for lay, x1, y1, x2, y2 in rects:
            p_lay, l_lay = pin_layers[lay]
            top.shapes(p_lay).insert(pya.Box(x1, y1, x2, y2))
            cx, cy = (x1 + x2) // 2, (y1 + y2) // 2
            top.shapes(l_lay).insert(pya.Text(name, pya.Trans(pya.Point(cx, cy))))

    # 1. External 1.8V digital pins: spread top pins monotonically across full digital width
    #    (~5.3 um pitch) in the open met3 channel above dig_core to relieve top-level congestion.
    def_pins = parse_all_def_pins(def_path)
    dig_mid_y = dig_y + dig_bb.height() // 2
    dig_top_y = snap5(dig_y + dig_bb.height())

    top_dig_pins = []
    bot_dig_pins = []
    for name, info in def_pins.items():
        if name in ("adc_bs", "dac_bs"):
            continue
        direction, use, lay, x1, y1, x2, y2 = info
        cx = snap5(dig_x + (x1 + x2) // 2)
        cy = snap5(dig_y + (y1 + y2) // 2)
        item = (cx, cy, name, direction, use)
        if cy >= dig_mid_y:
            top_dig_pins.append(item)
        else:
            bot_dig_pins.append(item)

    top_dig_pins.sort(key=lambda t: t[0])
    n_top = len(top_dig_pins)
    x_dst_start = 13500
    x_dst_end = snap5(dig_x + dig_bb.width() - 3000)
    pitch_x = (x_dst_end - x_dst_start) / max(1, n_top - 1)
    y_track_base = snap5(dig_top_y + 2500)
    track_pitch_y = 750

    left_group = []
    right_group = []
    for i, item in enumerate(top_dig_pins):
        x_dst = snap5(x_dst_start + i * pitch_x)
        if x_dst < item[0]:
            left_group.append((i, x_dst, item))
        else:
            right_group.append((i, x_dst, item))

    y_right_base = y_track_base + len(left_group) * track_pitch_y
    n_right = len(right_group)

    placed = []
    for idx_l, (i, x_dst, item) in enumerate(left_group):
        placed.append((item, x_dst, snap5(y_track_base + idx_l * track_pitch_y)))
    for idx_r, (i, x_dst, item) in enumerate(right_group):
        placed.append((item, x_dst, snap5(y_right_base + (n_right - 1 - idx_r) * track_pitch_y)))

    for (cx, cy, name, direction, use), x_dst, y_trk in placed:
        # Step straight UP on 140 nm met2 (matching dig_core pin width) to y=dig_top_y+800 before dropping via2->met3
        via_y = snap5(dig_top_y + 800)
        top.shapes(met2).insert(pya.Box(cx - 70, cy - 100, cx + 70, via_y + 185))
        top.shapes(met2).insert(pya.Box(cx - 185, via_y - 185, cx + 185, via_y + 185))
        top.shapes(via2).insert(pya.Box(cx - 100, via_y - 100, cx + 100, via_y + 100))
        top.shapes(met3).insert(pya.Box(cx - 185, via_y - 185, cx + 185, via_y + 185))

        top.shapes(met3).insert(pya.Box(cx - 150, via_y - 150, cx + 150, y_trk + 150))
        top.shapes(met3).insert(pya.Box(min(cx, x_dst) - 150, y_trk - 150, max(cx, x_dst) + 150, y_trk + 150))
        top.shapes(met3).insert(pya.Box(x_dst - 150, y_trk - 150, x_dst + 150, h_nm))
        add_pin(name, direction, use, [("met3", x_dst - 150, h_nm - 1500, x_dst + 150, h_nm)])

    for cx, cy, name, direction, use in bot_dig_pins:
        via_y = snap5(dig_y - 800)
        top.shapes(met2).insert(pya.Box(cx - 70, via_y - 185, cx + 70, cy + 100))
        top.shapes(met2).insert(pya.Box(cx - 185, via_y - 185, cx + 185, via_y + 185))
        top.shapes(via2).insert(pya.Box(cx - 100, via_y - 100, cx + 100, via_y + 100))
        top.shapes(met3).insert(pya.Box(cx - 185, via_y - 185, cx + 185, via_y + 185))
        top.shapes(met3).insert(pya.Box(cx - 150, 0, cx + 150, via_y + 150))
        add_pin(name, direction, use, [("met3", cx - 150, 0, cx + 150, 1500)])

    # 2. External 3.3V analog pins: exit on analog side (outside guard rings) without crossing digital
    #    - vin, vcm, vrefp, vrefn: route LEFT onto met4 into the open moat channel (x = adc_x - 7500..-4500)
    #      well clear of adc_dsm2_3v3's internal met4 buses (x >= adc_x - 3970) and well below vdda (y = adc_y + 61600)
    analog_in_ports = [
        ("vin",   adc_x - 3600, adc_y + 29600, snap5(adc_x - 7500)),
        ("vcm",   adc_x - 2800, adc_y + 31600, snap5(adc_x - 6500)),
        ("vrefp", adc_x - 2000, adc_y + 33600, snap5(adc_x - 5500)),
        ("vrefn", adc_x - 1200, adc_y + 35600, snap5(adc_x - 4500)),
    ]
    for name, px, py, route_x in analog_in_ports:
        px, py = snap5(px), snap5(py)
        # Route LEFT on met3 clear of adc_dsm2_3v3's internal met4 buses, then drop via3 (met3 -> met4) at route_x
        top.shapes(met3).insert(pya.Box(min(px, route_x) - 200, py - 200, max(px, route_x) + 200, py + 200))
        top.shapes(met3).insert(pya.Box(route_x - 300, py - 300, route_x + 300, py + 300))
        top.shapes(via3).insert(pya.Box(route_x - 100, py - 100, route_x + 100, py + 100))
        top.shapes(met4).insert(pya.Box(route_x - 250, py - 250, route_x + 250, py + 250))
        top.shapes(met4).insert(pya.Box(route_x - 200, 0, route_x + 200, py + 200))
        add_pin(name, "INPUT", "ANALOG", [("met4", route_x - 200, 0, route_x + 200, 1500)])

    #    - dac_vout_3v3: route right on met3 from DAC output to right perimeter edge (x=w_nm)
    dac_out_x = snap5(dac_x + 82300)
    dac_out_y = snap5(dac_y + 27200)
    top.shapes(met3).insert(pya.Box(dac_out_x - 200, dac_out_y - 300, w_nm, dac_out_y + 300))
    add_pin("dac_vout_3v3", "OUTPUT", "ANALOG", [("met3", w_nm - 1500, dac_out_y - 300, w_nm, dac_out_y + 300)])

    # 3. Power & ground rails extended outside guard rings to top/bottom perimeter edges (all 9 VPWR + 10 VGND stripes)
    vccd_rects = []
    for xc in (17300, 37300, 57300, 77300, 97300, 117300, 137300, 157300, 177300):
        px = snap5(dig_x + xc)
        y_start = snap5(dig_y + 103000)
        top.shapes(met4).insert(pya.Box(px - 600, y_start, px + 600, h_nm))
        vccd_rects.append(("met4", px - 600, h_nm - 1500, px + 600, h_nm))

    vssd_rects = []
    for xc in (7300, 27300, 47300, 67300, 87300, 107300, 127300, 147300, 167300, 187300):
        px = snap5(dig_x + xc)
        y_end = snap5(dig_y + 3000)
        top.shapes(met4).insert(pya.Box(px - 600, 0, px + 600, y_end))
        vssd_rects.append(("met4", px - 600, 0, px + 600, 1500))

    gap_x0 = core_x0 + dig_bb.width()
    nw_guard_x = snap5(gap_x0 + 9000) + dx_shift
    ana_guard_x = snap5(gap_x0 + 13500) + dx_shift
    p_ring_y0 = (core_y0 - 4500) + dy_shift
    core_top = snap5(core_y0 + clk_chan_h + max(dig_bb.height(), adc_bb.height() + ana_v_gap + dac_bb.height()))
    n_ring_y1 = (core_top + 8500) + dy_shift

    # Extend vdda (met4) to top edge and vssa (met3) to bottom edge
    top.shapes(met4).insert(pya.Box(nw_guard_x - 300, n_ring_y1, nw_guard_x + 300, h_nm))
    top.shapes(met3).insert(pya.Box(ana_guard_x - 600, 0, ana_guard_x + 600, p_ring_y0))

    add_pin("vccd", "INOUT", "POWER", vccd_rects)
    add_pin("vssd", "INOUT", "GROUND", vssd_rects)
    add_pin("vdda", "INOUT", "POWER", [("met4", nw_guard_x - 300, h_nm - 1500, nw_guard_x + 300, h_nm)])
    add_pin("vssa", "INOUT", "GROUND", [("met3", ana_guard_x - 600, 0, ana_guard_x + 600, 1500)])

    layout.write(out_gds)

    # 4. Write abstract LEF with perimeter-exposed pins and interior OBS
    lef_lines = [
        "VERSION 5.7 ;",
        "BUSBITCHARS \"[]\" ;",
        "DIVIDERCHAR \"/\" ;",
        "",
        "MACRO sky130_sd16_adcdac",
        "  CLASS BLOCK ;",
        "  FOREIGN sky130_sd16_adcdac 0.000 0.000 ;",
        "  ORIGIN 0.000 0.000 ;",
        f"  SIZE {w_um:.3f} BY {h_um:.3f} ;",
        "  SYMMETRY X Y R90 ;",
    ]
    for name, direction, use, rects in macro_pins:
        lef_lines.append(f"  PIN {name}")
        lef_lines.append(f"    DIRECTION {direction} ;")
        lef_lines.append(f"    USE {use} ;")
        if use in ("POWER", "GROUND"):
            lef_lines.append("    SHAPE ABUTMENT ;")
        lef_lines.append("    PORT")
        for lay, x1, y1, x2, y2 in rects:
            lef_lines.append(f"      LAYER {lay} ;")
            lef_lines.append(f"        RECT {x1*0.001:.3f} {y1*0.001:.3f} {x2*0.001:.3f} {y2*0.001:.3f} ;")
        lef_lines.append("    END")
        lef_lines.append(f"  END {name}")

    lef_lines.append("  OBS")
    for lay in ("li1", "met1", "met2", "met5"):
        lef_lines.append(f"    LAYER {lay} ;")
        lef_lines.append(f"      RECT 0.000 0.000 {w_um:.3f} {h_um:.3f} ;")
    # Keep met3/met4 OBS inset by 1.6 um from macro edges so perimeter pin ports stay unobstructed
    for lay in ("met3", "met4"):
        lef_lines.append(f"    LAYER {lay} ;")
        lef_lines.append(f"      RECT 1.600 1.600 {w_um - 1.600:.3f} {h_um - 1.600:.3f} ;")
    lef_lines.append("  END")
    lef_lines.append("END sky130_sd16_adcdac")
    lef_lines.append("")
    lef_lines.append("END LIBRARY")

    with open(out_lef, "w") as f:
        f.write("\n".join(lef_lines) + "\n")

    print(f"Exported macro GDS ({len(macro_pins)} perimeter pins, {w_um:.3f} x {h_um:.3f} um): {out_gds}")
    print(f"Exported macro LEF: {out_lef}")


if __name__ == "__main__":
    main()
