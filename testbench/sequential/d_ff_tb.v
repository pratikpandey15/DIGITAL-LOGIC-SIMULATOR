module d_ff_tb;
    reg clk, rst, d;
    wire q;
    integer errors = 0;

    d_ff dut (.clk(clk), .rst(rst), .d(d), .q(q));

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("d_ff_wave.vcd");
        $dumpvars(0, d_ff_tb);

        rst = 1;
        d = 1;
        @(posedge clk);
        #1;
        if (q !== 1'b0) begin
            $display("FAIL reset: got q=%b, expected 0", q);
            errors = errors + 1;
        end

        @(negedge clk);
        rst = 0;
        d = 0;
        @(posedge clk);
        #1;
        if (q !== 1'b0) begin
            $display("FAIL d=0: got q=%b, expected 0", q);
            errors = errors + 1;
        end

        @(negedge clk);
        d = 1;
        #1;
        if (q !== 1'b0) begin
            $display("FAIL hold before posedge: got q=%b, expected 0", q);
            errors = errors + 1;
        end

        @(posedge clk);
        #1;
        if (q !== 1'b1) begin
            $display("FAIL d=1: got q=%b, expected 1", q);
            errors = errors + 1;
        end

        @(negedge clk);
        rst = 1;
        @(posedge clk);
        #1;
        if (q !== 1'b0) begin
            $display("FAIL mid-run reset: got q=%b, expected 0", q);
            errors = errors + 1;
        end

        if (errors == 0)
            $display("PASS: D FLIP-FLOP TEST COMPLETE");
        else
            $display("FAIL: %0d error(s) detected", errors);

        $finish;
    end
endmodule
