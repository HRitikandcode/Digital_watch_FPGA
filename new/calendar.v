module calendar_keeper (
    input clk,
    input day_tick,
    input reset,

    input inc_day,
    input inc_month,

    output reg [4:0] day,
    output reg [3:0] month,
    output reg [6:0] year
);

reg [5:0] max_day;

// month logic
always @(*) begin
    case(month)
        1,3,5,7,8,10,12: max_day = 31;
        4,6,9,11:        max_day = 30;
        2:               max_day = (year % 4 == 0) ? 29 : 28;
        default:         max_day = 31;
    endcase
end

always @(posedge clk or posedge reset) begin
    if (reset) begin
        day <= 1;
        month <= 1;
        year <= 26;
    end

    // EDIT MODE
    else if (inc_day) begin
        day <= (day == max_day) ? 1 : day + 1;
    end
    else if (inc_month) begin
        month <= (month == 12) ? 1 : month + 1;
    end

    // NORMAL MODE
    else if (day_tick) begin
        if (day == max_day) begin
            day <= 1;

            if (month == 12) begin
                month <= 1;
                year <= year + 1;
            end else begin
                month <= month + 1;
            end

        end else begin
            day <= day + 1;
        end
    end
end

endmodule