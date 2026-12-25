module encoder_tb;
    reg [3:0] in;
    wire [1:0] out;
    wire valid;
    integer i;
    integer errors = 0;

    encoder_4to2 dut (.in(in), .out(out), .valid(valid));

    initial begin
        $dumpfile("encoder_wave.vcd");
        $dumpvars(0, encoder_tb);

        
        for (i = 0; i < 16; i = i + 1) begin
            in = i[3:0];
            #1;

            if (in == 4'b0000) begin
                if (valid !== 1'b0) begin
                    $display("FAIL in=%b | expected valid=0, got valid=%b", in, valid);
                    errors = errors + 1;
                end
            end
            else if (in[3]) begin 
                if ({valid, out} !== 3'b1_11) begin
                    $display("FAIL in=%b | got valid=%b out=%b", in, valid, out);
                    errors = errors + 1;
                end
            end
            else if (in[2]) begin
                if ({valid, out} !== 3'b1_10) begin
                    $display("FAIL in=%b | got valid=%b out=%b", in, valid, out);
                    errors = errors + 1;
                end
            end
            else if (in[1]) begin
                if ({valid, out} !== 3'b1_01) begin
                    $display("FAIL in=%b | got valid=%b out=%b", in, valid, out);
                    errors = errors + 1;
                end
            end
            else if (in[0]) begin
                if ({valid, out} !== 3'b1_00) begin
                    $display("FAIL in=%b | got valid=%b out=%b", in, valid, out);
                    errors = errors + 1;
                end
            end
        end

        if (errors == 0)
            $display("PASS: ENCODER TEST COMPLETE");
        else
            $display("FAIL: %0d error(s) found", errors);

        $finish;
    end
endmodule
