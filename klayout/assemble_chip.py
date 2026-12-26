import re
import pya


def parse_def_pins(def_path, pin_names):
    """Parse exact (x_nm, y_nm, layer) for requested pins from OpenROAD DEF."""
    with open(def_path) as f:
        text = f.read()

    m_units = re.search(r"UNITS\s+DISTANCE\s+MICRONS\s+(\d+)", text)
    dbu_per_um = int(m_units.group(1)) if m_units else 1000
    scale_to_nm = 1000.0 / dbu_per_um

    pins = {}
    for pname in pin_names:
        pat = (
            rf"-\s+{re.escape(pname)}\s+\+\s+NET\b.*?LAYER\s+(\S+)\s+"
            rf"\(\s*(-?\d+)\s+(-?\d+)\s*\)\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)"
            rf".*?PLACED\s+\(\s*(-?\d+)\s+(-?\d+)\s*\)"
        )
        m = re.search(pat, text, re.DOTALL)
        if m:
            layer = m.group(1)
            cx = int(round((int(m.group(6)) + (int(m.group(2)) + int(m.group(4))) / 2.0) * scale_to_nm))
            cy = int(round((int(m.group(7)) + (int(m.group(3)) + int(m.group(5))) / 2.0) * scale_to_nm))
            pins[pname] = (cx, cy, layer)
    return pins


def snap5(val):
    """Snap nanometer coordinate to SKY130 5 nm manufacturing grid."""
    return int(round(val / 5.0)) * 5


def main():
    layout = pya.Layout()
    layout.dbu = 0.001  # 1 nm database unit
    top = layout.create_cell("sky130_sd16_adcdac")

    def load_gds_top(path):
        l_in = pya.Layout()
        l_in.read(path)
        src_top = l_in.top_cell()
        dst_cell = layout.create_cell(src_top.name)
        dst_cell.copy_tree(src_top)
        return dst_cell, dst_cell.bbox()

    dig_cell, dig_bb = load_gds_top("/home/dishan0701/ADC_DAC/build/adc_dac_dig_core.gds")
    adc_cell, adc_bb = load_gds_top("/home/dishan0701/ADC_DAC/build/adc_dsm2_3v3.gds")
    dac_cell, dac_bb = load_gds_top("/home/dishan0701/ADC_DAC/build/dac_1b_3v3.gds")

    # -----------------------------------------------------------------------
    # Floorplan with Noise Isolation:
    # - Outer double guard ring margin around the entire die (12 um each side)
    # - 18 um mixed-signal isolation gap between 1.8V digital & 3.3V analog
    #   housing a 3-stripe guard barrier (digital p+ | nwell/n+ | analog p+)
    # - 10 um bottom routing channel below ADC so 160 MHz clk routes outside
    #   the sensitive analog core before entering clk_1v8
    # -----------------------------------------------------------------------
    outer_margin = 12000
    iso_gap = 18000
    clk_chan_h = 10000
    ana_v_gap = 6000

    core_x0 = outer_margin
    core_y0 = outer_margin

    # Place digital core at left, vertically centered or aligned above clk channel
    dig_x = snap5(core_x0 - dig_bb.left)
    dig_y = snap5(core_y0 + clk_chan_h - dig_bb.bottom)
    top.insert(pya.CellInstArray(dig_cell.cell_index(), pya.Trans(pya.Point(dig_x, dig_y))))

    # Analog X starts after digital core + 18 um mixed-signal isolation moat
    analog_x = snap5(core_x0 + dig_bb.width() + iso_gap)

    # Place ADC analog macro above the 10 um bottom clock routing channel
    adc_x = snap5(analog_x - adc_bb.left)
    adc_y = snap5(core_y0 + clk_chan_h - adc_bb.bottom)
    top.insert(pya.CellInstArray(adc_cell.cell_index(), pya.Trans(pya.Point(adc_x, adc_y))))

    # Place DAC analog macro above ADC macro with 6 um gap
    dac_x = snap5(analog_x - dac_bb.left)
    dac_y = snap5(core_y0 + clk_chan_h + adc_bb.height() + ana_v_gap - dac_bb.bottom)
    top.insert(pya.CellInstArray(dac_cell.cell_index(), pya.Trans(pya.Point(dac_x, dac_y))))

    # -----------------------------------------------------------------------
    # Layers
    # -----------------------------------------------------------------------
    nwell = layout.layer(64, 20)
    tap = layout.layer(65, 44)
    licon = layout.layer(66, 44)
    li1 = layout.layer(67, 20)
    mcon = layout.layer(67, 44)
    met1 = layout.layer(68, 20)
    via1 = layout.layer(68, 44)
    met2 = layout.layer(69, 20)
    via2 = layout.layer(69, 44)
    met3 = layout.layer(70, 20)
    via3 = layout.layer(70, 44)
    met4 = layout.layer(71, 20)
    via4 = layout.layer(71, 44)
    met5 = layout.layer(72, 20)
    nsdm = layout.layer(93, 44)
    psdm = layout.layer(94, 20)

    # -----------------------------------------------------------------------
    # DRC-clean Guard Ring & Isolation Stripe Generators
    # -----------------------------------------------------------------------
    def add_guard_segment(x0, y0, x1, y1, kind="ptap", add_contacts=True):
        """Draw a thick (1.5 um tap/met1, 2.6 um nwell) guard-ring segment with 3 contact rows."""
        x0, y0, x1, y1 = snap5(min(x0, x1)), snap5(min(y0, y1)), snap5(max(x0, x1)), snap5(max(y0, y1))
        hw_tap, hw_sdm, hw_nw = 750, 900, 1300
        top.shapes(tap).insert(pya.Box(x0 - hw_tap, y0 - hw_tap, x1 + hw_tap, y1 + hw_tap))
        top.shapes(li1).insert(pya.Box(x0 - hw_tap, y0 - hw_tap, x1 + hw_tap, y1 + hw_tap))
        top.shapes(met1).insert(pya.Box(x0 - hw_tap, y0 - hw_tap, x1 + hw_tap, y1 + hw_tap))
        if kind == "ptap":
            top.shapes(psdm).insert(pya.Box(x0 - hw_sdm, y0 - hw_sdm, x1 + hw_sdm, y1 + hw_sdm))
        else:
            top.shapes(nsdm).insert(pya.Box(x0 - hw_sdm, y0 - hw_sdm, x1 + hw_sdm, y1 + hw_sdm))
            top.shapes(nwell).insert(pya.Box(x0 - hw_nw, y0 - hw_nw, x1 + hw_nw, y1 + hw_nw))

        if not add_contacts:
            return
        pitch = 500
        offsets = (-450, 0, 450)
        if (x1 - x0) >= (y1 - y0):
            yc = snap5((y0 + y1) // 2)
            x = x0
            while x <= x1:
                for dy in offsets:
                    top.shapes(licon).insert(pya.Box(x - 85, yc + dy - 85, x + 85, yc + dy + 85))
                    top.shapes(mcon).insert(pya.Box(x - 85, yc + dy - 85, x + 85, yc + dy + 85))
                x += pitch
        else:
            xc = snap5((x0 + x1) // 2)
            y = y0
            while y <= y1:
                for dx in offsets:
                    top.shapes(licon).insert(pya.Box(xc + dx - 85, y - 85, xc + dx + 85, y + 85))
                    top.shapes(mcon).insert(pya.Box(xc + dx - 85, y - 85, xc + dx + 85, y + 85))
                y += pitch

    def add_guard_ring(x0, y0, x1, y1, kind="ptap"):
        """Draw a closed rectangular guard ring on centerline [x0..x1] x [y0..y1]."""
        x0, y0, x1, y1 = snap5(x0), snap5(y0), snap5(x1), snap5(y1)
        add_guard_segment(x0, y0, x1, y0, kind=kind, add_contacts=True)
        add_guard_segment(x0, y1, x1, y1, kind=kind, add_contacts=True)
        add_guard_segment(x0, y0 + 1000, x0, y1 - 1000, kind=kind, add_contacts=True)
        add_guard_segment(x1, y0 + 1000, x1, y1 - 1000, kind=kind, add_contacts=True)
        # Fill corner diffusion/well/metal continuity without overlapping corner contacts
        add_guard_segment(x0, y0, x0, y0 + 1000, kind=kind, add_contacts=False)
        add_guard_segment(x0, y1 - 1000, x0, y1, kind=kind, add_contacts=False)
        add_guard_segment(x1, y0, x1, y0 + 1000, kind=kind, add_contacts=False)
        add_guard_segment(x1, y1 - 1000, x1, y1, kind=kind, add_contacts=False)

    # Compute core bounding box covering digital + analog + routing channels
    core_right = snap5(analog_x + max(adc_bb.width(), dac_bb.width()))
    core_top = snap5(core_y0 + clk_chan_h + max(dig_bb.height(), adc_bb.height() + ana_v_gap + dac_bb.height()))

    # 1. Outer double guard ring around the entire chip perimeter:
    #    - Inner p+ substrate tap ring (4.5 um outside core)
    #    - Outer nwell + n+ tap ring (8.5 um outside core)
    p_ring_x0, p_ring_y0 = core_x0 - 4500, core_y0 - 4500
    p_ring_x1, p_ring_y1 = core_right + 4500, core_top + 4500
    n_ring_x0, n_ring_y0 = core_x0 - 8500, core_y0 - 8500
    n_ring_x1, n_ring_y1 = core_right + 8500, core_top + 8500
    add_guard_ring(p_ring_x0, p_ring_y0, p_ring_x1, p_ring_y1, kind="ptap")
    add_guard_ring(n_ring_x0, n_ring_y0, n_ring_x1, n_ring_y1, kind="ntap")

    # 2. 3-stripe mixed-signal substrate isolation moat in the 18 um gap between digital & analog:
    #    - Digital-side p+ substrate collector
    #    - Center nwell + n+ reverse-biased PN barrier
    #    - Analog-side p+ substrate collector (tied to analog vssa)
    gap_x0 = core_x0 + dig_bb.width()
    dig_guard_x = snap5(gap_x0 + 4500)
    nw_guard_x = snap5(gap_x0 + 9000)
    ana_guard_x = snap5(gap_x0 + 13500)
    moat_y0 = snap5(p_ring_y0 + 2500)
    moat_y1 = snap5(p_ring_y1 - 2500)
    add_guard_segment(dig_guard_x, moat_y0, dig_guard_x, moat_y1, kind="ptap")
    add_guard_segment(nw_guard_x, moat_y0, nw_guard_x, moat_y1, kind="ntap")
    add_guard_segment(ana_guard_x, moat_y0, ana_guard_x, moat_y1, kind="ptap")

    # Tie the analog-side p+ guard stripe and outer p+ ring up to met3 (analog vssa)
    # via a clean met1->via1->met2->via2->met3 stack at the bottom-right corner of the moat
    def drop_via_stack(x, y, from_layer, to_layer):
        """Drop DRC-safe via stack between met1/met2/met3/met4/met5 on 5 nm grid."""
        x, y = snap5(x), snap5(y)
        order = ["met1", "met2", "met3", "met4", "met5"]
        i0, i1 = order.index(from_layer), order.index(to_layer)
        if i0 > i1:
            i0, i1 = i1, i0
        if i0 <= 0 < i1:  # via1 (150x150) + met1/met2 pads
            top.shapes(met1).insert(pya.Box(x - 200, y - 200, x + 200, y + 200))
            top.shapes(via1).insert(pya.Box(x - 75, y - 75, x + 75, y + 75))
            top.shapes(met2).insert(pya.Box(x - 200, y - 200, x + 200, y + 200))
        if i0 <= 1 < i1:  # via2 (200x200) + met2/met3 pads
            top.shapes(met2).insert(pya.Box(x - 200, y - 200, x + 200, y + 200))
            top.shapes(via2).insert(pya.Box(x - 100, y - 100, x + 100, y + 100))
            top.shapes(met3).insert(pya.Box(x - 300, y - 300, x + 300, y + 300))
        if i0 <= 2 < i1:  # via3 (200x200) + met3/met4 pads
            top.shapes(met3).insert(pya.Box(x - 300, y - 300, x + 300, y + 300))
            top.shapes(via3).insert(pya.Box(x - 100, y - 100, x + 100, y + 100))
            pad4 = 600 if i1 >= 4 else 300
            top.shapes(met4).insert(pya.Box(x - pad4, y - pad4, x + pad4, y + pad4))
        if i0 <= 3 < i1:  # via4 (800x800) + met4/met5 pads
            top.shapes(met4).insert(pya.Box(x - 600, y - 600, x + 600, y + 600))
            top.shapes(via4).insert(pya.Box(x - 400, y - 400, x + 400, y + 400))
            top.shapes(met5).insert(pya.Box(x - 800, y - 800, x + 800, y + 800))

    # -----------------------------------------------------------------------
    # Inter-block routing with noise isolation:
    # - Keep 160 MHz clk in the bottom channel OUTSIDE adc_dsm2_3v3, entering
    #   only vertically at x = adc_x + 103100 into clk_1v8
    # - Route adc_bs on the far right edge (x = adc_x + 109300), clear of
    #   left-side analog inputs (vin/vcm/vrefp/vrefn) and OTAs
    # - Add coplanar met5 vssa guard shields flanking clk/adc_bs/dac_bs
    # -----------------------------------------------------------------------
    def route_m5_path(pts, l_start, l_end, w=1600):
        pts = [(snap5(x), snap5(y)) for x, y in pts]
        hw = snap5(w // 2)
        drop_via_stack(pts[0][0], pts[0][1], l_start, "met5")
        drop_via_stack(pts[-1][0], pts[-1][1], l_end, "met5")
        for (x1, y1), (x2, y2) in zip(pts[:-1], pts[1:]):
            top.shapes(met5).insert(pya.Box(min(x1, x2) - hw, min(y1, y2) - hw, max(x1, x2) + hw, max(y1, y2) + hw))

    dig_pins = parse_def_pins("/home/dishan0701/ADC_DAC/build/adc_dac_dig_core.def", ["clk", "adc_bs", "dac_bs"])

    def step_dig_pin_up_m2(x, y, pin_layer):
        """Step a top-edge dig_core met2 pin straight up on 140 nm met2 clear of internal met3."""
        x, y = snap5(x), snap5(y)
        via_y = snap5(dig_y + dig_bb.height() + 800)
        if pin_layer == "met2":
            top.shapes(met2).insert(pya.Box(x - 70, y - 100, x + 70, via_y + 200))
        return x, via_y

    # 1. Connect digital dac_bs -> DAC dac_bs_1v8 (local (600, 8800) nm on met3)
    if "dac_bs" in dig_pins:
        dx, dy, dl = dig_pins["dac_bs"]
        dig_dac_x, dig_dac_y = step_dig_pin_up_m2(dig_x + dx, dig_y + dy, dl)
        ana_dac_x, ana_dac_y = dac_x + 600, dac_y + 8800
        route_m5_path([(dig_dac_x, dig_dac_y), (dig_dac_x, ana_dac_y), (ana_dac_x, ana_dac_y)], dl, "met3")
        print(f"  Connected dac_bs: dig({dig_dac_x},{dig_dac_y},{dl}) -> dac({ana_dac_x},{ana_dac_y},met3)")

    # 2. Connect ADC adc_bs_1v8 (local ((109300+16800), 26500) nm on met3) -> digital adc_bs
    #    Step adc_bs_1v8 right +500 nm on met3 so met4 pad clears internal phi2_y1b!
    ADC_DX = 16800  # shift for widened W2_cc16_rz0.5 ota_3v3 (2x 26.4 um)
    if "adc_bs" in dig_pins:
        ax, ay, al = dig_pins["adc_bs"]
        dig_adc_x, dig_adc_y = step_dig_pin_up_m2(dig_x + ax, dig_y + ay, al)
        ana_adc_port_x, ana_adc_y = adc_x + 109300 + ADC_DX, adc_y + 26500
        ana_adc_x = adc_x + 109800 + ADC_DX
        top.shapes(met3).insert(pya.Box(ana_adc_port_x - 200, ana_adc_y - 250, ana_adc_x + 250, ana_adc_y + 250))
        adc_bs_bus_y = snap5(max(dig_y + dig_bb.height() + 7840, dac_y + 8800 + 4800))
        route_m5_path(
            [(dig_adc_x, dig_adc_y), (dig_adc_x, adc_bs_bus_y), (ana_adc_x, adc_bs_bus_y), (ana_adc_x, ana_adc_y)],
            al,
            "met3",
        )
        print(f"  Connected adc_bs: adc({ana_adc_x},{ana_adc_y},met3) -> bus(y={adc_bs_bus_y}) -> dig({dig_adc_x},{dig_adc_y},{al})")

    # 3. Connect digital clk -> ADC clk_1v8 (local ((103100+16800), 9600) nm on met3)
    #    Step clk_1v8 on met3 (+500, +1600) so met4 pad clears internal vssa met4!
    if "clk" in dig_pins:
        cx, cy, cl = dig_pins["clk"]
        dig_clk_x, dig_clk_y = step_dig_pin_up_m2(dig_x + cx, dig_y + cy, cl)
        ana_clk_port_x, ana_clk_port_y = adc_x + 103100 + ADC_DX, adc_y + 9600
        ana_clk_x, ana_clk_y = adc_x + 103600 + ADC_DX, adc_y + 11200
        top.shapes(met3).insert(pya.Box(ana_clk_port_x - 150, ana_clk_port_y - 150, ana_clk_port_x + 150, ana_clk_y + 300))
        top.shapes(met3).insert(pya.Box(ana_clk_port_x - 150, ana_clk_y - 300, ana_clk_x + 300, ana_clk_y + 300))
        chan_y = snap5(core_y0 + 5000)
        route_m5_path([(dig_clk_x, dig_clk_y), (dig_clk_x, chan_y), (ana_clk_x, chan_y), (ana_clk_x, ana_clk_y)], cl, "met3")
        # Coplanar met5 ground shield parallel to clk horizontal run in bottom channel (tied to analog vssa)
        shield_y = snap5(chan_y + 3200)
        shield_x0 = snap5(ana_guard_x)
        shield_x1 = snap5(ana_clk_x - 3200)
        top.shapes(met5).insert(pya.Box(shield_x0, shield_y - 800, shield_x1, shield_y + 800))
        drop_via_stack(shield_x0, shield_y, "met1", "met5")
        print(f"  Connected clk: dig({dig_clk_x},{dig_clk_y},{cl}) -> chan(y={chan_y}) -> adc({ana_clk_x},{ana_clk_y},met3)")

    # 4. Tie analog vssa rails of ADC & DAC + analog p+ guard stripe + outer p+ ring on met3
    adc_vssa_y = adc_y + 600
    dac_vssa_y = dac_y + 600
    drop_via_stack(ana_guard_x, adc_vssa_y, "met1", "met3")
    drop_via_stack(ana_guard_x, dac_vssa_y, "met1", "met3")
    top.shapes(met3).insert(pya.Box(ana_guard_x - 600, adc_vssa_y - 600, ana_guard_x + 600, dac_vssa_y + 600))
    top.shapes(met3).insert(pya.Box(ana_guard_x - 600, adc_vssa_y - 600, adc_x, adc_vssa_y + 600))
    top.shapes(met3).insert(pya.Box(ana_guard_x - 600, dac_vssa_y - 600, dac_x, dac_vssa_y + 600))
    # Connect analog p+ guard stripe to outer p+ ring at bottom
    drop_via_stack(ana_guard_x, p_ring_y0, "met1", "met3")
    top.shapes(met3).insert(pya.Box(ana_guard_x - 600, p_ring_y0 - 600, ana_guard_x + 600, adc_vssa_y + 600))

    # 5. Tie center nwell isolation stripe & outer nwell ring to analog vdda on met4,
    #    and bridge horizontally to adc_dsm2_3v3 on met5 (flying over met3 vssa & met4 analog buses)
    adc_vdda_y = snap5(adc_y + 76000)
    dac_vdda_y = snap5(dac_y + 53000)
    drop_via_stack(nw_guard_x, n_ring_y1, "met1", "met4")
    drop_via_stack(nw_guard_x, dac_vdda_y, "met1", "met4")
    drop_via_stack(nw_guard_x, adc_vdda_y, "met1", "met5")
    drop_via_stack(adc_x, adc_vdda_y, "met3", "met5")
    drop_via_stack(dac_x, dac_vdda_y, "met3", "met4")
    top.shapes(met4).insert(pya.Box(nw_guard_x - 300, adc_vdda_y - 300, nw_guard_x + 300, n_ring_y1 + 300))
    top.shapes(met5).insert(pya.Box(nw_guard_x - 800, adc_vdda_y - 800, adc_x + 800, adc_vdda_y + 800))
    top.shapes(met4).insert(pya.Box(nw_guard_x - 300, dac_vdda_y - 300, dac_x + 300, dac_vdda_y + 300))

    # 6. Connect digital VPWR (1.8V vccd) to ADC (adc_x+105000+ADC_DX, adc_y+34400) and DAC (dac_x+600, dac_y+17800)
    #    Use met5 half-width 800 (1.60 um width) to satisfy SKY130A m5.1 minimum width!
    vpwr_x = snap5(dig_x + 177300)
    vpwr_y = snap5(dig_y + 100000)
    moat_vccd_x = snap5(dac_x - 3000)
    drop_via_stack(vpwr_x, vpwr_y, "met4", "met5")
    top.shapes(met5).insert(pya.Box(vpwr_x - 800, vpwr_y - 800, moat_vccd_x + 800, vpwr_y + 800))
    # Branch A: DAC vccd (jumps under met5 adc_bs/dac_bs via met4)
    dac_vccd_x, dac_vccd_y = snap5(dac_x + 600), snap5(dac_y + 17800)
    drop_via_stack(moat_vccd_x, vpwr_y, "met4", "met5")
    top.shapes(met4).insert(pya.Box(moat_vccd_x - 400, min(vpwr_y, dac_vccd_y) - 400, moat_vccd_x + 400, max(vpwr_y, dac_vccd_y) + 400))
    drop_via_stack(moat_vccd_x, dac_vccd_y, "met3", "met4")
    top.shapes(met3).insert(pya.Box(moat_vccd_x - 400, dac_vccd_y - 400, dac_vccd_x + 400, dac_vccd_y + 400))
    # Branch B: ADC vccd on met5 (y = adc_y + 99500, clear of adc top@96450, adc_vdda@76000, and adc_bs!)
    adc_vccd_x, adc_vccd_y = snap5(adc_x + 105000 + ADC_DX), snap5(adc_y + 34400)
    adc_vccd_bus_y = snap5(adc_y + 99500)
    top.shapes(met5).insert(pya.Box(moat_vccd_x - 800, min(vpwr_y, adc_vccd_bus_y) - 800, moat_vccd_x + 800, max(vpwr_y, adc_vccd_bus_y) + 800))
    top.shapes(met5).insert(pya.Box(moat_vccd_x - 800, adc_vccd_bus_y - 800, adc_vccd_x + 800, adc_vccd_bus_y + 800))
    top.shapes(met5).insert(pya.Box(adc_vccd_x - 800, min(adc_vccd_bus_y, adc_vccd_y) - 800, adc_vccd_x + 800, max(adc_vccd_bus_y, adc_vccd_y) + 800))
    drop_via_stack(adc_vccd_x, adc_vccd_y, "met3", "met5")
    print(f"  Connected vccd: dig({vpwr_x},{vpwr_y},met4) -> dac({dac_vccd_x},{dac_vccd_y},met3) & adc({adc_vccd_x},{adc_vccd_y},met3)")

    # Compute minimum die bounding box
    top_bb = top.bbox()
    w_um = top_bb.width() * layout.dbu
    h_um = top_bb.height() * layout.dbu
    area_um2 = w_um * h_um

    print(f"=== KLayout Top-Level Assembly: sky130_sd16_adcdac ===")
    print(f"  Digital Core : {dig_bb.width()*0.001:.2f} um x {dig_bb.height()*0.001:.2f} um")
    print(f"  ADC Analog   : {adc_bb.width()*0.001:.2f} um x {adc_bb.height()*0.001:.2f} um")
    print(f"  DAC Analog   : {dac_bb.width()*0.001:.2f} um x {dac_bb.height()*0.001:.2f} um")
    print(f"  Combo Die    : {w_um:.2f} um x {h_um:.2f} um ({area_um2:.1f} um^2 = {area_um2/1e6:.5f} mm^2)")

    out_gds = "/home/dishan0701/ADC_DAC/build/sky130_sd16_adcdac.gds"
    layout.write(out_gds)
    print(f"  Wrote {out_gds}")


if __name__ == "__main__":
    main()
