`timescale 1ps/1ps

module traffic(
    input clk,
    input reset,
    output reg red,
    output reg yellow,
    output reg green
);
parameter [1:0] red_state = 2'b00,
                green_state = 2'b01,
                yellow_state = 2'b10;

reg [1:0] state, next_state;


always @(posedge clk) begin
    if (reset)
        state <= red_state;
    else
        state <= next_state;
end

always @(*) begin
    case (state)
            red_state: next_state = green_state;
            green_state: next_state = yellow_state;
            yellow_state: next_state = red_state;
        default: next_state = red_state;
    endcase
end

always @(*) begin
    red = (state == red_state);
    green = (state == green_state);
    yellow = (state == yellow_state);
end


endmodule
