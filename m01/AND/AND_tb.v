module tb_design;
    reg a, b;
    wire out;

    
    AND dut (.a(a), .b(b), .out(out));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_design);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end
endmodule
