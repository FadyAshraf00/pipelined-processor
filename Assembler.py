#!/usr/bin/env python3
"""
Assembler for the 6-stage pipelined processor (CMPS 301, Phase 2).

Converts an assembly text file into a memory file that ModelSim loads into
the processor's memory (4096 words x 32 bits, one 8-digit hex word per line):

    python Assembler.py program.asm                -> program.mem
    python Assembler.py program.asm -o out.mem -l  (also print a listing)

    In ModelSim:
    mem load -infile program.mem -format hex /<testbench>/<processor>/mem/ram/ram

Instruction word (one memory word per instruction)
    [31:27] opcode
    [26:24] destination register field
    [23:21] first source register field   (reg file Addr1)
    [20:18] second source register field  (reg file Addr2)
    [17]    1 = instruction has an immediate / offset
    [16]    INT index
    [15:0]  immediate / offset / jump target

Source syntax
    * One instruction per line; mnemonics and registers are case-insensitive.
    * Comments start with '#', ';' or '//'.
    * Numbers are HEX by default (as in the course test files): "LDM R1, 10"
      loads 16. Prefixes override: 0x1F (hex), 0d31 (decimal), 0b11111.
      Use --dec to make plain numbers decimal.
    * .ORG addr       : next item goes at addr.
    * A line holding only a number (or .WORD value) stores that 32-bit value,
      e.g. the reset vector at M[0] and the interrupt vectors at M[1..3].
    * Labels: "name:" (alone or before an instruction). A label can be used
      wherever a number is expected (jump/call targets, .WORD, immediates).

Instruction set (operand order as in the project specification)
    NOP | HLT | SETC | RET | RTI
    NOT Rdst | INC Rdst | OUT Rsrc | IN Rdst | PUSH Rsrc | POP Rdst
    MOV Rdst, Rsrc | SWAP Rdst, Rsrc | CMP Rdst, Rsrc
    ADD/SUB/AND Rdst, Rsrc1, Rsrc2
    IADD Rdst, Rsrc, Imm
    SHL/SHR Rdst, Imm
    LDM Rdst, Imm
    LDD Rdst, offset(Rsrc)
    STD Rsrc1, offset(Rsrc2)
    JZ/JN/JC/JMP/CALL Imm
    INT index           (index is 0 or 1)

Design notes
    * LDD keeps its base register in [20:18] (same field as STD's Rsrc2):
      the EX2 address adder always adds Addr2's value and the offset.
    * R0 is an ordinary general-purpose register (readable and writeable).
"""

import argparse
import re
import sys

MEM_WORDS = 4096

OPCODES = {
    "NOP": 0b00000, "IADD": 0b00001, "LDD": 0b00010, "STD": 0b00011,
    "SHL": 0b00100, "SHR": 0b00101, "LDM": 0b00110, "SETC": 0b00111,
    "ADD": 0b01000, "SUB": 0b01001, "AND": 0b01010, "MOV": 0b01100,
    "SWAP": 0b01101, "CMP": 0b01110,
    "JZ": 0b10000, "JN": 0b10001, "JC": 0b10010, "JMP": 0b10011,
    "CALL": 0b10100, "RET": 0b10101, "INT": 0b10110, "RTI": 0b10111,
    "NOT": 0b11000, "INC": 0b11001, "OUT": 0b11010, "IN": 0b11100,
    "POP": 0b11101, "PUSH": 0b11110, "HLT": 0b11111,
}

# Operand shapes:
#   ""      no operands             "d"     Rdst
#   "s"     Rsrc                    "ds"    Rdst, Rsrc
#   "dss"   Rdst, Rsrc1, Rsrc2      "dsi"   Rdst, Rsrc, Imm
#   "di"    Rdst, Imm               "i"     Imm
#   "dos"   Rdst, offset(Rsrc)      "sos"   Rsrc1, offset(Rsrc2)
#   "x"     INT index
SHAPES = {
    "NOP": "", "HLT": "", "SETC": "", "RET": "", "RTI": "",
    "NOT": "d", "INC": "d", "IN": "d", "POP": "d",
    "OUT": "s", "PUSH": "s",
    "MOV": "ds", "SWAP": "ds", "CMP": "ds",
    "ADD": "dss", "SUB": "dss", "AND": "dss",
    "IADD": "dsi",
    "SHL": "di", "SHR": "di", "LDM": "di",
    "LDD": "dos", "STD": "sos",
    "JZ": "i", "JN": "i", "JC": "i", "JMP": "i", "CALL": "i",
    "INT": "x",
}



class AsmError(Exception):
    pass


def encode(op, f26=0, f23=0, f20=0, imm=None, index=0):
    """Pack the instruction fields into one 32-bit word."""
    word = (OPCODES[op] << 27) | (f26 << 24) | (f23 << 21) | (f20 << 18) | (index << 16)
    if imm is not None:
        word |= (1 << 17) | (imm & 0xFFFF)
    return word


class Assembler:
    def __init__(self, default_radix=16):
        self.radix = default_radix
        self.labels = {}
        self.warnings = []

    # ---- operand parsing ---------------------------------------------------
    def number(self, tok, line_no, allow_labels=True):
        t = tok.strip()
        key = t.upper()
        if allow_labels and key in self.labels:
            return self.labels[key]
        neg = t.startswith("-")
        if neg or t.startswith("+"):
            t = t[1:]
        tl = t.lower()
        try:
            if tl.startswith("0x"):
                v = int(tl[2:], 16)
            elif tl.startswith("0d"):
                v = int(tl[2:], 10)
            elif tl.startswith("0b"):
                v = int(tl[2:], 2)
            else:
                v = int(tl, self.radix)
        except ValueError:
            raise AsmError(f"line {line_no}: '{tok}' is not a number or a known label")
        return -v if neg else v

    def reg(self, tok, line_no):
        m = re.fullmatch(r"[Rr]([0-7])", tok.strip())
        if not m:
            raise AsmError(f"line {line_no}: '{tok}' is not a register (R0..R7)")
        return int(m.group(1))

    def imm16(self, tok, line_no):
        v = self.number(tok, line_no)
        if not -0x8000 <= v <= 0xFFFF:
            raise AsmError(f"line {line_no}: immediate '{tok}' does not fit in 16 bits")
        return v & 0xFFFF

    def offset_reg(self, tok, line_no):
        """'offset(Rx)' -> (offset, reg)"""
        m = re.fullmatch(r"\s*([^()\s]+)\s*\(\s*([Rr][0-9]+)\s*\)\s*", tok)
        if not m:
            raise AsmError(f"line {line_no}: expected offset(Rx), got '{tok}'")
        return self.imm16(m.group(1), line_no), self.reg(m.group(2), line_no)

    # ---- line splitting ----------------------------------------------------
    @staticmethod
    def strip_comment(line):
        for c in ("#", ";", "//"):
            i = line.find(c)
            if i >= 0:
                line = line[:i]
        return line.strip()

    @staticmethod
    def split_operands(text):
        """Split on commas that are not inside parentheses."""
        ops, depth, cur = [], 0, ""
        for ch in text:
            if ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
            if ch == "," and depth == 0:
                ops.append(cur.strip())
                cur = ""
            else:
                cur += ch
        if cur.strip():
            ops.append(cur.strip())
        return ops

    def parse_lines(self, text):
        """Yield (line_no, label_or_None, item) where item is the rest of the line."""
        for n, raw in enumerate(text.splitlines(), start=1):
            line = self.strip_comment(raw)
            if not line:
                continue
            label = None
            m = re.match(r"^([A-Za-z_][A-Za-z0-9_]*)\s*:(.*)$", line)
            if m:
                label, line = m.group(1), m.group(2).strip()
            yield n, label, line, raw.rstrip()

    # ---- assembly ----------------------------------------------------------
    def first_pass(self, items):
        addr = 0
        for n, label, line, _ in items:
            if label:
                key = label.upper()
                if key in OPCODES or re.fullmatch(r"R[0-7]", key):
                    raise AsmError(f"line {n}: '{label}' cannot be used as a label")
                if key in self.labels:
                    raise AsmError(f"line {n}: label '{label}' defined twice")
                self.labels[key] = addr
            if not line:
                continue
            head = line.split()[0].upper()
            if head == ".ORG":
                addr = self.number(line.split(None, 1)[1] if len(line.split()) > 1 else "", n,
                                   allow_labels=False)
            else:
                addr += 1

    def assemble_instruction(self, line, n):
        parts = line.split(None, 1)
        op = parts[0].upper()
        ops = self.split_operands(parts[1]) if len(parts) > 1 else []
        shape = SHAPES[op]
        expected = {"": 0, "d": 1, "s": 1, "ds": 2, "dss": 3, "dsi": 3, "di": 2,
                    "i": 1, "dos": 2, "sos": 2, "x": 1}[shape]
        if len(ops) != expected:
            raise AsmError(f"line {n}: {op} takes {expected} operand(s), got {len(ops)}")

        if shape == "":
            # HLT fills its register fields with 1s (instruction bit details sheet)
            return encode(op, 7, 7, 7) if op == "HLT" else encode(op)
        if shape == "d":
            d = self.reg(ops[0], n)
            if op in ("NOT", "INC"):              # read and write Rdst
                return encode(op, f26=d, f23=d), d
            return encode(op, f26=d), d           # IN, POP
        if shape == "s":
            return encode(op, f23=self.reg(ops[0], n))          # OUT, PUSH
        if shape == "ds":
            d, s = self.reg(ops[0], n), self.reg(ops[1], n)
            if op == "CMP":                                     # no write
                return encode(op, f23=d, f20=s)
            return encode(op, f26=d, f23=s), d                  # MOV, SWAP
        if shape == "dss":
            d, s1, s2 = (self.reg(o, n) for o in ops)
            return encode(op, f26=d, f23=s1, f20=s2), d
        if shape == "dsi":
            d, s = self.reg(ops[0], n), self.reg(ops[1], n)
            return encode(op, f26=d, f23=s, imm=self.imm16(ops[2], n)), d
        if shape == "di":
            d = self.reg(ops[0], n)
            imm = self.imm16(ops[1], n)
            if op == "LDM":
                return encode(op, f26=d, imm=imm), d
            return encode(op, f26=d, f23=d, imm=imm), d         # SHL, SHR
        if shape == "dos":                                      # LDD Rdst, off(Rsrc)
            d = self.reg(ops[0], n)
            off, s = self.offset_reg(ops[1], n)
            return encode(op, f26=d, f20=s, imm=off), d
        if shape == "sos":                                      # STD Rsrc1, off(Rsrc2)
            s1 = self.reg(ops[0], n)
            off, s2 = self.offset_reg(ops[1], n)
            return encode(op, f23=s1, f20=s2, imm=off)
        if shape == "i":
            target = self.number(ops[0], n)
            if not 0 <= target < MEM_WORDS:
                raise AsmError(f"line {n}: target '{ops[0]}' is outside memory (0..FFF)")
            return encode(op, imm=target)
        if shape == "x":
            idx = self.number(ops[0], n, allow_labels=False)
            if idx not in (0, 1):
                raise AsmError(f"line {n}: INT index must be 0 or 1")
            return encode(op, index=idx)
        raise AsmError(f"line {n}: unsupported instruction {op}")

    def assemble(self, text):
        items = list(self.parse_lines(text))
        self.first_pass(items)

        mem = {}
        listing = []
        addr = 0
        for n, label, line, raw in items:
            if not line:
                continue
            head = line.split()[0].upper()
            if head == ".ORG":
                addr = self.number(line.split(None, 1)[1], n, allow_labels=False)
                if not 0 <= addr < MEM_WORDS:
                    raise AsmError(f"line {n}: .ORG {addr:X} is outside memory (0..FFF)")
                continue

            if head == ".WORD":
                rest = line.split(None, 1)
                if len(rest) < 2:
                    raise AsmError(f"line {n}: .WORD needs a value")
                word = self.number(rest[1], n) & 0xFFFFFFFF
            elif head in OPCODES:
                res = self.assemble_instruction(line, n)
                if isinstance(res, tuple):
                    word, _dst = res
                else:
                    word = res
            elif len(line.split()) == 1:
                word = self.number(line, n) & 0xFFFFFFFF          # raw data word
            else:
                raise AsmError(f"line {n}: unknown instruction '{line.split()[0]}'")

            if not 0 <= addr < MEM_WORDS:
                raise AsmError(f"line {n}: address {addr:X} is outside memory (0..FFF)")
            if addr in mem:
                raise AsmError(f"line {n}: address {addr:03X} is already used "
                               f"(line {mem[addr][1]})")
            mem[addr] = (word, n)
            listing.append((addr, word, raw.strip()))
            addr += 1
        return mem, listing


def main():
    ap = argparse.ArgumentParser(description="Assembler for the 6-stage pipelined processor")
    ap.add_argument("source", help="assembly source file")
    ap.add_argument("-o", "--output", help="output memory file (default: <source>.mem)")
    ap.add_argument("--dec", action="store_true",
                    help="plain numbers are decimal (default: hex)")
    ap.add_argument("-l", "--listing", action="store_true",
                    help="print address / machine code / source listing")
    args = ap.parse_args()

    with open(args.source, encoding="utf-8") as f:
        text = f.read()

    asm = Assembler(default_radix=10 if args.dec else 16)
    try:
        mem, listing = asm.assemble(text)
    except AsmError as e:
        print(f"{args.source}: error: {e}", file=sys.stderr)
        sys.exit(1)

    for w in asm.warnings:
        print(f"{args.source}: warning: {w}", file=sys.stderr)

    out = args.output or re.sub(r"\.[^./\\]*$", "", args.source) + ".mem"
    with open(out, "w") as f:
        for a in range(MEM_WORDS):
            f.write(f"{mem[a][0] if a in mem else 0:08X}\n")

    if args.listing:
        for a, w, src in listing:
            print(f"{a:03X}: {w:08X}   {src}")
    print(f"{len(mem)} words written to {out}")


if __name__ == "__main__":
    main()
