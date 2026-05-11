module clock_divider(
    input clk,
    input reset,
    output reg tick_1Hz,
    output reg tick_100Hz
);

reg [26:0] count_1Hz;
reg [19:0] count_100Hz;

always @(posedge clk or posedge reset) begin
    if(reset) begin
        count_1Hz <= 0;
        tick_1Hz <= 0;
    end
    else if(count_1Hz == 99_999_999) begin
        count_1Hz <= 0;
        tick_1Hz <= 1;
    end
    else begin
        count_1Hz <= count_1Hz + 1;
        tick_1Hz <= 0;
    end
end

always @(posedge clk or posedge reset) begin
    if(reset) begin
        count_100Hz <= 0;
        tick_100Hz <= 0;
    end
    else if(count_100Hz == 999_999) begin
        count_100Hz <= 0;
        tick_100Hz <= 1;
    end
    else begin
        count_100Hz <= count_100Hz + 1;
        tick_100Hz <= 0;
    end
end

endmodule