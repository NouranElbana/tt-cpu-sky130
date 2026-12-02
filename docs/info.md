# How it works

This project is a custom 8-bit CPU in Verilog, designed using the SKY130 process design kit (PDK) and the LibreLane ASIC design flow.

The processor uses a 16-bit instruction format and consists of:
- **Program counter (PC):** Selects the next instruction and supports jump operations.
- **Instruction ROM:** Stores a 16-instruction program.
- **Instruction decoder:** Extracts the opcode, register addresses, immediate values, and jump addresses.
- **Control unit:** Generates the signals controlling register writes, memory operations, ALU functions, and program execution.
- **Register file:** Contains eight 8-bit general-purpose registers (R0–R7).
- **Arithmetic Logic Unit (ALU):** Supports arithmetic, bitwise logic, and shift operations.
- **Data memory:** Contains eight 8-bit memory locations, providing 64 bits of storage and supporting LOAD and STORE instructions.

During operation, the program counter addresses the instruction ROM. The instruction decoder identifies the required operation, and the control unit generates the appropriate control signals. The CPU reads operands from its register file, performs the selected operation, and writes results back to the destination register where required.
Memory instructions transfer data between the register file and data memory. Jump instructions modify the program counter to change the execution sequence.

The design uses a Tiny Tapeout 1×1 tile. The RTL was synthesised and physically implemented using LibreLane and the SKY130 PDK.

# How to test

The CPU executes its program from its internal instruction ROM.
1. Provide a clock signal through the dedicated `clk` input.
2. Assert reset by driving `rst_n` low, then release reset by driving it high.
3. Observe the program counter on the eight dedicated output pins `uo_out[7:0]`.
4. Observe the ALU result on the eight bidirectional pins `uio_out[7:0]`, configured as outputs.
5. Apply successive clock cycles to execute the stored instructions.

The program counter and ALU result can be inspected using a logic analyser, digital simulator, or suitable digital input hardware.

The project includes RTL and gate-level simulation workflows. These provide a basis for verifying CPU operation, although additional instruction-level assertions are needed to comprehensively validate the processor.

# External hardware

No external memory or peripheral hardware is required for the internal CPU program.
