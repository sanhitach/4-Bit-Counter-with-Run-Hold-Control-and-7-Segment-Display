// 4-bit counter with RUN/HOLD control and 7-segment output.
// Reset is synchronous and active-high.
`timescale 1ns/1ns
module counter_fsm(
    input clk,
    input reset,
    input run,
    output reg [3:0] count,
    output [6:0] seg
);

    reg state;
    reg next_state;

    parameter RUN = 1'b1;
    parameter HOLD = 1'b0;

    wire [3:0] incremented_count;
    wire [3:0] next_count;

    // Incrementer
    assign incremented_count = count + 1'b1;

    // 2-to-1 MUX
    assign next_count = run ? incremented_count : count;

    // FSM next-state logic
    always @(*) begin
        if (run)
            next_state = RUN;
        else
            next_state = HOLD;
    end

    // State and counter register
    always @(posedge clk) begin
        if (reset) begin
            state <= HOLD;
            count <= 4'b0000;
        end
        else begin
            state <= next_state;
            count <= next_count;
        end
    end

    // 7-segment decoder
    seven_seg_decoder decoder(
        .bin(count),
        .seg(seg)
    );

endmodule
