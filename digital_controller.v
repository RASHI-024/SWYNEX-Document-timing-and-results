`timescale 1ns/1ps

module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  out
);

    always @(*) begin
        if (reset) begin
            out = 1'b0;              // Active-high reset priority
        end else if (enable) begin
            out = input_a & input_b; // Combinational AND when enabled
        end else begin
            out = 1'b0;              // Default safe output
        end
    end

endmodule
