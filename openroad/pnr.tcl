# OpenROAD P&R for adc_dac_dig_core (sky130hd, 160 MHz, minimum die area)
set pdk_dir "/home/PDKs/sky130A/libs.ref/sky130_fd_sc_hd"
set build_dir "/home/dishan0701/ADC_DAC/build"

read_lef "$pdk_dir/techlef/sky130_fd_sc_hd__nom.tlef"
read_lef "$pdk_dir/lef/sky130_fd_sc_hd.lef"
read_liberty "$pdk_dir/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"

read_verilog "$build_dir/adc_dac_dig_core_synth.v"
link_design adc_dac_dig_core
read_sdc "/home/dishan0701/ADC_DAC/openroad/constraints.sdc"

# Compact floorplan matched to analog height (~105 um) for minimum combo die area
initialize_floorplan -utilization 76 -aspect_ratio 0.55 -core_space 2.0 -site unithd
make_tracks

# Place pins on metal2/metal3
place_pins -hor_layers met3 -ver_layers met2

# Tapcells and endcaps
tapcell -distance 14 -tapcell_master "sky130_fd_sc_hd__tapvpwrvgnd_1" -endcap_master "sky130_fd_sc_hd__decap_3"

# Power distribution network (VPWR / VGND)
add_global_connection -net VPWR -pin_pattern {^VPWR$} -power
add_global_connection -net VPWR -pin_pattern {^VPB$} -power
add_global_connection -net VGND -pin_pattern {^VGND$} -ground
add_global_connection -net VGND -pin_pattern {^VNB$} -ground
global_connect

set_voltage_domain -name CORE -power VPWR -ground VGND
define_pdn_grid -name core_grid -voltage_domains {CORE}
add_pdn_stripe -grid core_grid -layer met1 -width 0.48 -followpins
add_pdn_stripe -grid core_grid -layer met4 -width 1.2 -pitch 20.0 -offset 5.0
add_pdn_connect -grid core_grid -layers {met1 met4}
pdngen

# Wire RC for timing-driven placement & CTS
set_wire_rc -signal -layer met2
set_wire_rc -clock -layer met3

# Placement
global_placement -density 0.75 -timing_driven
detailed_placement
optimize_mirroring

# Clock Tree Synthesis @ 160 MHz
clock_tree_synthesis -root_buf sky130_fd_sc_hd__clkbuf_4 -buf_list {sky130_fd_sc_hd__clkbuf_1 sky130_fd_sc_hd__clkbuf_2 sky130_fd_sc_hd__clkbuf_4 sky130_fd_sc_hd__clkbuf_8}
repair_clock_nets
set_propagated_clock [all_clocks]

# Post-CTS timing repair
estimate_parasitics -placement
repair_timing -setup -hold -setup_margin 0.55

detailed_placement
check_placement -verbose

# Routing
set_routing_layers -signal met1-met5 -clock met2-met5
global_route -congestion_iterations 50
estimate_parasitics -global_routing
repair_timing -setup -setup_margin 0.2
detailed_placement
global_route -congestion_iterations 50
detailed_route -output_drc "$build_dir/dig_route_drc.rpt"

# Filler cells
filler_placement {sky130_fd_sc_hd__fill_1 sky130_fd_sc_hd__fill_2 sky130_fd_sc_hd__fill_4 sky130_fd_sc_hd__fill_8}

# Final parasitic extraction & STA
estimate_parasitics -global_routing
puts "=== FINAL TIMING (160 MHz, 6.25 ns) ==="
report_checks -path_delay min_max -format full_clock_expanded -fields {slew cap input_pins nets}
report_wns
report_tns
puts "=== DESIGN AREA & POWER ==="
report_design_area
report_power

write_def "$build_dir/adc_dac_dig_core.def"
write_verilog "$build_dir/adc_dac_dig_core_pnr.v"
write_sdf "$build_dir/adc_dac_dig_core.sdf"
exit
