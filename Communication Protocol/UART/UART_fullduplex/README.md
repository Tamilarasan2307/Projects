# UART Full Duplex using Verilog

**Project Description**

This project implements UART Full Duplex communication using Verilog HDL.

It uses two devices, where each device has its own UART transmitter and receiver. Both devices can send and receive 8-bit data simultaneously.

**Features**

- UART Transmitter
- UART Receiver
- Full Duplex communication
- Independent start signals for both devices
- Simultaneous data transmission
- Testbench verification

**Communication**

- Device A TX → Device B RX
- Device B TX → Device A RX

**Simulation Results**

| Device | Transmitted Data | Received Data |
|---|---|---|
| A → B | 10100101 | 10100101 |
| B → A | 11110000 | 11110000 |
| A → B | 11111111 | 11111111 |
| B → A | 00000000 | 00000000 |

**Tools Used**

- Verilog HDL
- EDA Playground
- Icarus Verilog
- EPWave

**Note**

This is a basic learning implementation. Each data bit is transmitted and sampled on consecutive clock cycles. Baud-rate generation and proper UART bit timing are not implemented.

