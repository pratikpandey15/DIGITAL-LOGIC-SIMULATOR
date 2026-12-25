module ripple_adder_tb;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;

    integer i, j, k;
    integer errors = 0;
    reg [4:0] expected;

    ripple_carry_adder dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("ripple_adder_wave.vcd");
        $dumpvars(0, ripple_adder_tb);

       
        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                for (k = 0; k < 2; k = k + 1) begin
                    a   = i[3:0];
                    b   = j[3:0];
                    cin = k[0];
                    #1;

                    expected = a + b + cin;
                    if ({cout, sum} !== expected) begin
                        $display("FAIL: a=%0d b=%0d cin=%b -> got {cout,sum}=%b_%b (%0d), expected=%b_%b (%0d)",
                                 a, b, cin, cout, sum, {cout, sum}, expected[4], expected[3:0], expected);
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0)
            $display("PASS: All 512 test cases succeeded!");
        else
            $display("FAIL: %0d error(s) found.", errors);

        $finish;
    end
endmodule
