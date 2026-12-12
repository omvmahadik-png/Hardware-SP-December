module tb_mux;
    reg a, b, sel;
    wire out;
    reg expected;
    integer i;

    MUX dut (.a(a), .b(b), .sel(sel), .out(out));

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_mux);

        
        for (i = 0; i < 8; i = i + 1) begin
            {sel, a, b} = i[2:0];
            #10;

            expected = sel ? a : b;
            if (out !== expected)
                $display("FAIL: sel=%b a=%b b=%b out=%b expected=%b", sel, a, b, out, expected);
            else
                $display("PASS: sel=%b a=%b b=%b out=%b", sel, a, b, out);
        end

        $finish;
    end
endmodule
