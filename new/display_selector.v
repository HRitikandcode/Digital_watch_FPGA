//module display_selector (

//    input [2:0] mode,

//    // time
//    input [4:0] hrs,
//    input [5:0] min,

//    // date
//    input [4:0] day,
//    input [3:0] month,

//    // alarm
//    input [4:0] alarm_hrs,
//    input [5:0] alarm_min,

//    // stopwatch
//    input [6:0] sw_min,
//    input [5:0] sw_sec,

//    // output digits (BCD)
//    output reg [3:0] d3, d2, d1, d0
//);

//always @(*) begin
//    case(mode)

//        // TIME → HH:MM
//        3'd0: begin
//            d3 = hrs / 10;
//            d2 = hrs % 10;
//            d1 = min / 10;
//            d0 = min % 10;
//        end

//        // DATE → DD:MM
//        3'd1: begin
//            d3 = day / 10;
//            d2 = day % 10;
//            d1 = month / 10;
//            d0 = month % 10;
//        end

//        // ALARM → HH:MM
//        3'd3: begin
//            d3 = alarm_hrs / 10;
//            d2 = alarm_hrs % 10;
//            d1 = alarm_min / 10;
//            d0 = alarm_min % 10;
//        end

//        // STOPWATCH → MM:SS
//        3'd4: begin
//            d3 = sw_min / 10;
//            d2 = sw_min % 10;
//            d1 = sw_sec / 10;
//            d0 = sw_sec % 10;
//        end

//        default: begin
//            d3=0; d2=0; d1=0; d0=0;
//        end
//    endcase
//end

//endmodule



module display_selector (

    input [2:0] mode,

    input [4:0] hrs,
    input [5:0] min,
    input [5:0] sec,

    input [4:0] day,
    input [3:0] month,

    input [4:0] alarm_hrs,
    input [5:0] alarm_min,

    input [6:0] sw_min,
    input [5:0] sw_sec,
    input [6:0] cs,

    output reg [3:0] L3,L2,L1,L0,
    output reg [3:0] R3,R2,R1,R0
);

always @(*) begin
    // default blank
    L3=12;L2=12;L1=12;L0=12;
    R3=12;R2=12;R1=12;R0=12;

    case(mode)

    // TIME
    3'd0: begin
        // LEFT → HH:MM
        L3 = hrs/10;
        L2 = hrs%10;
        L1 = min/10;
        L0 = min%10;

        // RIGHT → SS:t
        R3 = sec/10;
        R2 = sec%10;
        R1 = 12;
        R0 = 11; // t
    end

    // DATE
    3'd1: begin
        // LEFT → MM:DD
        L3 = month/10;
        L2 = month%10;
        L1 = day/10;
        L0 = day%10;

        // RIGHT → SS:D
        R3 = sec/10;
        R2 = sec%10;
        R1 = 12;
        R0 = 13; // D
    end

    // ALARM
    3'd2: begin
        L3 = alarm_hrs/10;
        L2 = alarm_hrs%10;
        L1 = alarm_min/10;
        L0 = alarm_min%10;

        R3 = sec/10;
        R2 = sec%10;
        R1 = 12;
        R0 = 10; // A
    end

    // STOPWATCH
    3'd3: begin
        L3 = sw_min/10;
        L2 = sw_min%10;
        L1 = sw_sec/10;
        L0 = sw_sec%10;

        R3 = cs/10;
        R2 = cs%10;
        R1 = 12;
        R0 = 15; // S
    end

    endcase
end

endmodule