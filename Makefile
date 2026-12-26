SKY130_PDK ?= /home/PDKs/sky130A
MAGIC_RC = $(SKY130_PDK)/libs.tech/magic/sky130A.magicrc
KLAYOUT_DRC = $(SKY130_PDK)/libs.tech/klayout/drc/sky130A_mr.drc

.PHONY: all sim-rtl sim-analog synth pnr def2gds analog-layout pex sim-postlayout assemble drc drc-full macro clean

all: assemble drc macro

sim-rtl:
	iverilog -g2012 -o build/tb_dig.vvp rtl/adc_decim_sinc3.v rtl/dac_dsm2.v rtl/adc_dac_dig_core.v rtl/tb_dig.v
	vvp build/tb_dig.vvp

sim-analog:
	ngspice -b ngspice/tb_analog.spice

synth:
	yosys -s openroad/synth.ys

pnr: synth
	openroad -exit openroad/pnr.tcl

def2gds:
	klayout -b -r klayout/def2gds.py

analog-layout:
	magic -dnull -noconsole -rcfile $(MAGIC_RC) < magic/build_adc_dsm2.tcl
	magic -dnull -noconsole -rcfile $(MAGIC_RC) < magic/build_analog_macros.tcl
	magic -dnull -noconsole -rcfile $(MAGIC_RC) < magic/build_adc_dsm2.tcl
	rm -f *.ext magic/*.ext

pex:
	@for cell in ota_3v3 dac_1b_3v3 adc_dsm2_3v3; do \
		IGNORE=""; [ "$$cell" = "dac_1b_3v3" ] && IGNORE="extresist ignore vssa"; \
		printf "addpath $(CURDIR)/magic\ncd $(CURDIR)/magic\nload $$cell -force\nselect top cell\nexpand\nflatten $${cell}_flat\nload $${cell}_flat\nselect top cell\nextract do local\nextract all\next2sim labels on\next2sim\nextresist tolerance 10\n$$IGNORE\nextresist\next2spice lvs\next2spice cthresh 0.01\next2spice rthresh 1\next2spice extresist on\next2spice -o $(CURDIR)/build/$${cell}_pex.spice\nquit -noprompt\n" | magic -dnull -noconsole -rcfile $(MAGIC_RC); \
		sed -i "s/\.subckt $${cell}_flat /\.subckt $$cell /" $(CURDIR)/build/$${cell}_pex.spice; \
	done
	rm -f *.ext *.sim *.nodes *.res.ext magic/*.ext magic/*.sim magic/*.nodes magic/*.res.ext

sim-postlayout:
	ngspice -b ngspice/tb_ota_postlayout.spice
	ngspice -b ngspice/tb_dac_postlayout.spice
	ngspice -b ngspice/tb_adc_postlayout.spice

assemble:
	klayout -b -r klayout/assemble_chip.py

drc:
	klayout -b -r $(KLAYOUT_DRC) \
		-rd input=$(CURDIR)/build/sky130_sd16_adcdac.gds \
		-rd report=$(CURDIR)/build/klayout_drc_final.lyrdb

drc-full:
	klayout -b -r $(KLAYOUT_DRC) \
		-rd input=$(CURDIR)/build/sky130_sd16_adcdac.gds \
		-rd report=$(CURDIR)/build/klayout_drc_full.lyrdb \
		-rd feol=true -rd beol=true -rd offgrid=true

macro:
	klayout -b -r macro/sky130_sd16_adcdac/scripts/export_macro.py
	klayout -b -r $(KLAYOUT_DRC) \
		-rd input=$(CURDIR)/macro/sky130_sd16_adcdac/gds/sky130_sd16_adcdac.gds \
		-rd report=$(CURDIR)/macro/sky130_sd16_adcdac/macro_drc.lyrdb

clean:
	rm -f *.ext bsim4v5.out build/*.vvp
	rm -rf klayout/__pycache__
