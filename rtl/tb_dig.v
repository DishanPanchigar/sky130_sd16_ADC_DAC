`timescale 1ns/1ps

module tb_dig;
    reg         clk = 0;
    reg         rst_n = 0;
    reg         adc_en = 0;
    reg         dac_en = 0;
    reg  [15:0] dac_data = 16'd32768;
    wire        dac_bs;
    wire [15:0] adc_data;
    wire        adc_valid;

    // 160 MHz clock -> T = 6.25 ns (half period = 3.125 ns)
    always #3.125 clk = ~clk;

    adc_dac_dig_core dut (
        .clk       (clk),
        .rst_n     (rst_n),
        .adc_en    (adc_en),
        .dac_en    (dac_en),
        .adc_bs    (dac_bs), // Loopback DAC bitstream -> ADC decimator
        .dac_bs    (dac_bs),
        .dac_data  (dac_data),
        .adc_data  (adc_data),
        .adc_valid (adc_valid)
    );

    integer fd, i, n_samples;
    real phase, freq_hz, fs_clk, pi;

    initial begin
        pi = 3.14159265358979323846;
        fs_clk = 160.0e6;
        // Coherent tone: 11 cycles over 1024 decimated samples (1024 * 256 = 262144 clk cycles)
        // f_in = 11 * 625e3 / 1024 = 6713.8671875 Hz
        freq_hz = 11.0 * (625.0e3 / 1024.0);

        fd = $fopen("/home/dishan0701/ADC_DAC/build/dig_loopback.txt", "w");
        rst_n = 0;
        adc_en = 0;
        dac_en = 0;
        repeat (10) @(posedge clk);
        rst_n = 1;
        adc_en = 1;
        dac_en = 1;

        n_samples = 0;
        // Run 1100 decimated samples (skip first few for Sinc3 settling)
        for (i = 0; i < 1100 * 256; i = i + 1) begin
            @(negedge clk);
            phase = 2.0 * pi * freq_hz * (i / fs_clk);
            // Full-scale 16-bit sine (amplitude 32760 around 32768)
            dac_data = 32768 + $rtoi(32760.0 * $sin(phase));
        end
        $fclose(fd);
        $display("Simulation finished, wrote %0d decimated samples", n_samples);
        $finish;
    end

    always @(posedge clk) begin
        if (rst_n && adc_valid) begin
            $fwrite(fd, "%0d\n", adc_data);
            n_samples = n_samples + 1;
        end
    end

endmodule
