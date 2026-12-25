"""Convert OpenROAD DEF + SKY130A standard-cell GDS to signoff-clean GDSII via KLayout.

Preserves exact 1 nm / 5 nm DEF coordinates (avoiding Magic's 10 nm lambda snap that
triggers m3.4/via2.5/li.3/npc.1 violations under full feol/beol/offgrid DRC).
"""
import os
import sys
import pya


def main():
    pdk_root = os.environ.get("SKY130_PDK", "/home/PDKs/sky130A")
    repo_root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    build_dir = os.path.join(repo_root, "build")

    def_path = os.path.join(build_dir, "adc_dac_dig_core.def")
    out_gds = os.path.join(build_dir, "adc_dac_dig_core.gds")
    tlef = os.path.join(pdk_root, "libs.ref/sky130_fd_sc_hd/techlef/sky130_fd_sc_hd__nom.tlef")
    sc_lef = os.path.join(pdk_root, "libs.ref/sky130_fd_sc_hd/lef/sky130_fd_sc_hd.lef")
    sc_gds = os.path.join(pdk_root, "libs.ref/sky130_fd_sc_hd/gds/sky130_fd_sc_hd.gds")
    map_file = os.path.join(pdk_root, "libs.tech/klayout/tech/sky130A.map")

    for p in (def_path, tlef, sc_lef, sc_gds, map_file):
        if not os.path.exists(p):
            print(f"ERROR: Missing input file: {p}", file=sys.stderr)
            sys.exit(1)

    opt = pya.LoadLayoutOptions()
    opt.lefdef_config.read_lef_with_def = False
    opt.lefdef_config.lef_files = [tlef, sc_lef]
    opt.lefdef_config.map_file = map_file
    opt.lefdef_config.dbu = 0.001
    opt.lefdef_config.produce_net_names = True
    opt.lefdef_config.produce_pin_names = True
    opt.lefdef_config.produce_cell_outlines = False
    opt.lefdef_config.produce_placement_blockages = False
    opt.lefdef_config.produce_obstructions = False
    opt.lefdef_config.produce_regions = False
    opt.lefdef_config.produce_via_geometry = True
    opt.lefdef_config.produce_pins = True
    opt.lefdef_config.produce_lef_pins = True
    opt.lefdef_config.produce_fills = True
    opt.lefdef_config.produce_routing = True
    opt.lefdef_config.produce_special_routing = True
    opt.lefdef_config.produce_labels = True
    opt.lefdef_config.macro_resolution_mode = 2
    opt.lefdef_config.macro_layout_files = [sc_gds]

    layout = pya.Layout()
    layout.dbu = 0.001
    layout.read(def_path, opt)

    top = layout.top_cell()
    for tc in list(layout.top_cells()):
        if tc.cell_index() != top.cell_index():
            layout.delete_cell(tc.cell_index())
    layout.cleanup()
    bb = top.bbox()
    layout.write(out_gds)
    print(
        f"Wrote {out_gds}: cell={top.name}, cells={layout.cells()}, "
        f"bbox=({bb.left},{bb.bottom};{bb.right},{bb.top}) "
        f"({bb.width()*0.001:.2f} x {bb.height()*0.001:.2f} um)"
    )


if __name__ == "__main__":
    main()
