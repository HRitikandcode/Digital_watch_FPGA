//module display_mux (
//    input clk,
//    input rst,   // add reset
//    input [3:0] d7,d6,d5,d4,d3,d2,d1,d0,

//    output reg [7:0] an,
//    output reg [3:0] digit
//);

//reg [16:0] count;
//wire [2:0] sel;

////--------------------------------
//// Counter
////--------------------------------
//always @(posedge clk or posedge rst) begin
//    if (rst)
//        count <= 0;
//    else
//        count <= count + 1;
//end

////--------------------------------
//// Select (clean way)
////--------------------------------
//assign sel = count[15:13];   // 🔥 better scan speed

////--------------------------------
//// MUX logic
////--------------------------------
//always @(*) begin
//    case(sel)
//        3'd0: begin an=8'b11111110; digit=d0; end
//        3'd1: begin an=8'b11111101; digit=d1; end
//        3'd2: begin an=8'b11111011; digit=d2; end
//        3'd3: begin an=8'b11110111; digit=d3; end
//        3'd4: begin an=8'b11101111; digit=d4; end
//        3'd5: begin an=8'b11011111; digit=d5; end
//        3'd6: begin an=8'b10111111; digit=d6; end
//        3'd7: begin an=8'b01111111; digit=d7; end
//    endcase
//end

//endmodule

module display_mux4 (
    input clk,
    input rst,
    input [3:0] d3,d2,d1,d0,

    output reg [3:0] an,
    output reg [3:0] digit
);

reg [15:0] count;
wire [1:0] sel;

always @(posedge clk or posedge rst) begin
    if (rst) count <= 0;
    else count <= count + 1;
end

assign sel = count[15:14];

always @(*) begin
    case(sel)
        2'd0: begin an=4'b1110; digit=d3; end
        2'd1: begin an=4'b1101; digit=d2; end
        2'd2: begin an=4'b1011; digit=d1; end
        2'd3: begin an=4'b0111; digit=d0; end
    endcase
end

endmodule