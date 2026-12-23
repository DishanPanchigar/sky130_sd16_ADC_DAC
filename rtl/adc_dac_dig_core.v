// Top-level 1.8V Digital Core for 16-bit Sigma-Delta ADC + DAC Combo (160 MHz)
// Designed for OpenROAD sky130hd synthesis & P&R with minimum die area.

module adc_dac_dig_core (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        adc_en,
    input  wire        dac_en,
    // Analog interface (via 3.3V <-> 1.8V level shifters)
    input  wire        adc_bs,
    output wire        dac_bs,
    // Digital 16-bit parallel data interface
    input  wire [15:0] dac_data,
    output wire [15:0] adc_data,
    output wire        adc_valid
);

    adc_decim_sinc3 u_adc_decim (
        .clk       (clk),
        .rst_n     (rst_n),
        .en        (adc_en),
        .adc_bs    (adc_bs),
        .adc_data  (adc_data),
        .adc_valid (adc_valid)
    );

    dac_dsm2 u_dac_dsm (
        .clk      (clk),
        .rst_n    (rst_n),
        .en       (dac_en),
        .dac_data (dac_data),
        .dac_bs   (dac_bs)
    );

endmodule
