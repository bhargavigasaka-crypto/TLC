# Traffic Light Controller using Verilog

## Overview

This project implements a **Traffic Light Controller** using Verilog HDL based on a **Finite State Machine (FSM)**. The controller manages traffic lights for a highway and a side road by cycling through four predefined states.

## Features

- Finite State Machine (FSM)
- Highway and Side Road Control
- Clock-driven state transitions
- Reset functionality
- GTKWave simulation support

## Inputs

| Signal | Description |
|---------|-------------|
| clk | System Clock |
| reset | Reset Signal |

## Outputs

| Signal | Description |
|---------|-------------|
| highway[2:0] | Highway Traffic Lights |
| side[2:0] | Side Road Traffic Lights |

### Light Encoding

| Binary | Light |
|--------|-------|
|001|Green|
|010|Yellow|
|100|Red|

## State Diagram

| State | Highway | Side Road |
|------|----------|-----------|
|S0|Green|Red|
|S1|Yellow|Red|
|S2|Red|Green|
|S3|Red|Yellow|

The sequence repeats continuously.

## Project Files

- `traffic_light_controller.v` – Verilog source
- `traffic_light_controller_tb.v` – Testbench
- `traffic_light_controller.vcd` – Waveform
- `simulation_result.png` – Waveform screenshot

## Simulation

Compile:

```bash
iverilog -o traffic traffic_light_controller.v traffic_light_controller_tb.v
```

Run:

```bash
vvp traffic
```

View waveform:

```bash
gtkwave traffic_light_controller.vcd
```

## Applications

- Smart traffic intersections
- Embedded traffic control systems
- FPGA-based controllers
- Digital system design