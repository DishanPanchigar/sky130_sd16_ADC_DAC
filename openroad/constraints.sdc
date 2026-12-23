create_clock -name clk -period 6.25 [get_ports clk]
set_clock_uncertainty 0.15 [get_clocks clk]
set_clock_transition 0.1 [get_clocks clk]

set_input_delay 1.0 -clock clk [get_ports {rst_n adc_en dac_en adc_bs dac_data*}]
set_output_delay 1.0 -clock clk [all_outputs]
set_load 0.02 [all_outputs]
