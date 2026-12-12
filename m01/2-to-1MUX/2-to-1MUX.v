module MUX (input a,b,
            input sel,
            output out);
            assign out = sel?a:b;
endmodule


