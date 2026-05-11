module top_module (

    input clk,
    input rst,

    input btn_mode,
    input btn_set,
    input btn_up,
    input btn_act,

    output [6:0] seg1,
    output [6:0] seg2,
    output [3:0] an1,
    output [3:0] an2
);

//--------------------------------
// CLOCK DIVIDER
//--------------------------------
wire tick_1Hz, tick_100Hz;
clock_divider cd(clk, rst, tick_1Hz, tick_100Hz);

//--------------------------------
// DEBOUNCE
//--------------------------------
wire mode_pulse, set_pulse, up_pulse, act_pulse;

debounce db0(clk, rst, btn_mode, mode_pulse);
debounce db1(clk, rst, btn_set,  set_pulse);
debounce db2(clk, rst, btn_up,   up_pulse);
debounce db3(clk, rst, btn_act,  act_pulse);

//--------------------------------
// MODE CONTROLLER
//--------------------------------
wire [2:0] mode;

mode_controller mc(
    .clk(clk),
    .rst(rst),
    .mode_btn(mode_pulse),
    .tick_1Hz(tick_1Hz),
    .mode(mode)
);

//--------------------------------
// EDIT CONTROLLER
//--------------------------------
wire inc_hr, inc_min, inc_day, inc_month;
wire inc_alarm_hr, inc_alarm_min;
wire alarm_toggle;
wire sw_start, sw_reset, sw_pause;
wire alarm_stop;
wire edit_enable;

edit_controller ec(
    clk, rst,
    mode,
    set_pulse,
    up_pulse,
    act_pulse,

    edit_enable,

    inc_hr,
    inc_min,
    inc_day,
    inc_month,

    inc_alarm_hr,
    inc_alarm_min,
    alarm_toggle,

    sw_start,
    sw_reset,
    sw_pause,
    alarm_stop
);

//--------------------------------
// TIME KEEPER
//--------------------------------
wire [5:0] sec, min;
wire [4:0] hrs;
wire day_tick;

time_keeper tk(
    clk, tick_1Hz, rst,
    inc_hr, inc_min,
    sec, min, hrs, day_tick
);

//--------------------------------
// CALENDAR
//--------------------------------
wire [4:0] day;
wire [3:0] month;
wire [6:0] year;

calendar_keeper cal(
    clk, day_tick, rst,
    inc_day, inc_month,
    day, month, year
);

//--------------------------------
// ALARM
//--------------------------------
wire [4:0] alarm_hrs;
wire [5:0] alarm_min;
wire alarm_signal;

alarm_module al(
    clk, tick_1Hz, rst,
    hrs, min,
    inc_alarm_hr, inc_alarm_min,
    alarm_toggle,
    alarm_stop,
    alarm_hrs, alarm_min, alarm_signal
);

//--------------------------------
// STOPWATCH
//--------------------------------
wire [6:0] sw_min;
wire [5:0] sw_sec;
wire [6:0] cs;

stopwatch sw(
    clk, tick_100Hz, rst,
    sw_start,
    sw_reset,
    sw_pause,
    sw_min, sw_sec, cs
);

//--------------------------------
// DISPLAY SELECTOR
//--------------------------------
wire [3:0] L3,L2,L1,L0;
wire [3:0] R3,R2,R1,R0;

display_selector ds(
    mode,
    hrs, min, sec,
    day, month,
    alarm_hrs, alarm_min,
    sw_min, sw_sec, cs,
    L3,L2,L1,L0,
    R3,R2,R1,R0
);

//--------------------------------
// LEFT DISPLAY (MAIN DATA)
//--------------------------------
wire [3:0] digit1;

display_mux4 mux1(
    clk, rst,
    L3,L2,L1,L0,
    an1,
    digit1
);

seven_segment_decoder dec1(digit1, seg1);

//--------------------------------
// RIGHT DISPLAY (MODE / EXTRA)
//--------------------------------
wire [3:0] digit2;

display_mux4 mux2(
    clk, rst,
    R3,R2,R1,R0,
    an2,
    digit2
);

seven_segment_decoder dec2(digit2, seg2);

endmodule


