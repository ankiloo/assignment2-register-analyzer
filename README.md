# Register and Memory Operations Analyzer

## A. Project overview

This is Assignment 2 in NASM x86-64. The program shows how registers, addressing modes, processor flags and bitwise operations work. It prints nothing: the results are checked in the SASM debugger.

## B. Register organization

General-purpose registers (RAX, RBX, RCX, RDX, RSI, RDI, R8–R15) are used for data and calculations. Smaller registers are parts of bigger ones: RAX is 64 bits, EAX is its low 32 bits, AX its low 16 bits, AH bits 8–15 and AL bits 0–7. RBX, RCX and RDX work the same way.

| Step | RAX after the step |
|---|---|
| mov rax, 0x123456789ABCDEF0 | 0x123456789ABCDEF0 (EAX = 0x9ABCDEF0, AX = 0xDEF0, AH = 0xDE, AL = 0xF0) |
| mov al, 0x55 | 0x123456789ABCDE55 |
| mov ax, 0x1122 | 0x123456789ABC1122 |
| mov eax, 0xAABBCCDD | 0x00000000AABBCCDD |

Writing AL or AX keeps the other bits. Writing EAX clears the upper 32 bits: x86-64 zero-extends every 32-bit result, so the CPU does not depend on the old upper half.

Special-purpose registers:

| Register | Purpose |
|---|---|
| RIP | address of the next instruction |
| RFLAGS | processor flags |
| RSP | top of the stack |
| RBP | base of the stack frame (can also be used as a general register) |
| CS | code segment |
| DS | data segment |
| SS | stack segment |
| ES | extra segment |

RIP grows after each instruction by the length of that instruction in bytes, so the step is not always the same. Jumps, calls and returns set it to a new address. RSP decreases by 8 after `push` and increases by 8 after `pop`.

![task1](docs/screenshots/shot1.png)
![rax_before](docs/screenshots/shot2.png)
![rax_al](docs/screenshots/shot3.png)
![rax_ax](docs/screenshots/shot4.png)
![rax_eax](docs/screenshots/shot5.png)

## C. Addressing modes

- Register: `mov rax, rbx`. Both operands are registers. RAX is the destination, RBX the source.
- Immediate: `mov rcx, 100`, `mov rdx, 0x1234`. The source is a constant inside the instruction.
- Direct: `mov rax, [numbers]`. The address is the label.
- Register indirect: `mov rax, [rbx]`. The address is in RBX.
- Based-indexed: `mov rax, [rbx + rcx*8]`.
- Displacement: `mov rax, [rbx + 8]` and `mov rax, [rbx + rsi*8 + 24]`.

Effective address = base + index × scale + displacement. The scale is 8 because each `dq` element takes 8 bytes.

| Element | Expression | Offset | Value |
|---|---|---|---|
| numbers[0] | [rbx] | 0 | 10 |
| numbers[1] | [rbx + 8] | 8 | 20 |
| numbers[2] | [rbx + rsi*8 + 8], rsi = 1 | 16 | 30 |
| numbers[4] | [rbx + rsi*8 + 24], rsi = 1 | 32 | 50 |

![registers](docs/screenshots/shot6.png)
![memory](docs/screenshots/shot7.png)

## D. Processor flags

ZF is 1 when the result is zero. CF shows an unsigned carry or borrow. SF copies the highest bit of the result. OF shows signed overflow.

| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

- 25 - 25 gives zero, so ZF = 1.
- 3 is smaller than 5, so the CPU needs a borrow: CF = 1. The highest bit of 0xFFFE is 1, so SF = 1.
- 127 is the largest signed 8-bit number. Adding 1 gives 0x80, which means -128, so OF = 1. As unsigned numbers 127 + 1 = 128 fits in 8 bits, so CF = 0.

![ZF](docs/screenshots/shot8.png)
![CF and SF](docs/screenshots/shot9.png)
![OF](docs/screenshots/shot10.png)

## E. Bitwise operations

| Operation | Operand A | Operand B | Result |
|---|---|---|---|
| AND | 0x3C (00111100) | 0x0F (00001111) | 0x0C (00001100) |
| OR | 0x3C (00111100) | 0x0F (00001111) | 0x3F (00111111) |
| XOR | 0x3C (00111100) | 0x0F (00001111) | 0x33 (00110011) |
| NOT | 0x3C (00111100) | — | 0xC3 (11000011) |

- AND gives 1 only if both bits are 1. Bits 2 and 3 stay set.
- OR gives 1 if at least one bit is 1. Bits 0–5 are set.
- XOR gives 1 if the bits differ. Bits 0, 1, 4 and 5 differ.
- NOT inverts every bit. It does not change any flags, by the design of the instruction.

![AND](docs/screenshots/shot11.png)
![OR](docs/screenshots/shot12.png)
![XOR](docs/screenshots/shot13.png)
![NOT](docs/screenshots/not.png)

## F. How to run 

1. Install SASM. In Settings → Build choose NASM and x64.
2. Open `src/register_analyzer.asm`.
3. Press Build and Run, or set breakpoints on the lines marked `[BP ...]` and press Debug.
4. In the debugger turn on Show registers and Show memory.

## G. Reflection

I learned that one register has several sizes and that writing a small part can keep or clear the other bits. Addressing modes let the program build a memory address from a base, an index, a scale and a displacement, which is useful for arrays. Flags tell the program what happened in the last operation, so they are needed for decisions. Bitwise operations are used for masks, permissions and toggling bits.

Challenges: : I wasn't able to open and run SASM on my MacBook. To solve this, I moved my workflow to GitHub Codespaces, where I wrote, assembled, and ran the code directly in the browser terminal.
