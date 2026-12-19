# 6-Stage Pipelined Processor

A 32-bit RISC-like pipelined processor written in VHDL, with its own assembler,
testbench and regression suite. Computer Architecture (CMPS 301) project, Phase 2.

![Processor design](Arch%20project.drawio.svg)

## Features

- Six pipeline stages: **IF → ID → EX1 → EX2 → MEM → WB**
- Eight 32-bit general-purpose registers (R0–R7), PC, SP and a C/N/Z flag register
- One memory of 4096 × 32-bit words for both instructions and data
- Data forwarding and a hazard detection unit
- Static *not-taken* branch prediction, or 2-bit dynamic prediction
  (`DYNAMIC_PREDICTION` generic)
- Software interrupts (`INT`, `RTI`) and a hardware interrupt input

## Repository layout

| Path | Contents |
|---|---|
| `rtl_backup_original/` | The processor. Top level is `processor.vhd`; stages are in `stages/`, pipeline registers in `pipeline registers/` |
| `sim/` | `compile.do`, `run.do` and the processor testbench `tb_processor.vhd` |
| `tb/` | Unit testbenches |
| `tests/` | Assembly test programs |
| `tests/suite/` | Regression suite of 500 programs ([details](tests/suite/README.md)) |
| `Assembler.py` | Assembler: `.asm` → `.mem` |
| `Arch project.drawio.svg` | Design schematic (editable in draw.io) |

## Requirements

- ModelSim (or QuestaSim) with VHDL-2008 support
- Python 3

## Getting started

Assemble a program (run from the repository root):

```
python Assembler.py tests/branch.asm
```

This writes `tests/branch.mem`. Add `-l` to print a listing, or `--dec` to read
plain numbers as decimal (the default is hex).

Then, in ModelSim, change to the `sim` folder and run:

```
do compile.do
do run.do ../tests/branch.mem
```

`run.do` takes these arguments:

```
do run.do <mem file> [in_port] [int_cycle] [dynamic]
```

| Argument | Meaning | Default |
|---|---|---|
| `mem file` | Output of the assembler | required |
| `in_port` | Value on IN.PORT, hex, up to `7FFFFFFF` | `0` |
| `int_cycle` | Cycle after reset to raise INTR.IN (decimal, `0` = never) | `0` |
| `dynamic` | `1` builds with dynamic branch prediction | `0` |

Each `.asm` file in `tests/` states at the top what the final registers, flags
and ports should be.

## Test programs

| Program | Covers |
|---|---|
| `one_operand.asm` | NOP, HLT, SETC, NOT, INC, OUT, IN |
| `two_operand.asm` | MOV, SWAP, ADD, SUB, AND, IADD, SHL, SHR, CMP |
| `memory.asm` | PUSH, POP, LDM, LDD, STD |
| `branch.asm` | JZ, JN, JC, JMP, CALL, RET |
| `interrupt.asm` | INT, RTI, hardware interrupt |
| `complex.asm` | Larger mixed program |

## Instruction set

| Group | Instructions |
|---|---|
| Control | `NOP`, `HLT`, `SETC` |
| One operand | `NOT Rdst`, `INC Rdst`, `OUT Rsrc`, `IN Rdst` |
| Two operands | `MOV Rdst, Rsrc`, `SWAP Rdst, Rsrc`, `CMP Rdst, Rsrc` |
| Arithmetic | `ADD`/`SUB`/`AND Rdst, Rsrc1, Rsrc2`, `IADD Rdst, Rsrc, Imm` |
| Shifts | `SHL Rdst, Imm`, `SHR Rdst, Imm` |
| Memory | `PUSH Rsrc`, `POP Rdst`, `LDM Rdst, Imm`, `LDD Rdst, offset(Rsrc)`, `STD Rsrc1, offset(Rsrc2)` |
| Branches | `JZ`/`JN`/`JC`/`JMP`/`CALL Imm`, `RET` |
| Interrupts | `INT index` (0 or 1), `RTI` |

Encoding (one 32-bit word per instruction):

| Bits | Field |
|---|---|
| 31:27 | Opcode |
| 26:24 | Destination register |
| 23:21 | First source register |
| 20:18 | Second source register |
| 17 | Has immediate / offset |
| 16 | INT index |
| 15:0 | Immediate / offset / jump target |

Memory map of the vectors: `M[0]` reset, `M[1]` hardware interrupt, `M[2]`
`INT 0`, `M[3]` `INT 1`. The stack starts at `FFF`.

## Regression suite

`tests/suite` compares the processor, run in ModelSim, against a Python golden
model, in both prediction builds and with and without a hardware interrupt. The
last recorded run ([report](tests/suite/report.txt)) passed 1950 of 1950 runs.

```
cd tests/suite
python run_suite.py
```

Use `--vsim DIR` to point it at your ModelSim binaries.
