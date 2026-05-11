module seven_segment_decoder (
    input [3:0] digit,
    output reg [6:0] seg
);

always @(*) begin
    case(digit)
        0: seg = 7'b1000000;
        1: seg = 7'b1111001;
        2: seg = 7'b0100100;
        3: seg = 7'b0110000;
        4: seg = 7'b0011001;
        5: seg = 7'b0010010;
        6: seg = 7'b0000010;
        7: seg = 7'b1111000;
        8: seg = 7'b0000000;
        9: seg = 7'b0010000;

        // letters
        10: seg = 7'b0001000; // A
        11: seg = 7'b0000111; // t
        12: seg = 7'b1111111; // blank
        13: seg = 7'b0100001; // d
        14: seg = 7'b0000110; // E
        15: seg = 7'b0010010; // S

        default: seg = 7'b1111111;
    endcase
end

endmodule