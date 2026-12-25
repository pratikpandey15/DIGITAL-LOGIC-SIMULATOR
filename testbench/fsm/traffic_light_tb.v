module traffic_light_tb;
    reg clk, rst;
    wire [2:0] lights; 
    integer errors = 0;

    traffic_light_controller dut (.clk(clk), .rst(rst), .lights(lights));

   
    initial clk = 0;
    always #5 clk = ~clk;


    initial begin
        $monitor("Time=%0t | rst=%b | lights(RYG)=%b", $time, rst, lights);
    end

    
    always @(posedge clk) begin
        #1; 
        if (rst) begin
            
            if (lights !== 3'b100) begin
                $display("FAIL at %0t: Expected reset state 3'b100, got %b", $time, lights);
                errors = errors + 1;
            end
        end else begin
           
            if (lights !== 3'b100 && lights !== 3'b010 && lights !== 3'b001) begin
                $display("FAIL at %0t: Illegal or X/Z light state detected -> %b", $time, lights);
                errors = errors + 1;
            end
        end
    end

    initial begin
        $dumpfile("traffic_light_wave.vcd");
        $dumpvars(0, traffic_light_tb);

       
        rst = 1;
        repeat (2) @(posedge clk);
        @(negedge clk) rst = 0;

        
        repeat (20) @(posedge clk);

        if (errors == 0)
            $display("PASS: TRAFFIC LIGHT TEST COMPLETE (No illegal states)");
        else
            $display("FAIL: %0d error(s) detected.", errors);

        $finish;
    end
endmodule
