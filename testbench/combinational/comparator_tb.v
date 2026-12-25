module comparator_tb;
    reg [3:0] a, b;
    wire eq, gt, lt;
    integer i, j;
    integer errors = 0;

    comparator_4bit dut (
        .a(a),
        .b(b),
        .eq(eq),
        .gt(gt),
        .lt(lt)
    );

    initial begin
        $dumpfile("comparator_wave.vcd");
        $dumpvars(0, comparator_tb);

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a = i[3:0]; 
                b = j[3:0]; 
                #1;

               
                if ((a == b) && ({eq, gt, lt} !== 3'b100)) begin
                    $display("FAIL (eq): a=%0d, b=%0d | got eq=%b gt=%b lt=%b", a, b, eq, gt, lt);
                    errors = errors + 1;
                end
                else if ((a > b) && ({eq, gt, lt} !== 3'b010)) begin
                    $display("FAIL (gt): a=%0d, b=%0d | got eq=%b gt=%b lt=%b", a, b, eq, gt, lt);
                    errors = errors + 1;
                end
                else if ((a < b) && ({eq, gt, lt} !== 3'b001)) begin
                    $display("FAIL (lt): a=%0d, b=%0d | got eq=%b gt=%b lt=%b", a, b, eq, gt, lt);
                    errors = errors + 1;
                end
            end
        end

        if (errors == 0)
            $display("PASS: All 256 test cases succeeded!");
        else
            $display("FAIL: %0d errors detected.", errors);

        $finish;
    end
endmodule
