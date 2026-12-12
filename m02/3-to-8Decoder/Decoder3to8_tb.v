module decoder3to8_tb;

    // 1. Signal declarations
    reg [2:0] in;
    wire [7:0] out;
    integer i;

    // 2. Instantiate the DUT
    decoder3to8 d1 (
        .in(in),
        .out(out)
    );

    // 3. Stimulus and Waveform Dump block
    initial begin
        $dumpfile("decoder_wave.vcd");
        $dumpvars(0, decoder3to8_tb);

        $monitor("Time=%0t | in=%b (%0d) -> out=%b", $time, in, in, out);

        // Sweep through all 8 input combinations (000 to 111)
        for (i = 0; i < 8; i = i + 1) begin
            in = i;
            #10;
        end

        $finish;
    end

endmodule
