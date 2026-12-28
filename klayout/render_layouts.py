"""Render publication-grade dark-theme layout PNGs for sky130_sd16_adcdac.

Usage:
    klayout -z -r klayout/render_layouts.py
"""
import os
import pya

REPO_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
GDS = os.path.join(REPO_ROOT, "macro", "sky130_sd16_adcdac", "gds", "sky130_sd16_adcdac.gds")
OUT_DIR = os.path.join(REPO_ROOT, "docs", "images")

# (gds_layer, datatype, fill_hex, alpha, border_hex, border_alpha, label)
# Rendered bottom-to-top using QPainterPath OddEvenFill so guard-ring holes stay crisp.
LAYER_STACK = [
    (64, 20, "#1d3557", 0.65, "#3b82f6", 0.80, "nwell"),
    (65, 20, "#16a34a", 0.85, "#4ade80", 0.90, "diff"),
    (65, 44, "#0d9488", 0.82, "#2dd4bf", 0.90, "tap"),
    (66, 20, "#e11d48", 0.90, "#fb7185", 0.95, "poly"),
    (67, 20, "#8b5cf6", 0.55, "#a78bfa", 0.72, "li1"),
    (66, 13, "#f43f5e", 0.55, "#fda4af", 0.90, "res_poly"),
    (68, 20, "#2563eb", 0.82, "#60a5fa", 0.92, "met1"),
    (69, 20, "#c026d3", 0.82, "#e879f9", 0.92, "met2"),
    (70, 20, "#06b6d4", 0.88, "#67e8f9", 0.95, "met3"),
    (89, 44, "#eab308", 0.90, "#fef08a", 0.98, "capm (MiM)"),
    (71, 20, "#f59e0b", 0.88, "#fcd34d", 0.95, "met4"),
    (72, 20, "#f43f5e", 0.90, "#fda4af", 0.98, "met5"),
    (70, 16, "#a5f3fc", 0.95, "#ffffff", 1.00, "met3.pin"),
    (71, 16, "#fef08a", 0.95, "#ffffff", 1.00, "met4.pin"),
]

LEGEND_ITEMS = [
    ("#1d3557", "nwell"),
    ("#16a34a", "diff"),
    ("#0d9488", "tap"),
    ("#e11d48", "poly/res"),
    ("#8b5cf6", "li1"),
    ("#2563eb", "met1"),
    ("#c026d3", "met2"),
    ("#06b6d4", "met3"),
    ("#eab308", "capm (MiM)"),
    ("#f59e0b", "met4"),
    ("#f43f5e", "met5"),
]


def render_view(regions, dbu, out_path, bbox_um, img_w, img_h, title):
    x0, y0, x1, y1 = bbox_um
    pad_l, pad_r, pad_t, pad_b = 28, 28, 48, 66
    avail_w = img_w - pad_l - pad_r
    avail_h = img_h - pad_t - pad_b
    scale = min(avail_w / (x1 - x0), avail_h / (y1 - y0))
    draw_w = (x1 - x0) * scale
    draw_h = (y1 - y0) * scale
    ox = pad_l + (avail_w - draw_w) / 2.0
    oy = pad_t + (avail_h - draw_h) / 2.0

    def tx(x_nm):
        return ox + (x_nm * dbu - x0) * scale

    def ty(y_nm):
        return oy + (y1 - y_nm * dbu) * scale

    img = pya.QImage(img_w, img_h, pya.QImage.Format_ARGB32)
    img.fill(pya.QColor("#0b101b"))
    p = pya.QPainter(img)
    p.setRenderHint(pya.QPainter.Antialiasing, True)
    p.setRenderHint(pya.QPainter.TextAntialiasing, True)

    p.setPen(pya.QPen(pya.QBrush(pya.QColor("#1e293b")), 1))
    p.setBrush(pya.QBrush(pya.QColor("#080c15")))
    p.drawRect(int(ox - 1), int(oy - 1), int(draw_w + 2), int(draw_h + 2))
    p.setClipRect(int(ox), int(oy), int(draw_w) + 1, int(draw_h) + 1)

    clip_reg = pya.Region(pya.Box(int(x0 / dbu) - 100, int(y0 / dbu) - 100, int(x1 / dbu) + 100, int(y1 / dbu) + 100))
    pn0 = pya.QPen()
    pn0.setStyle(pya.Qt.NoPen)

    for gl, dt, fc, fa, bc, ba, _ in LAYER_STACK:
        reg = regions.get((gl, dt))
        if reg is None or reg.is_empty():
            continue
        sub = reg & clip_reg
        if sub.is_empty():
            continue
        fcol = pya.QColor(fc)
        fcol.setAlphaF(fa)
        p.setBrush(pya.QBrush(fcol))
        if gl in (64, 89, 72) or (gl == 66 and dt == 13) or (x1 - x0) < 260:
            bcol = pya.QColor(bc)
            bcol.setAlphaF(ba * 0.70)
            p.setPen(pya.QPen(pya.QBrush(bcol), 0.7))
        else:
            p.setPen(pn0)

        for poly in sub.each():
            if poly.is_box():
                b = poly.bbox()
                rx1, rx2 = tx(b.left), tx(b.right)
                ry1, ry2 = ty(b.top), ty(b.bottom)
                p.drawRect(int(round(rx1)), int(round(ry1)), max(1, int(round(rx2 - rx1))), max(1, int(round(ry2 - ry1))))
            elif poly.holes() == 0:
                pts = [pya.QPoint(int(round(tx(pt.x))), int(round(ty(pt.y)))) for pt in poly.each_point_hull()]
                p.drawPolygon(pya.QPolygon(pts))
            else:
                path = pya.QPainterPath()
                path.setFillRule(pya.Qt.OddEvenFill)
                pts = [pya.QPointF(tx(pt.x), ty(pt.y)) for pt in poly.each_point_hull()]
                path.addPolygon(pya.QPolygonF(pts))
                path.closeSubpath()
                for h_idx in range(poly.holes()):
                    hpts = [pya.QPointF(tx(pt.x), ty(pt.y)) for pt in poly.each_point_hole(h_idx)]
                    path.addPolygon(pya.QPolygonF(hpts))
                    path.closeSubpath()
                p.drawPath(path)

    p.setClipping(False)

    f_title = pya.QFont("DejaVu Sans", 13)
    f_title.setBold(True)
    p.setFont(f_title)
    p.setPen(pya.QColor("#f1f5f9"))
    p.drawText(int(pad_l), 30, title)

    bar_um = 50.0 if (x1 - x0) > 280 else 25.0
    bar_px = bar_um * scale
    bx2 = ox + draw_w
    bx1 = bx2 - bar_px
    by = 28
    p.setPen(pya.QPen(pya.QBrush(pya.QColor("#cbd5e1")), 2))
    p.drawLine(int(bx1), by, int(bx2), by)
    p.drawLine(int(bx1), by - 5, int(bx1), by + 5)
    p.drawLine(int(bx2), by - 5, int(bx2), by + 5)
    f_sm = pya.QFont("DejaVu Sans", 9)
    f_sm.setBold(True)
    p.setFont(f_sm)
    p.drawText(int((bx1 + bx2) / 2 - 18), by - 8, f"{int(bar_um)} um")

    lx = pad_l
    ly = img_h - 32
    p.setPen(pya.QPen(pya.QBrush(pya.QColor("#334155")), 1))
    p.setBrush(pya.QBrush(pya.QColor("#111827")))
    p.drawRoundedRect(int(pad_l), int(ly - 14), int(img_w - pad_l - pad_r), 34, 6, 6)
    p.setFont(pya.QFont("DejaVu Sans", 9))
    step = (img_w - pad_l - pad_r - 24) / len(LEGEND_ITEMS)
    for i, (col, name) in enumerate(LEGEND_ITEMS):
        ix = lx + 16 + i * step
        p.setPen(pya.QPen(pya.QBrush(pya.QColor("#94a3b8")), 0.6))
        p.setBrush(pya.QBrush(pya.QColor(col)))
        p.drawRect(int(ix), int(ly - 4), 16, 12)
        p.setPen(pya.QColor("#e2e8f0"))
        p.drawText(int(ix + 22), int(ly + 6), name)

    p.end()
    img.save(out_path)
    print(f"Saved {out_path} ({img_w}x{img_h})")


def main():
    layout = pya.Layout()
    layout.read(GDS)
    top = layout.top_cell()
    dbu = layout.dbu
    bb = top.bbox()
    w_um = bb.width() * dbu
    h_um = bb.height() * dbu

    regions = {}
    for gl, dt, *_ in LAYER_STACK:
        li = layout.find_layer(gl, dt)
        if li is not None:
            regions[(gl, dt)] = pya.Region(top.begin_shapes_rec(li)).merged()

    render_view(
        regions,
        dbu,
        os.path.join(OUT_DIR, "macro_layout.png"),
        (-6.0, -6.0, w_um + 6.0, h_um + 6.0),
        1800,
        960,
        f"sky130_sd16_adcdac — Full Macro Layout ({w_um:.2f} x {h_um:.2f} um, 0 Full-DRC, 10/10 LVS)",
    )
    render_view(
        regions,
        dbu,
        os.path.join(OUT_DIR, "analog_moat_zoom.png"),
        (185.0, -4.0, w_um + 3.6, h_um + 4.0),
        1600,
        1220,
        "Analog Domain, Guard Rings & 18 um Isolation Moat (dac_1b_3v3 + adc_dsm2_3v3)",
    )


if __name__ == "__main__":
    main()
