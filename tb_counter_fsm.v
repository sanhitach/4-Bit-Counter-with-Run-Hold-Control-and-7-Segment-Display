`timescale 1ns/1ns
module tb_counter_fsm;

    reg clk;
    reg reset;
    reg run;

    wire [3:0] count;
    wire [6:0] seg;

    // Instantiate DUT
    counter_fsm uut(
        .clk(clk),
        .reset(reset),
        .run(run),
        .count(count),
        .seg(seg)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        $dumpfile("sim/tb_counter_fsm.vcd");
        $dumpvars(0, tb_counter_fsm);

        clk = 0;
        reset = 0;
        run = 0;

        // Test 1: Reset
        $display("TEST 1: RESET");

        reset = 1;
        @(posedge clk);
        #1;

        if (count == 4'b0000)
            $display("PASS: Counter reset to 0");
        else
            $display("FAIL: Reset");

        reset = 0;

        // Test 2: Run mode
        $display("\nTEST 2: RUN MODE");

        run = 1;

        repeat (5) begin
            @(posedge clk);
            #1;
            $display("Count = %b, Seg = %b", count, seg);
        end

        if (count == 4'b0101)
            $display("PASS: Counter increments correctly");
        else
            $display("FAIL: Increment");

        // Test 3: Hold mode
        $display("\nTEST 3: HOLD MODE");

        run = 0;

        repeat (3) begin
            @(posedge clk);
            #1;
            $display("Count = %b, Seg = %b", count, seg);
        end

        if (count == 4'b0101)
            $display("PASS: Counter holds its value");
        else
            $display("FAIL: Hold");

        // Test 4: Resume counting
        $display("\nTEST 4: RESUME");

        run = 1;

        @(posedge clk);
        #1;

        if (count == 4'b0110)
            $display("PASS: Counter resumes correctly");
        else
            $display("FAIL: Resume");

        // Test 5: Wrap around
        $display("\nTEST 5: WRAP AROUND");

        reset = 1;
        @(posedge clk);
        #1;
        reset = 0;

        run = 1;

        repeat (16) begin
            @(posedge clk);
            #1;
            $display("Count = %b", count);
        end

        if (count == 4'b0000)
            $display("PASS: Counter wraps from 15 to 0");
        else
            $display("FAIL: Wrap around");

        $display("\nALL TESTS COMPLETED");

        $finish;

    end

endmodule
