`timescale 1ns / 1ps

module mode_controller (
    input clk,
    input rst,

    input mode_btn,
    input tick_1Hz,

    output reg [2:0] mode
);

// states
localparam TIME       = 3'd0;
localparam DATE       = 3'd1;
localparam ALARM      = 3'd2;
localparam STOPWATCH  = 3'd3;

reg [1:0] idle_count;

// FSM
always @(posedge clk or posedge rst) begin
    if (rst) begin
        mode <= TIME;
        idle_count <= 0;
    end 
    else begin

        // Mode button pressed
        if (mode_btn) begin
            idle_count <= 0;

            case (mode)
                TIME:       mode <= DATE;
                DATE:       mode <= ALARM;
                ALARM:      mode <= STOPWATCH;
                STOPWATCH:  mode <= TIME;
                default:    mode <= TIME;
            endcase
        end
    end
end

endmodule