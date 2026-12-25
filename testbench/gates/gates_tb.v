module gates_tb;
    reg a, b;
    wire and_out, or_out, not_out, nand_out, nor_out, xor_out, xnor_out, buffer_out;
    integer i;
    integer errors = 0;

    and_gate uut_and (.a(a), .b(b), .y(and_out));
    or_gate uut_or (.a(a), .b(b), .y(or_out));
    not_gate uut_not (.a(a), .y(not_out));
    nand_gate uut_nand (.a(a), .b(b), .y(nand_out));
    nor_gate uut_nor (.a(a), .b(b), .y(nor_out));
    xor_gate uut_xor (.a(a), .b(b), .y(xor_out));
    xnor_gate uut_xnor (.a(a), .b(b), .y(xnor_out));
    buffer_gate uut_buf (.a(a), .y(buffer_out));

    initial begin
        $dumpfile("gates_wave.vcd");
        $dumpvars(0, gates_tb);

        for (i = 0; i < 4; i = i + 1) begin
            {a, b} = i[1:0];
            #5;

            if (and_out !== (a & b)) begin
                $display("FAIL AND: a=%b b=%b got=%b", a, b, and_out);
                errors = errors + 1;
            end
            if (or_out !== (a | b)) begin
                $display("FAIL OR: a=%b b=%b got=%b", a, b, or_out);
                errors = errors + 1;
            end
            if (not_out !== (~a)) begin
                $display("FAIL NOT: a=%b got=%b", a, not_out);
                errors = errors + 1;
            end
            if (nand_out !== (~(a & b))) begin
                $display("FAIL NAND: a=%b b=%b got=%b", a, b, nand_out);
                errors = errors + 1;
            end
            if (nor_out !== (~(a | b))) begin
                $display("FAIL NOR: a=%b b=%b got=%b", a, b, nor_out);
                errors = errors + 1;
            end
            if (xor_out !== (a ^ b)) begin
                $display("FAIL XOR: a=%b b=%b got=%b", a, b, xor_out);
                errors = errors + 1;
            end
            if (xnor_out !== (a ~^ b)) begin
                $display("FAIL XNOR: a=%b b=%b got=%b", a, b, xnor_out);
                errors = errors + 1;
            end
            if (buffer_out !== a) begin
                $display("FAIL BUFFER: a=%b got=%b", a, buffer_out);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("PASS: GATES TEST COMPLETE");
        else
            $display("FAIL: %0d error(s) detected", errors);

        $finish;
    end
endmodule
