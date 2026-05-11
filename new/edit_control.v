
`timescale 1ns / 1ps
//this is the file


module edit_controller (

    input clk,
    input rst,

    input [2:0] mode,

    input btn_set,
    input btn_up,
    input btn_act,

    output reg edit_enable,

    output reg inc_hr,
    output reg inc_min,
    output reg inc_day,
    output reg inc_month,

    output reg inc_alarm_hr,
    output reg inc_alarm_min,
    output reg alarm_toggle,
    output reg alarm_stop,

    output reg sw_start,
    output reg sw_reset,
    output reg sw_pause
);

//==============================
// MODE DEFINITIONS
//==============================
localparam TIME       = 3'd0;
localparam DATE       = 3'd1;
localparam ALARM      = 3'd2;
localparam STOPWATCH  = 3'd3;

//==============================
// FIELD DEFINITIONS
//==============================
localparam IDLE   = 3'd0;
localparam HR     = 3'd1;
localparam MIN    = 3'd2;
localparam DAY    = 3'd3;
localparam MONTH  = 3'd4;

//==============================
// REGISTERS
//==============================
reg [2:0] field;
reg edit_mode;
reg sw_running;
reg alarm_en;

//==================================================
// EDIT FSM (MAIN CONTROL)
//==================================================
always @(posedge clk or posedge rst) begin
    if (rst) begin
        field <= IDLE;
        edit_mode <= 0;
        edit_enable <= 0;
    end
    else begin

        if (btn_set) begin

            //--------------------------------
            // ENTER EDIT MODE
            //--------------------------------
            if (!edit_mode) begin
                case(mode)

                    TIME: begin
                        edit_mode <= 1;
                        edit_enable <= 1;
                        field <= HR;
                    end

                    DATE: begin
                        edit_mode <= 1;
                        edit_enable <= 1;
                        field <= DAY;
                    end

                    ALARM: begin
                        edit_mode <= 1;
                        edit_enable <= 1;
                        field <= HR;
                    end

                endcase
            end

            //--------------------------------
            // INSIDE EDIT MODE
            //--------------------------------
            else begin
                case(mode)

                    // TIME → HR → MIN → EXIT
                    TIME: begin
                        case(field)
                            HR:  field <= MIN;
                            MIN: begin
                                field <= IDLE;
                                edit_mode <= 0;
                                edit_enable <= 0;
                            end
                        endcase
                    end

                    // DATE → DAY → MONTH → EXIT
                    DATE: begin
                        case(field)
                            DAY: field <= MONTH;
                            MONTH: begin
                                field <= IDLE;
                                edit_mode <= 0;
                                edit_enable <= 0;
                            end
                        endcase
                    end

                    // ALARM → HR → MIN → EXIT
                    ALARM: begin
                        case(field)
                            HR: field <= MIN;
                            MIN: begin
                                field <= IDLE;
                                edit_mode <= 0;
                                edit_enable <= 0;
                            end
                        endcase
                    end

                endcase
            end

        end
    end
end



//==================================================
// ALARM CONTROL
//==================================================
always @(posedge clk or posedge rst) begin
    if (rst) begin
        alarm_en <= 0;
        alarm_stop <= 0;
    end
    else begin
        alarm_stop <= 0;

        // toggle alarm ON/OFF
        if (mode == ALARM && btn_act)
            alarm_en <= ~alarm_en;

        // stop alarm only if not editing
        if (mode == ALARM && btn_set && !edit_mode)
            alarm_stop <= 1;
    end
end

always @(*) begin
    alarm_toggle = alarm_en;
end



//==================================================
// INCREMENT LOGIC (UP BUTTON) - Combinatorial
//==================================================
always @(*) begin
    // Default values to avoid latches
    inc_hr = 0;
    inc_min = 0;
    inc_day = 0;
    inc_month = 0;
    inc_alarm_hr = 0;
    inc_alarm_min = 0;

    // Only increment fields if we are actually in EDIT MODE
    if (btn_up && edit_mode) begin
        case(mode)
            TIME: begin
                if (field == HR) inc_hr = 1;
                else if (field == MIN) inc_min = 1;
            end
            DATE: begin
                if (field == DAY) inc_day = 1;
                else if (field == MONTH) inc_month = 1;
            end
            ALARM: begin
                if (field == HR) inc_alarm_hr = 1;
                else if (field == MIN) inc_alarm_min = 1;
            end
        endcase
    end
end

//==================================================
// STOPWATCH CONTROL - Sequential
//==================================================
//always @(posedge clk or posedge rst) begin
//    if (rst) begin
//        sw_running <= 0;
//        sw_start   <= 0;
//        sw_reset   <= 0;
//        sw_pause   <= 0;
//    end
//    else begin
//        // Standard pulse defaults
//        sw_start <= 0;
//        sw_reset <= 0;
//        sw_pause <= 0;

//        if (mode == STOPWATCH) begin
//            // START / STOP Toggle
//            if (btn_act) begin
//                if (!sw_running) begin
//                    sw_start   <= 1;
//                    sw_running <= 1;
//                end else begin
//                    sw_pause   <= 1;
//                    sw_running <= 0;
//                end
//            end

//            // RESET: Only if stopped AND btn_up is pressed
//            // Because edit_mode is 0 in STOPWATCH mode, 
//            // btn_up won't trigger the increment logic above.
//            if (btn_up && !sw_running) begin
//                sw_reset <= 1;
//            end
//        end
//    end
//end


// Stopwatch states
// edge detect
reg act_d;
wire act_rise;

always @(posedge clk) begin
    act_d <= btn_act;
end

assign act_rise = btn_act & ~act_d;

// button lock
reg btn_busy;

// FSM states
localparam SW_IDLE  = 2'd0;
localparam SW_RUN   = 2'd1;
localparam SW_PAUSE = 2'd2;

reg [1:0] sw_state;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        sw_state <= SW_IDLE;
        sw_start <= 0;
        sw_pause <= 0;
        sw_reset <= 0;
        btn_busy <= 0;
    end
    else begin
        sw_start <= 0;
        sw_pause <= 0;
        sw_reset <= 0;

        if (mode == STOPWATCH) begin

            if (act_rise && !btn_busy) begin
                btn_busy <= 1;

                case (sw_state)
                    SW_IDLE: begin
                        sw_start <= 1;
                        sw_state <= SW_RUN;
                    end

                    SW_RUN: begin
                        sw_pause <= 1;
                        sw_state <= SW_PAUSE;
                    end

                    SW_PAUSE: begin
                        sw_reset <= 1;
                        sw_state <= SW_IDLE;
                    end
                endcase
            end

            // release lock
            if (!btn_act)
                btn_busy <= 0;
        end
        else begin
            sw_state <= SW_IDLE;
            btn_busy <= 0;
        end
    end
end

endmodule