module tb_twos_complementer;
    reg clk;
    reg x, r;
    wire y;

    twos_complementer uut (
        .clk(clk), 
        .x(x), 
        .r(r), 
        .y(y)
    );

    initial begin
        clk = 0;
        // minimum clock period = 128ns
        forever #64 clk = ~clk;
    end

    initial begin
        x = 0; r = 0;
        
        $display("Time\t r x \t y \t Q");
        $monitor("%0d\t %b %b \t %b \t %b", $time, r, x, y, uut.jk_flipflop.q);

        // Input 0101 (5)
        @(negedge clk) r = 1; x = 1; 
        @(negedge clk) r = 0; x = 0; 
        @(negedge clk) r = 0; x = 1; 
        @(negedge clk) r = 0; x = 0; 

        // Input 11001011 (-53)
        @(negedge clk) r = 1; x = 1;
        @(negedge clk) r = 0; x = 1;
        @(negedge clk) r = 0; x = 0;
        @(negedge clk) r = 0; x = 1;
        @(negedge clk) r = 0; x = 0;
        @(negedge clk) r = 0; x = 0;
        @(negedge clk) r = 0; x = 1;
        @(negedge clk) r = 0; x = 1;

        @(negedge clk) $finish;
    end
endmodule