# Assignment 1 — Numeric Data Inspector

## A. What I did

I used assembly to copy numbers from memory to registers and back. Then I did some math with 125, 8 and -37. I checked the answers in the SASM debugger.

## B. How the program works

I ran the program in SASM using NASM in 64-bit mode with Intel syntax.

- `.data` holds the starting numbers.
- `.bss` has space for the copies and answers.
- `.text` contains the instructions.

The program starts my code at `main`. The instruction pointer (RIP) keeps track of which instruction comes next.

A register is a small storage space inside the CPU. I used registers like RAX to work with numbers. I saved each answer in memory so I could use RAX again without losing the answer.

## C. How numbers are stored

Binary uses 0 and 1. Decimal uses digits from 0 to 9. Hexadecimal also uses the letters A to F. For example, 42 in decimal is `00101010` in binary and `0x2A` in hex.

I used four sizes in my code.

- `db` stores a byte (8 bits). I used it for `byte_value` = `0x2A`.
- `dw` stores a word (2 bytes or 16 bits). I used it for `word_value` = `0x1234`.
- `dd` stores a doubleword (4 bytes or 32 bits). I used it for `dword_value` = `0x12345678`.
- `dq` stores a quadword (8 bytes or 64 bits). I used it for `qword_value` = `0x1122334455667788` and for the numbers 125, 8 and -37.

A variable has a place in memory and its value can change. `MULTIPLIER equ 3` gives the number 3 a name. It does not take up a separate space in memory.

Unsigned numbers can be zero or positive. Signed numbers can also be negative. To get -37 in two’s complement, I write 37 in binary, flip every bit and add 1. In 64-bit hex, this gives `0xFFFFFFFFFFFFFFDB`.

The x86-64 processor uses little-endian order to stay compatible with older x86 processors. This means the lowest byte comes first. For `qword_value`, the bytes in memory are `88 77 66 55 44 33 22 11`.

## D. What I checked

### Copying numbers

`MOV` copies a value. For example, `mov r9, [first_number]` puts 125 into R9. The brackets mean the CPU reads the number from memory.

I used `MOVZX` to copy a byte and a word into 64-bit registers. It fills the extra bits with zeros. For the 32-bit value I wrote to EDX, which also clears the top 32 bits of RDX.

I checked the registers before the first addition. RAX held 42, R9 held 125, R10 held 8 and R11 held -37.

![Registers before addition](docs/screenshots/copies.png)

I used `x/7gx &copy_byte` in GDB to check all seven copies in memory. They matched the original numbers.

![Seven copies in memory](docs/screenshots/memory.png)

### Calculations

I started with 125 each time. I used `ADD` to add 8, `SUB` to subtract 8 and `IMUL` to multiply by 8.

Before `DIV`, I put 125 in RAX and cleared RDX because the CPU uses both registers for the number being divided. I divided by 8 and got 15 in RAX and a remainder of 5 in RDX.

![Division in SASM](docs/screenshots/division.png)

I also added 8 to -37. R11 showed -29, or `0xFFFFFFFFFFFFFFE3` in hex.

![Negative result in R11](docs/screenshots/signed.png)

### Expected and actual results

I used `x/6gd &sum_result` to read the six answers from memory. All six matched what I expected.

- 125 + 8 — expected 133, got 133.
- 125 - 8 — expected 117, got 117.
- 125 × 8 — expected 1000, got 1000.
- 125 ÷ 8 — expected 15, got 15.
- Remainder — expected 5, got 5.
- -37 + 8 — expected -29, got -29.

![Answers in memory](docs/screenshots/results.png)

## E. How to run it

1. Open SASM and select NASM and x64 mode.
2. Open [src/numeric_inspector.asm](src/numeric_inspector.asm). Build and run it. The console stays empty because the program saves the answers in memory.
3. Set breakpoints on the first `mov rax, r9`, on `mov [quotient], rax` and on `xor eax, eax`.
4. Start debugging. Check the starting values at the first stop and the division result at the second.
5. At the last stop, run the two GDB commands from section D to see the copies and answers.

## F. Reflection

When I stopped on `div r10`, RDX was still 0. I took one more step and saw 15 in RAX and 5 in RDX. That helped me understand that the highlighted line was the next instruction to run.

In a high-level language, I can use / and % to get the two answers. In assembly, I had to check which register held each answer and save both in memory before using the registers again.
