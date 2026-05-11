module stopwatch (
    input clk,
    input tick_100Hz,
    input reset,

    input sw_start,
    input sw_reset,
    input sw_pause,

    output reg [6:0] min,
    output reg [5:0] sec,
    output reg [6:0] cs
);

reg running;

always @(posedge clk or posedge reset) begin
    if (reset)
        running <= 0;
    else if (sw_start)
        running <= 1;
    else if (sw_pause)
        running <= 0;
end

always @(posedge clk or posedge reset) begin
    if (reset || sw_reset) begin
        min <= 0;
        sec <= 0;
        cs  <= 0;
    end

    else if (tick_100Hz && running) begin

        if (cs == 99) begin
            cs <= 0;

            if (sec == 59) begin
                sec <= 0;
                min <= (min == 59) ? 0 : min + 1;
            end else begin
                sec <= sec + 1;
            end

        end else begin
            cs <= cs + 1;
        end
    end
end

endmodule