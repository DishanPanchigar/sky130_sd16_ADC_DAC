// 16-bit 2nd-Order Error-Feedback Sigma-Delta Modulator (EFM2) for DAC
// Clocked at 160 MHz. NTF(z) = (1 - z^-1)^2
// Input dac_data[15:0] unsigned (0x8000 = midscale), scaled by 0.75 for
// unconditional stability with 1-bit quantizer.

module dac_dsm2 (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        en,
    input  wire [15:0] dac_data,
    output reg         dac_bs
);

    // 20-bit signed fixed point to prevent intermediate overflow
    // Quantizer levels +/- 32768; input scaled by 0.75 (|x| <= 0.75 FS)
    // Registered x_in_r breaks the input->adder critical path for 160 MHz closure.
    wire signed [19:0] x_diff = $signed({4'b0000, dac_data}) - 20'sd32768;
    reg  signed [19:0] x_in_r;

    reg signed [19:0] e1;
    reg signed [19:0] e2;

    // 3:2 Carry-Save reduction of (x_in_r + 2*e1 - e2) for 160 MHz timing closure
    wire signed [19:0] e1_x2  = e1 <<< 1;
    wire signed [19:0] e2_inv = ~e2; // -e2 = ~e2 + 1
    wire signed [19:0] csa_s  = x_in_r ^ e1_x2 ^ e2_inv;
    wire signed [19:0] csa_c  = (x_in_r & e1_x2) | (x_in_r & e2_inv) | (e1_x2 & e2_inv);

    // 10+10-bit Carry-Select Adder for single-cycle 160 MHz timing closure
    wire [10:0] v_lo  = {1'b0, csa_s[9:0]} + {1'b0, csa_c[8:0], 1'b1};
    wire [9:0]  v_hi0 = csa_s[19:10] + csa_c[18:9];
    wire [9:0]  v_hi1 = csa_s[19:10] + csa_c[18:9] + 10'd1;
    wire signed [19:0] v = $signed({(v_lo[10] ? v_hi1 : v_hi0), v_lo[9:0]});
    wire               q_bit = ~v[19]; // 1 if v >= 0, 0 if v < 0
    // +/- 32768 only affects upper 5 bits [19:15]
    wire signed [19:0] e_new = { (q_bit ? (v[19:15] - 5'd1) : (v[19:15] + 5'd1)), v[14:0] };

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            x_in_r <= 20'sd0;
            e1     <= 20'sd0;
            e2     <= 20'sd0;
            dac_bs <= 1'b0;
        end else if (en) begin
            x_in_r <= (x_diff >>> 1) + (x_diff >>> 2);
            e2     <= e1;
            e1     <= e_new;
            dac_bs <= q_bit;
        end
    end

endmodule
