# VHDL Coursework

Projects and testbenches of my FPGA projects designed using Digilent Basys3 Board and written in VHDL using Vivado.

---

## Project 1: 8-bit Parity Generator

This project implements a digital circuit that generates the parity bit for an 8-bit input word.

The input word is provided using switches **SW0–SW7** on the FPGA development board. The circuit evaluates the number of logic high bits (“1s”) in the input.

The result is displayed on an LED display using the following symbols:
- **E (Even)** – indicates an even number of logic “1s”
- **O (Odd)** – indicates an odd number of logic “1s”

---

## Project 2: Bit Counter with 7-Segment Display

This project implements a combinational logic circuit that determines the number of active inputs.

The inputs are connected to switches **SW0–SW3**. The circuit counts how many of these switches are set to logic high (“1”).

The result is displayed on a 7-segment LED display as a decimal digit (0–4).

---

## Project 3: 3-bit Gray Code Counter

This project implements a **3-bit counter operating in Gray code**.

### Inputs:
- **BTNC (center button)** – clock signal (*clk_i*)
- **BTNR (right button)** – asynchronous reset (*rst_i*)

### Outputs:
- **LD0** – Gray code bit 0 (*led_o(0)*)
- **LD1** – Gray code bit 1 (*led_o(1)*)
- **LD2** – Gray code bit 2 (*led_o(2)*)

---

## Project 4: 4-bit Johnson Counter

This project implements a 4-bit Johnson (twisted ring) counter.

### Inputs:
- **BTNC (center button)** – clock signal (*clk_i*)
- **BTNR (right button)** – asynchronous reset (*rst_i*)

### Outputs:
- **LD0** – Johnson counter bit 0 (*led_o(0)*)
- **LD1** – Johnson counter bit 1 (*led_o(1)*)
- **LD2** – Johnson counter bit 2 (*led_o(2)*)
- **LD3** – Johnson counter bit 3 (*led_o(3)*)

---

## Project 5: Stopwatch (Hundredths of a Second Resolution)

This project implements a digital stopwatch with a resolution of 0.01 seconds.

The system is controlled using a single button:
- **BTNC (start_stop_button_i)** cycles through modes:
  - **START → STOP → RESET → START → ...**

The measured time is displayed in the format:
- **SS.DD**
  - **SS** – seconds
  - **DD** – hundredths of a second

If the measured time exceeds 59.99 seconds, an overflow condition is indicated using: "--.--"
