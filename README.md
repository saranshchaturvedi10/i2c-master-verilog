# I2C Master Controller in Verilog

A small I2C master transmitter written in Verilog, with a slave model and a
self-checking testbench. Built from scratch as a learning project, simulated
with Icarus Verilog on macOS (Apple Silicon).

## What it does
- Generates I2C START and STOP conditions
- Shifts out 8 data bits MSB-first, one SCL pulse per bit
- Releases SDA for the 9th clock and samples the slave's ACK
- SDA is modeled as a wired-AND (open-drain bus with pull-up)
- Self-checking testbench sends 3 bytes and prints PASS/FAIL

## Project steps
| Folder | What it contains |
|--------|------------------|
| day1 | 4-bit counter with reset (tool check) |
| day2 | 8-bit shift register (parallel to serial) |
| day3 | Hand-written START / data bit / STOP waveform |
| day4 | State machine that generates START and STOP |
| day5 | Master that sends 8 data bits |
| day6 | Master with ACK bit and slave model |
| day7 | Slave that stores the received byte + self-checking testbench |

## How to run (final version)
    brew install icarus-verilog
    cd day7
    iverilog -o sim i2c_master.v i2c_slave.v i2c_check_tb.v
    vvp sim

Expected output:

    PASS: sent a5, slave got a5, ACK = 1
    PASS: sent 3c, slave got 3c, ACK = 1
    PASS: sent ff, slave got ff, ACK = 1
    ALL TESTS PASSED

## Verification
The testbench was also checked against an injected bug (slave samples only
7 of 8 bits). It correctly reported FAIL for all three bytes, then PASS
again after the fix.

## Not done yet / future work
- Multi-byte transfers, repeated START, clock stretching
- Slave address phase and read transfers
- Analog model of the bus (pull-up resistor vs rise time) in ngspice
- I3C extension

## Waveforms

### START, 8 data bits, ACK, STOP
![I2C transfer with ACK](screenshots/day6_ack.png)

### Self-checking testbench output
![PASS and FAIL runs](screenshots/day7_pass_fail.png)

### Earlier steps
![Shift register](screenshots/day2_shift_reg.png)
![START and STOP](screenshots/day3_start_stop.png)
![State machine](screenshots/day4_state_machine.png)
![8-bit transfer](screenshots/day5_8bit_transfer.png)
