module ram_tb;
    reg clk, write_en;
    reg [2:0] addr;
    reg [3:0] data_in;
    wire [3:0] data_out;
    integer i;
    integer errors = 0;
    reg [3:0] expected;

    ram_8x4 dut (
        .clk(clk),
        .write_en(write_en),
        .addr(addr),
        .data_in(data_in),
        .data_out(data_out)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("ram_wave.vcd");
        $dumpvars(0, ram_tb);

        write_en = 0;
        addr = 3'b000;
        data_in = 4'b0000;
        @(negedge clk);

        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk);
            write_en = 1'b1;
            addr = i[2:0];
            data_in = ~i[3:0];
        end

        @(negedge clk);
        write_en = 1'b0;

        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk);
            addr = i[2:0];
            @(posedge clk);
            #1;
            expected = ~i[3:0];
            if (data_out !== expected) begin
                $display("FAIL addr=%0d: got=%b, expected=%b", addr, data_out, expected);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("PASS: RAM TEST COMPLETE");
        else
            $display("FAIL: %0d error(s) detected", errors);

        $finish;
    end
endmodule
