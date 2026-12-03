UART Transmitter and Receiver Using Verilog HDL

📌 Project Overview

This project implements a UART (Universal Asynchronous Receiver Transmitter) communication system using Verilog HDL on an FPGA development board.

The design consists of four main modules:

- Baud Rate Generator
- UART Transmitter
- UART Receiver
- UART Top Module

The system transmits 8-bit parallel data through a serial TX line and receives it back through an internally connected RX line (loopback communication). The received data is displayed on eight onboard LEDs.

⚙️ Design Specifications

Parameter| Value
HDL| Verilog
Clock Frequency| 100 MHz
Baud Rate| 9600 bps
TX Clock Enable| 9600 Hz
RX Clock Enable| 16 × Baud Rate
Data Width| 8 bits
Start Bit| 1 bit
Stop Bit| 1 bit
Parity Bit| Not implemented
Communication| Serial UART Loopback
Receiver Sampling| 16× Oversampling

🧩 Project Modules

1. Baud Rate Generator ("baud_rate_generator.v")

This module generates separate clock-enable signals for the UART transmitter and receiver.

Features:

- Input clock frequency: 100 MHz.
- Transmitter baud rate: 9600 bps.
- Receiver sampling rate: 16 × 9600 Hz.
- Uses separate TX and RX counters.
- Generates "tx_en" and "rx_en" enable pulses.

2. UART Transmitter ("transmitter.v")

This module converts 8-bit parallel data into serial data.

Features:

- Accepts 8-bit input data through "data_in".
- Starts transmission when "wr_en" is asserted.
- Transmits data LSB first.
- Uses a four-state FSM:
  - IDLE
  - START
  - DATA
  - STOP
- Generates a "busy" signal during transmission.
- Uses the baud rate enable signal to control transmission timing.

3. UART Receiver ("receiver.v")

This module receives serial data and converts it into 8-bit parallel data.

Features:

- Detects the incoming start bit.
- Uses 16× oversampling.
- Samples each data bit near its middle.
- Receives 8-bit serial data, LSB first.
- Uses a three-state FSM:
  - START
  - DATA
  - STOP
- Stores received data in an internal register.
- Generates a "rdy" signal after reception.
- Uses "rdy_clr" to clear the ready status.

4. UART Top Module ("uart_top.v")

This module integrates all the UART components.

Features:

- Instantiates the baud rate generator.
- Connects the transmitter and receiver.
- Provides internal loopback by connecting transmitter output ("tx_temp") to receiver input ("rx").
- Displays received 8-bit data on FPGA LEDs.
- Provides "busy" and "rdy" status outputs.

🔄 Working Principle

1. An 8-bit input value is selected using FPGA switches.
2. The write-enable button initiates transmission.
3. The baud rate generator provides timing enable pulses.
4. The transmitter converts parallel data into serial data.
5. The transmitted serial data is internally connected to the receiver.
6. The receiver samples the serial input using 16× oversampling.
7. The received serial data is converted back into 8-bit parallel data.
8. The received data is displayed on the eight onboard LEDs.
9. The READY signal indicates that data reception is complete.

📊 UART Data Frame Format

The implemented UART frame contains:

Field| Description
Start Bit| Logic 0
Data Bits| 8 bits
Parity Bit| Not used
Stop Bit| Logic 1

Total: 10 bits per frame.

Data transmission takes place LSB first.

📂 Project Directory Structure

UART-Communication/
│
├── baud_rate_generator.v
├── transmitter.v
├── receiver.v
├── uart_top.v
├── uart_constraints.xdc
└── README.md

🔌 FPGA Pin Configuration

The following pin assignments are defined in the XDC constraints file.

FPGA Input/Output| Signal| Pin
Clock| clk| W5
Reset| rst| U18
Write Enable| wr_en| T17
Ready Clear| rdy_clr| W19
Switch 0| data_in[0]| V17
Switch 1| data_in[1]| V16
Switch 2| data_in[2]| W16
Switch 3| data_in[3]| W17
Switch 4| data_in[4]| W15
Switch 5| data_in[5]| V15
Switch 6| data_in[6]| W14
Switch 7| data_in[7]| W13
LED 0–7| led[0:7]| U16, E19, U19, V19, W18, U15, U14, V14
Status LED| rdy| V13
Status LED| busy| V3

All I/O signals use the LVCMOS33 standard.

🛠️ Tools and Technologies

- Verilog HDL
- Xilinx Vivado Design Suite
- FPGA Development Board
- XDC Constraints

🎯 Key Learning Outcomes

- Understanding UART serial communication.
- Designing transmitter and receiver using Verilog.
- Implementing Finite State Machines.
- Baud rate generation using counters.
- Implementing 16× oversampling in UART reception.
- FPGA pin assignment and hardware implementation.
- Integrating multiple RTL modules.

🚀 Applications

- FPGA-based serial communication.
- Embedded systems.
- Digital communication systems.
- UART protocol implementation and testing.


NAME:J.SAI VENKATA SUPRAJ(25EC01009)
PARTNER:T.S.S.SASIKIRAN(25EC01047)

