// 16-bit 3rd-order CIC (Sinc3) Decimation Filter for 160 MHz Sigma-Delta ADC
// OSR = 256 -> Output rate = 160 MHz / 256 = 625 kS/s
// Bit width = 1 + 3 * log2(256) = 25 bits (exact modulo-2^25 wrap-around)

module adc_decim_sinc3 (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        en,
    input  wire        adc_bs,     // 1-bit bitstream from 3.3V->1.8V level shifter
    output reg  [15:0] adc_data,   // 16-bit unsigned decimated output
    output reg         adc_valid   // 1-cycle strobe at 625 kHz
);

    reg [24:0] int1, int2, int3;
    reg [24:0] diff1_d, diff2_d, diff3_d;
    reg [7:0]  osr_cnt;

    wire [24:0] bs_ext = {24'd0, adc_bs};

    // 13+12-bit Carry-Select for int2 & int3 accumulators to easily close 160 MHz
    wire [13:0] int2_lo_sum = {1'b0, int2[12:0]} + {1'b0, int1[12:0]};
    wire [11:0] int2_hi0    = int2[24:13] + int1[24:13];
    wire [11:0] int2_hi1    = int2[24:13] + int1[24:13] + 12'd1;

    wire [13:0] int3_lo_sum = {1'b0, int3[12:0]} + {1'b0, int2[12:0]};
    wire [11:0] int3_hi0    = int3[24:13] + int2[24:13];
    wire [11:0] int3_hi1    = int3[24:13] + int2[24:13] + 12'd1;

    // Integrator stages @ 160 MHz
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            int1    <= 25'd0;
            int2    <= 25'd0;
            int3    <= 25'd0;
            osr_cnt <= 8'd0;
        end else if (en) begin
            int1    <= int1 + bs_ext;
            int2    <= {(int2_lo_sum[13] ? int2_hi1 : int2_hi0), int2_lo_sum[12:0]};
            int3    <= {(int3_lo_sum[13] ? int3_hi1 : int3_hi0), int3_lo_sum[12:0]};
            osr_cnt <= osr_cnt + 8'd1;
        end
    end

    // Pipelined Comb stages (1 subtractor per stage -> easily meets 160 MHz)
    reg [24:0] comb1_r, comb2_r;
    reg        strobe_d1, strobe_d2;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            diff1_d   <= 25'd0;
            diff2_d   <= 25'd0;
            diff3_d   <= 25'd0;
            comb1_r   <= 25'd0;
            comb2_r   <= 25'd0;
            strobe_d1 <= 1'b0;
            strobe_d2 <= 1'b0;
            adc_data  <= 16'd0;
            adc_valid <= 1'b0;
        end else begin
            // Stage 1
            if (en && (osr_cnt == 8'd255)) begin
                comb1_r   <= int3 - diff1_d;
                diff1_d   <= int3;
                strobe_d1 <= 1'b1;
            end else begin
                strobe_d1 <= 1'b0;
            end

            // Stage 2
            if (strobe_d1) begin
                comb2_r   <= comb1_r - diff2_d;
                diff2_d   <= comb1_r;
                strobe_d2 <= 1'b1;
            end else begin
                strobe_d2 <= 1'b0;
            end

            // Stage 3 (with saturation at 2^24 -> 65535 so all-ones bitstream never wraps to 0)
            if (strobe_d2) begin : comb3_blk
                reg [24:0] comb3_val;
                comb3_val = comb2_r - diff3_d;
                adc_data  <= comb3_val[24] ? 16'hFFFF : comb3_val[23:8];
                diff3_d   <= comb2_r;
                adc_valid <= 1'b1;
            end else begin
                adc_valid <= 1'b0;
            end
        end
    end

endmodule
