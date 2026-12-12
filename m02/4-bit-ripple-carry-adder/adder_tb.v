module adder_tb;

    // 1. Signal declarations
    reg [3:0] x;
    reg [3:0] y;
    wire [4:0] sum;

    // 2. Instantiate the DUT ('top_module' matches your adder.v)
    top_module uut (
        .x(x),
        .y(y),
        .sum(sum)
    );

    // 3. Stimulus and Waveform Dump block
    initial begin
        $dumpfile("adder_wave.vcd");
        $dumpvars(0, adder_tb);

        $monitor("Time=%0t | x=%2d (%b) + y=%2d (%b) -> sum=%2d (%b) [carry=%b]",
                 $time, x, x, y, y, sum, sum, sum[4]);

        // Case 1: Zero + Zero
        x = 4'd0;  y = 4'd0;  #10;

        // Case 2: Simple addition with no carry-out (3 + 5 = 8)
        x = 4'd3;  y = 4'd5;  #10;

        // Case 3: Carry propagation across bits (7 + 1 = 8)
        x = 4'd7;  y = 4'd1;  #10;

        // Case 4: Overflow / Carry-out generated (10 + 9 = 19 -> sum[4] = 1)
        x = 4'd10; y = 4'd9;  #10;

        // Case 5: Full ripple carry across all 4 bits (15 + 1 = 16)
        x = 4'd15; y = 4'd1;  #10;

        // Case 6: Maximum possible values (15 + 15 = 30)
        x = 4'd15; y = 4'd15; #10;

        $finish;
    end

endmodule
