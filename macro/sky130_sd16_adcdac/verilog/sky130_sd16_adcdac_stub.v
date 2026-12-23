// Blackbox Verilog stub for sky130_sd16_adcdac hard macro (SKY130A)
// Define USE_POWER_PINS when instantiating in power-aware P&R / LVS netlists.

(* blackbox *)
module sky130_sd16_adcdac (
`ifdef USE_POWER_PINS
    inout  wire        vccd,
    inout  wire        vssd,
    inout  wire        vdda,
    inout  wire        vssa,
`endif
    // 1.8V Digital interface (160 MHz)
    input  wire        clk,
    input  wire        rst_n,
    input  wire        adc_en,
    input  wire        dac_en,
    input  wire [15:0] dac_data,
    output wire [15:0] adc_data,
    output wire        adc_valid,
    // 3.3V Analog interface
    input  wire        vin,
    input  wire        vcm,
    input  wire        vrefp,
    input  wire        vrefn,
    output wire        dac_vout_3v3
);
endmodule
