module time_keeper (
    input clk,
    input tick_1Hz,
    input reset,

    input inc_hr,
    input inc_min,

    output reg [5:0] sec,
    output reg [5:0] min,
    output reg [4:0] hrs,
    output reg day_tick
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        sec <= 0;
        min <= 0;
        hrs <= 0;
        day_tick <= 0;
    end

    // EDIT MODE (manual increment)
    else if (inc_hr) begin
        hrs <= (hrs == 23) ? 0 : hrs + 1;
    end
    else if (inc_min) begin
        min <= (min == 59) ? 0 : min + 1;
    end

    // NORMAL CLOCK MODE
    else if (tick_1Hz) begin
        day_tick <= (sec == 59 && min == 59 && hrs == 23);

        if (sec == 59) begin
            sec <= 0;
            if (min == 59) begin
                min <= 0;
                hrs <= (hrs == 23) ? 0 : hrs + 1;
            end else begin
                min <= min + 1;
            end

        end else begin
            sec <= sec + 1;
        end
    end
end

endmodule