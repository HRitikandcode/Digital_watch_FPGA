module debounce(
    input clk,
    input rst,
    input btn_in,
    output reg pulse
);

reg [19:0] count;
reg btn_sync0, btn_sync1;
reg btn_out;
reg btn_out_d;

// 2-flip-flop synchronizer
always @(posedge clk) begin
    if (rst) begin
        btn_sync0 <= 0;
        btn_sync1 <= 0;
    end
    else begin
        btn_sync0 <= btn_in;
        btn_sync1 <= btn_sync0;
    end
end

// debounce logic
always @(posedge clk) begin
    if (rst) begin
        count <= 0;
        btn_out <= 0;
    end
    else if (btn_sync1 == btn_out)
        count <= 0;
    else begin
        count <= count + 1;
        if (count == 20'd1_000_000)
            btn_out <= btn_sync1;
    end
end

// edge detector (pulse generator)
always @(posedge clk) begin
    if (rst) begin
        btn_out_d <= 0;
        pulse <= 0;
    end
    else begin
        pulse <= btn_out & ~btn_out_d;
        btn_out_d <= btn_out;
    end
end

endmodule