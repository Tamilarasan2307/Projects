# SPI Communication using Verilog

## Overview
This project implements SPI (Serial Peripheral Interface) communication using Verilog HDL.

SPI is a synchronous serial communication protocol used to transfer data between devices. It supports sending and receiving data through serial communication lines.

## Project Structure

### 1. SPI Transmitter
- Transmits 8-bit data serially from Master to Slave.
- Supports MSB-first data transmission.
- Uses SCK to control data transfer.
- Includes four SPI modes:
  - Mode 0
  - Mode 1
  - Mode 2
  - Mode 3

### 2. SPI Receiver
- Receives 8-bit serial data from the Master.
- Converts serial data into parallel data.
- Uses the SPI clock for data reception.

### 3. SPI Full Duplex
- Supports simultaneous data transmission and reception.
- Master sends data to Slave through MOSI.
- Master receives data from Slave through MISO.
- Transfers data in both directions at the same time.

## SPI Signals

| Signal | Description |
|---|---|
| MOSI | Master Out Slave In |
| MISO | Master In Slave Out |
| SCK | Serial Clock |
| SS | Slave Select |

## Tools Used
- Verilog HDL
- Xilinx Vivado
- EDA Playground
- Icarus Verilog
- EPWave

## Verification
The designs are tested using Verilog testbenches to check data transmission, reception and full-duplex communication.

## Learning Outcomes
- Understanding SPI communication.
- Designing serial data transmission and reception.
- Working with clock generation and timing.
- Implementing full-duplex communication.
- Verifying RTL designs through simulation.
