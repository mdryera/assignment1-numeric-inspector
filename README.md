# Assignment 1 — Numeric Data Inspector

**Course:** Programming in Assembler  
**Student:** Yerassyl Saduakas  
**Group:** IT-2607  
**University:** Astana IT University  
**Architecture:** x86-64  
**Assembler:** NASM  

## A. Project Overview

The purpose of this assignment is to understand the fundamentals of x86-64 assembly programming, data representation, register operations, and memory management.

The Numeric Data Inspector demonstrates:

- Declaration of different integer data types.
- Transfer of values between memory and CPU registers.
- Basic arithmetic operations.
- Signed and unsigned integer representation.
- Little-endian byte ordering.
- Program verification using SASM and GDB.

## B. Environment and Program Structure

### Development Environment

| Component | Technology |
|---|---|
| Operating System | Windows |
| IDE | SASM |
| Code Editor | Visual Studio Code |
| Assembler | NASM |
| Architecture | x86-64 |
| Syntax | Intel |
| Debugger | GDB |
| Version Control | Git and GitHub |

### Program Structure

The program contains three main sections:

- `.data` — stores initialized variables.
- `.bss` — reserves memory for uninitialized variables and calculation results.
- `.text` — contains executable assembly instructions.

The `global main` directive makes the `main` symbol available to the linker. The `main:` label identifies the beginning of the main function.

Registers provide fast temporary storage inside the CPU, while memory stores variables and calculation results.

## C. Data Representation

### Declared Variables

| Variable | Directive | Size | Initial Value |
|---|---|---:|---|
| byte_value | db | 1 byte | 0x2A |
| word_value | dw | 2 bytes | 0x1234 |
| dword_value | dd | 4 bytes | 0x12345678 |
| qword_value | dq | 8 bytes | 0x1122334455667788 |
| first_number | dq | 8 bytes | 125 |
| second_number | dq | 8 bytes | 8 |
| signed_number | dq | 8 bytes | -37 |

The constant `MULTIPLIER` is declared using `equ` and has a value of 3.

Unlike a variable, a constant declared using `equ` does not reserve a separate memory location and is resolved during assembly.

### Data Sizes

| Data Type | Bits | Bytes |
|---|---:|---:|
| Byte | 8 | 1 |
| Word | 16 | 2 |
| Doubleword | 32 | 4 |
| Quadword | 64 | 8 |

### Number Representation

| Decimal | Binary | Hexadecimal |
|---:|---|---|
| 42 | 00101010 | 0x2A |
| 125 | 01111101 | 0x7D |
| 8 | 00001000 | 0x08 |
| 4660 | 0001001000110100 | 0x1234 |

### Signed Integer Representation

Negative integers are represented using two's complement.

To represent a negative number, the bits of its positive representation are inverted and one is added.

The 64-bit hexadecimal representation of -37 is `0xFFFFFFFFFFFFFFDB`.

After adding 8, the result is -29, represented as `0xFFFFFFFFFFFFFFE3`.

### Little-Endian Representation

The x86-64 architecture uses little-endian byte ordering, which stores the least significant byte at the lowest memory address.

The original value is `0x1122334455667788`.

| Memory Offset | Byte |
|---:|---|
| +0 | 0x88 |
| +1 | 0x77 |
| +2 | 0x66 |
| +3 | 0x55 |
| +4 | 0x44 |
| +5 | 0x33 |
| +6 | 0x22 |
| +7 | 0x11 |

This byte ordering was confirmed using GDB.

## D. Implementation and Results

### Data Transfer Instructions

The program uses the following instructions:

- `MOV` — transfers data between registers and memory.
- `MOVZX` — transfers a smaller unsigned value into a larger register and fills the remaining upper bits with zeros.

The byte and word values are loaded using `MOVZX`.

The doubleword value is loaded into EDX using `MOV`. In x86-64 mode, writing to a 32-bit register automatically clears the upper 32 bits of its corresponding 64-bit register.

The quadword value is loaded directly into R8.

### Register Verification

| Register | Expected Value | Actual Value | Status |
|---|---|---|---|
| RAX | 0x2A | 0x2A | Passed |
| RCX | 0x1234 | 0x1234 | Passed |
| RDX | 0x12345678 | 0x12345678 | Passed |
| R8 | 0x1122334455667788 | 0x1122334455667788 | Passed |
| R9 | 125 | 125 | Passed |
| R10 | 8 | 8 | Passed |

### Memory Verification

| Variable | Expected Value | Actual Value | Status |
|---|---|---|---|
| byte_copy | 42 | 42 | Passed |
| word_copy | 4660 | 4660 | Passed |
| dword_copy | 305419896 | 305419896 | Passed |
| qword_copy | 0x1122334455667788 | 0x1122334455667788 | Passed |
| first_copy | 125 | 125 | Passed |
| second_copy | 8 | 8 | Passed |

The complete 64-bit value of `qword_copy` was verified directly using GDB because the SASM memory panel displayed only its lower 32 bits.

### Arithmetic Instructions

| Instruction | Description |
|---|---|
| ADD | Adds two integer values |
| SUB | Subtracts one integer value from another |
| IMUL | Performs signed integer multiplication |
| DIV | Performs unsigned integer division |
| XOR | Clears a register when used with identical operands |

Before unsigned division, RDX is cleared using `xor rdx, rdx`. The dividend is stored in RDX:RAX, and the divisor is stored in RCX.

After division, RAX contains the quotient and RDX contains the remainder.

### Arithmetic Results

| Operation | Calculation | Expected | Actual | Status |
|---|---|---:|---:|---|
| Addition | 125 + 8 | 133 | 133 | Passed |
| Subtraction | 125 - 8 | 117 | 117 | Passed |
| Multiplication | 125 × 8 | 1000 | 1000 | Passed |
| Division quotient | 125 / 8 | 15 | 15 | Passed |
| Division remainder | 125 mod 8 | 5 | 5 | Passed |
| Signed addition | -37 + 8 | -29 | -29 | Passed |

All arithmetic results are stored in separate variables in the `.bss` section.

### Program Verification

The program was successfully assembled and executed in SASM. Register values, memory contents, arithmetic results, and integer representations were verified using the debugger and GDB commands.

All performed verification checks produced the expected results.

### Screenshots

#### 1. Successful Program Execution

![Successful execution](docs/screenshots/succesful_execution.png)

#### 2. Register Values

![Register values](docs/screenshots/register_values.png)

#### 3. Memory Values

![Memory values](docs/screenshots/memory_values.png)

#### 4. Little-Endian Representation

![Little-endian representation](docs/screenshots/little_endian.png)

#### 5. Arithmetic Results

![Arithmetic results](docs/screenshots/arithmetic_results.png)

#### 6. Signed Integer Representation

![Signed representation](docs/screenshots/signed_representation.png)

## E. Instructions to Assemble and Run

1. Install and launch SASM.
2. Open the Settings menu.
3. Select NASM as the assembler.
4. Configure the execution mode to x64.
5. Open `src/numeric_inspector.asm`.
6. Select Build and Run.
7. Confirm that the program executes successfully.
8. Start the debugger.
9. Set breakpoints after the data transfer operations and before program termination.
10. Inspect register values and memory contents.

The program does not require keyboard input or formatted console output. Its results are inspected through the debugger.

## F. Reflection

During this assignment, I learned how different integer data types are represented in memory and how the processor uses registers to perform calculations. I also learned how to transfer data between registers and memory using MOV and MOVZX, and how to implement arithmetic operations directly using assembly instructions.

One of the main challenges was selecting the correct instruction and operand size. Another challenge was verifying 64-bit memory values because the SASM memory panel displayed only part of the value. Using GDB helped me inspect the complete memory contents. Compared with high-level programming languages, assembly requires more attention to registers, memory addresses, operand sizes, and individual processor instructions.

## G. Data Representation Analysis

### 1. Binary, Decimal, and Hexadecimal Number Systems

Binary uses base 2 and contains the digits 0 and 1. Decimal uses base 10 and contains digits from 0 to 9. Hexadecimal uses base 16 and contains digits from 0 to 9 and letters from A to F.

Hexadecimal provides a compact representation of binary data because one hexadecimal digit corresponds to four binary bits.

### 2. Conversion of Decimal 42

42 = 32 + 8 + 2.

Therefore:

- Decimal: 42
- Binary: 00101010
- Hexadecimal: 0x2A

### 3. Data Type Sizes

A byte contains 8 bits, a word contains 16 bits, a doubleword contains 32 bits, and a quadword contains 64 bits.

### 4. Signed and Unsigned Integers

Unsigned integers represent zero and positive values. Signed integers represent negative values, zero, and positive values.

For an n-bit integer, the unsigned range is from 0 to 2^n - 1. The signed two's complement range is from -2^(n-1) to 2^(n-1) - 1.

### 5. Two's Complement

Two's complement represents negative integers by inverting the bits of the corresponding positive value and adding one.

For example, the 8-bit representation of 29 is 00011101. After inverting the bits and adding one, the representation of -29 becomes 11100011.

### 6. Little-Endian Byte Ordering

Little-endian ordering is a design convention of the x86 architecture that has been preserved for compatibility in x86-64.

It places the least significant byte at the lowest memory address.

For `qword_value`, the bytes are stored in the following order, from the lowest to the highest address:

`88 77 66 55 44 33 22 11`

This order was confirmed using GDB.

### 7. CPU Registers and Memory Locations

A CPU register is a small and fast storage location inside the processor. A memory location is an addressable storage area used to hold program data.

Registers are used directly by processor instructions, while memory operands refer to stored data through memory addresses.

### 8. Loading Values Using MOVZX

MOVZX copies a smaller unsigned value into a larger register and fills the remaining upper bits with zeros.

For example, loading 0x2A into RAX using MOVZX produces the 64-bit value `0x000000000000002A`.

### 9. Difference Between MOV and MOVZX

MOV transfers data between compatible operands without explicitly performing zero extension.

MOVZX copies a smaller operand into a larger register and explicitly fills its upper bits with zeros.

In x86-64, writing to a 32-bit general-purpose register using MOV also automatically clears the upper 32 bits of the corresponding 64-bit register.

### 10. Instruction Pointer and General-Purpose Registers

The instruction pointer, RIP, identifies the address of the next instruction to be executed.

General-purpose registers store operands, addresses, temporary values, and calculation results.

During program execution, the processor fetches, decodes, and executes instructions while updating the instruction pointer and relevant registers.

## Conclusion

The Numeric Data Inspector successfully demonstrates data declaration, register operations, memory transfers, arithmetic instructions, little-endian byte ordering, and signed integer representation in x86-64 assembly.

All tested register values, memory contents, and arithmetic results matched their expected values.