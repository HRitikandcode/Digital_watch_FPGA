# FPGA Based Multifunction Digital Watch

## Overview

This project implements a multifunction digital watch system using **Verilog HDL** on a **Spartan-7 FPGA** board. The system integrates real-time clock, calendar, alarm, stopwatch, and multiplexed 7-segment display control using modular RTL design techniques.

The project demonstrates practical FPGA-based digital system design concepts including:

* Finite State Machines (FSM)
* Clock division
* Sequential and combinational logic
* Push-button debouncing
* Display multiplexing
* Real-time timing systems

---

# Features

## Real-Time Clock

* Displays time in HH:MM:SS format
* 24-hour format operation
* Accurate timing using 1 Hz clock pulse

## Calendar

* Displays month and date
* Automatic day rollover
* Month progression support

## Alarm System

* User-configurable alarm
* Alarm enable/disable control
* Manual alarm stop function

## Stopwatch

* Centisecond precision
* Start / Pause / Reset functionality
* 100 Hz timing operation

## User Interface

* Push-button based control
* FSM-based mode switching
* Stable button handling using debounce circuits

## Display System

* Multiplexed 7-segment displays
* Multiple operating modes
* Mode indication support

---

# System Modes

| Mode      | Function                       |
| --------- | ------------------------------ |
| TIME      | Displays current time          |
| DATE      | Displays calendar              |
| ALARM     | Alarm configuration and status |
| STOPWATCH | Stopwatch operation            |

Mode transition sequence:

```text
TIME → DATE → ALARM → STOPWATCH → TIME
```

---

# Hardware Used

| Component  | Description          |
| ---------- | -------------------- |
| FPGA Board | Spartan-7 FPGA       |
| Display    | 7-Segment Display    |
| Input      | Push Buttons         |
| Clock      | 100 MHz System Clock |

---

# Software & Tools

| Tool                | Purpose                       |
| ------------------- | ----------------------------- |
| Vivado Design Suite | Synthesis and Implementation  |
| Verilog HDL         | Hardware Description Language |
| Xilinx Simulator    | Functional Simulation         |

---

# Project Architecture

The project consists of the following modules:

## 1. Clock Divider

Generates:

* 1 Hz pulse for clock/calendar
* 100 Hz pulse for stopwatch

## 2. Mode Controller

FSM-based mode switching controller.

## 3. Time Keeper

Maintains:

* Hours
* Minutes
* Seconds

## 4. Calendar Keeper

Maintains:

* Day
* Month
* Year

## 5. Alarm Module

Compares current time with alarm time and activates alarm signal.

## 6. Stopwatch Module

Implements:

* Start
* Pause
* Reset
* Centisecond counting

## 7. Debounce Module

Filters mechanical button bouncing and generates clean pulses.

## 8. Edit Controller

Handles:

* Time editing
* Date editing
* Alarm setting
* Stopwatch control

## 9. Display Selector

Selects display data according to active mode.

## 10. Display Multiplexer

Controls multiple 7-segment displays using time multiplexing.

## 11. Seven Segment Decoder

Converts binary values into display patterns.

## 12. Top Module

Integrates all modules into a complete FPGA system.

---

# Display Formats

| Mode      | Display Format |
| --------- | -------------- |
| TIME      | HH:MM / SS:t   |
| DATE      | MM:DD / SS:D   |
| ALARM     | HH:MM / SS:A   |
| STOPWATCH | MM:SS / CC:S   |

---

# Stopwatch Operation

Single-button stopwatch control:

| Press Count | Action |
| ----------- | ------ |
| 1st Press   | Start  |
| 2nd Press   | Pause  |
| 3rd Press   | Reset  |

---

# FSM Design

The system uses Finite State Machines (FSMs) for:

* Mode switching
* Stopwatch control
* User interaction logic

---

# Debounce Logic

Push-button inputs are passed through:

* Synchronizer
* Stability counter
* Edge detector

This ensures reliable hardware operation.

---

# Simulation & Verification

The project was verified using:

* Functional simulation
* RTL analysis
* FPGA hardware testing

Verified operations:

* Time counting
* Mode switching
* Stopwatch operation
* Alarm triggering
* Display multiplexing

---

# Learning Outcomes

This project provides hands-on experience in:

* Verilog HDL coding
* FPGA-based RTL design
* FSM implementation
* Hardware debugging
* Timing synchronization
* Display interfacing
* Digital system integration

---

# Future Improvements

Possible future enhancements:

* RTC IC integration
* OLED/LCD display
* Bluetooth synchronization
* Mobile app interface
* Temperature sensor
* Lap timer support
* Low-power optimization

---

# References

1. David Harris, Sarah Harris – Digital Design and Computer Architecture
2. Samir Palnitkar – Verilog HDL
3. Pong P. Chu – FPGA Prototyping by Verilog Examples
4. Xilinx Vivado Documentation
5. FPGA4Student Tutorials
6. Nandland FPGA Tutorials

---

# Author

FPGA Based Multifunction Digital Watch Project
Implemented using Verilog HDL on Spartan-7 FPGA.
