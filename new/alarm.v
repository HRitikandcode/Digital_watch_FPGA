module alarm_module (
    input clk,
    input tick_1Hz,
    input reset,

    input [4:0] hrs,
    input [5:0] min,

    input inc_alarm_hr,
    input inc_alarm_min,
    input alarm_enable,
    input stop_alarm,

    output reg [4:0] alarm_hrs,
    output reg [5:0] alarm_min,
    output reg alarm_signal
);

always @(posedge clk or posedge reset) begin
    if (reset) begin
        alarm_hrs <= 0;
        alarm_min <= 0;
    end

    // EDIT MODE
    else if (inc_alarm_hr)
        alarm_hrs <= (alarm_hrs == 23) ? 0 : alarm_hrs + 1;

    else if (inc_alarm_min)
        alarm_min <= (alarm_min == 59) ? 0 : alarm_min + 1;
end


always @(posedge clk or posedge reset) begin
    if (reset)
        alarm_signal <= 0;

    else if (stop_alarm)
        alarm_signal <= 0;

    else if (tick_1Hz) begin
        if (alarm_enable && hrs == alarm_hrs && min == alarm_min)
            alarm_signal <= 1;
    end
end

endmodule