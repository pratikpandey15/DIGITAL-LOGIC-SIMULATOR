module alu_tb;
    reg [3:0] a, b;
    reg [1:0] sel;
    wire [3:0] out;
    wire carry;

    integer op, i, j;
    integer errors = 0;
    reg [4:0] expected;

    alu dut (
        .a(a),
        .b(b),
        .sel(sel),
        .out(out),
        .carry(carry)
    );

    initial begin
        $dumpfile("alu_wave.vcd");
        $dumpvars(0, alu_tb);

        for (op = 0; op < 4; op = op + 1) begin
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin
                    sel = op[1:0];
                    a = i[3:0];
                    b = j[3:0];
                    #1;

                    case (sel)
                        2'b00: expected = a + b;
                        2'b01: expected = a - b;
                        2'b10: expected = {1'b0, (a & b)};
                        2'b11: expected = {1'b0, (a | b)};
                    endcase

                    if ({carry, out} !== expected) begin
                        $display("FAIL sel=%b a=%0d b=%0d -> got=%b_%b, expected=%b_%b",
                                 sel, a, b, carry, out, expected[4], expected[3:0]);
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0)
            $display("PASS: ALU TEST COMPLETE");
        else
            $display("FAIL: %0d error(s) detected", errors);

        $finish;
    end
endmodule
