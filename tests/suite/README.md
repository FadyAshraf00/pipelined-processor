# Regression suite: 500 programs

Every program runs on the processor in ModelSim. Its result is compared
with a golden model (an instruction-by-instruction Python simulator of the
ISA). Each program runs in both the static and the dynamic prediction build,
with and without a hardware interrupt.

## Files
| File | What it is |
|---|---|
| `programs/NNN_*.asm` | the 500 programs. The header of each file lists the expected registers, SP, flags and OUT values |
| `programs/NNN_*.mem` | the same programs assembled by `Assembler.py`, ready for `mem load` |
| `golden.py` | golden model of the ISA |
| `kernels.py` | 69 algorithm problems, each with a plain-Python reference answer |
| `generate.py` | builds the 500 programs and checks the golden model against the Python answers |
| `tb_suite.vhd` | testbench: IN.PORT value, hardware-interrupt cycle, log of every OUT value |
| `run_suite.py` | compiles the RTL, runs every program in ModelSim, compares, writes `report.txt` |
| `coverage.py` | what the suite exercises: instruction counts, dependency distances, load-use pairs, flag-to-branch distances; writes `coverage.txt` |

## Programs
- **001–360: algorithm problems.** 69 classic problems from problem-solving sites, each with new random inputs per program:
  - Sum/Max/Min, Linear/Binary Search, Bubble/Insertion/Selection Sort
  - Fibonacci and Factorial (iterative and recursive), GCD/LCM, Fast Power, Prime Check, Sieve
  - Bit tricks, Collatz, Digit Sum, Reverse Integer, Integer Square Root
  - Kadane, Two Sum, Majority Element, Move Zeroes, Remove Duplicates, Merge Sorted Arrays
  - Valid Parentheses, Tower of Hanoi, Climbing Stairs, Coin Change, LIS, Knapsack
  - Matrix Add/Multiply/Transpose, Single Number, Hamming Distance, Missing Number, Stock, Rotate, Histogram, Gray Code, Inversions, Caesar, String Compare, Pascal Row
  - Codeforces-style problems: 4A, 50A, 69A, 160A, 231A, 266A, 282A, 546A, 617A

  Each problem appears in several code variants:
  - **v0:** plain
  - **v1:** NOP padding
  - **v2:** register renaming
  - **v3:** renaming plus heavy padding
  - **v4:** renaming plus INT instructions at random points
  - **v5:** all of the above

  The padding changes every producer-to-consumer distance, so the same algorithm exercises different forwarding paths and stalls.
- **361–430: hazard matrices.** Every producer (ALU ops, LDM, MOV, SWAP, LDD, POP, IN, writes to R0 that are read back) is followed by 0–3 fillers and then a consumer in every slot. The slots are Rsrc1, Rsrc2, SWAP's second move, store data, address base, PUSH and OUT. The programs also cover:
  - flag producer → JZ/JN/JC (sometimes with an INT in between)
  - CALL and RET next to producers and loads
- **431–500: random stress.** Random instruction mixes with bounded loops, forward branches, subroutines, PUSH/POP blocks and INT.

## Running it
```powershell
python generate.py
```
```powershell
python run_suite.py
```
`run_suite.py` options:
- `--only 0[0-4]` runs only programs whose name matches the pattern
- `--modes static` runs one build only
- `--no-hw` skips the hardware-interrupt runs

To look at one program by hand with the project's own scripts, from `Phase2/sim`:
```
do run.do ../tests/suite/programs/123_xxx.mem <IN.PORT hex>
```

## What is compared
**Run without an interrupt:** R0–R7, SP, flags, every OUT value in order, and all 4096 memory words.

**Run with a hardware interrupt:** the interrupt fires at a random cycle while the program runs. Results must be the same as without it, and the handler's counter M[EF0] must be 1. The stack area F00–FFF is not compared, since it holds the pushed return address.

## Design choices the golden model assumes
- R0 is an ordinary register. The programs keep it at 0 and use it as a zero base; the hazard programs write R0, read it back, then reset it with LDM R0, 0. The interrupt handlers save R0 and zero it.
- Immediates and offsets are sign-extended from 16 bits. The spec does not say; confirm with the TA if test programs use LDM values of 8000 or more.
- SUB and CMP set C on a borrow.
- SHL and SHR set C to the last bit shifted out.
- The word pushed by INT and the hardware interrupt holds the flags in bits 31..29.
