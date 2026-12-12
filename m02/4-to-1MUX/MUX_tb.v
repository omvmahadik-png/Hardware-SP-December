module MUX_tb;

    // 1. Signal declarations
    reg a, b, c, d;
    reg [1:0] sel;
    wire out;

    // 2. Instantiate the DUT (ensure 'mux_4to1' matches your RTL module name)
    MUX4to1 m1 (
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .sel(sel),
        .out(out)
    );

    // 3. Stimulus and Waveform Dump block
    initial begin
        // Create the VCD file and record all signals in MUX_tb
        $dumpfile("mux_wave.vcd");
        $dumpvars(0, MUX_tb);

        // Monitor changes in console
        $monitor("Time=%0t | sel=%b | a=%b b=%b c=%b d=%b -> out=%b", 
                 $time, sel, a, b, c, d, out);

        // Set initial values
        a = 1; b = 0; c = 1; d = 0;
        sel = 2'b00;

        // Step through all 4 select combinations
        #10 sel = 2'b01; // Expect out = b (0)
        #10 sel = 2'b10; // Expect out = c (1)
        #10 sel = 2'b11; // Expect out = d (0)

        // Invert inputs and re-test to verify switching
        #10 a = 0; b = 1; c = 0; d = 1;
        sel = 2'b00;     // Expect out = a (0)
        #10 sel = 2'b01; // Expect out = b (1)
        #10 sel = 2'b10; // Expect out = c (0)
        #10 sel = 2'b11; // Expect out = d (1)

        #10 $finish;
    end

endmodule
