module decoder_tb;
    reg [1:0] in;
    wire [3:0] y;
    integer i;
    integer errors = 0;

    decoder_2to4 dut (.in(in), .y(y));

    initial begin
        $dumpfile("decoder_wave.vcd");
        $dumpvars(0, decoder_tb);

        for (i = 0; i < 4; i = i + 1) begin
            in = i[1:0];
            #1;
            $display("in=%b y=%b", in, y);

            
            if (y !== (4'b0001 << i)) begin
                $display("FAIL: in=%b | expected=%b, got=%b", in, (4'b0001 << i), y);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("PASS: DECODER TEST COMPLETE");
        else
            $display("FAIL: %0d error(s) found", errors);

        $finish;
    end
endmodule
