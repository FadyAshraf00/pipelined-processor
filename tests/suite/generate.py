#!/usr/bin/env python3
"""
Generate the test-suite programs.

    python generate.py            -> programs/NNN_name.asm + .mem, expected.json

Program families (500 programs in total):
  * algorithm kernels (kernels.py), each in several variants:
      v0 plain, v1 NOP padding, v2 register renaming, v3 renaming + heavy
      padding, v4 renaming + INT instructions, v5 everything
    NOP padding moves every producer/consumer pair to a different distance,
    so the same algorithm exercises different forwarding paths and stalls.
  * hazard-matrix programs: producer -> (0..3 fillers) -> consumer for every
    producer kind (ALU, LDM, MOV, SWAP, LDD, POP, IN ...) and consumer slot
    (Rsrc1, Rsrc2, store data, address base, PUSH, OUT, SWAP, flags -> branch,
    CALL/RET, INT), including writes to R0 that are read back (forwarded).
  * random stress programs: random instruction mixes with bounded loops,
    forward branches, calls, stack chunks and INT.

Every program's result is computed by the golden model (golden.py). For the
kernels the golden result is also checked against a plain-Python solution.
"""
import json
import os
import random
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.abspath(os.path.join(HERE, "..", "..")))   # Assembler.py
sys.path.insert(0, HERE)

from Assembler import Assembler, AsmError        # noqa: E402
from golden import Machine                       # noqa: E402
import kernels                                   # noqa: E402

M32 = 0xFFFFFFFF
PROG_DIR = os.path.join(HERE, "programs")
N_KERNEL, N_HAZARD, N_RANDOM = 360, 70, 70

HANDLERS = """
; ---- hardware interrupt handler (M[1]): counts in M[EF0], leaves no trace
; (every handler saves R0 and zeroes it: the program may be between a
;  write to R0 and the LDM R0, 0 that restores the zero base)
.ORG 600
hw_isr: PUSH R0
        LDM  R0, 0
        PUSH R1
        LDD  R1, 0xEF0(R0)
        INC  R1
        STD  R1, 0xEF0(R0)
        POP  R1
        POP  R0
        RTI
; ---- INT 0 handler: counts in M[EF1], changes flags (RTI restores them)
.ORG 640
int0_isr: PUSH R0
        LDM  R0, 0
        PUSH R2
        LDD  R2, 0xEF1(R0)
        IADD R2, R2, 0x1
        STD  R2, 0xEF1(R0)
        CMP  R2, R2
        POP  R2
        POP  R0
        RTI
; ---- INT 1 handler: counts in M[EF2], sets N and C (RTI restores them)
.ORG 680
int1_isr: PUSH R0
        LDM  R0, 0
        PUSH R3
        PUSH R4
        LDD  R3, 0xEF2(R0)
        INC  R3
        STD  R3, 0xEF2(R0)
        LDM  R4, 0xFFFF
        ADD  R4, R4, R4
        POP  R4
        POP  R3
        POP  R0
        RTI
"""

INSTR_RE = re.compile(r"^\s*(?:[A-Za-z_][A-Za-z0-9_]*\s*:)?\s*([A-Za-z]+)\b")
OPS = set(kernels and ["NOP", "HLT", "SETC", "RET", "RTI", "NOT", "INC", "OUT", "IN", "PUSH",
                       "POP", "MOV", "SWAP", "CMP", "ADD", "SUB", "AND", "IADD", "SHL", "SHR",
                       "LDM", "LDD", "STD", "JZ", "JN", "JC", "JMP", "CALL", "INT"])


# --------------------------------------------------------------------------
# Program text helpers
# --------------------------------------------------------------------------
def wrap(body, subs_text, data, title):
    lines = [f"; {title}", ".ORG 0", "main", "hw_isr", "int0_isr", "int1_isr",
             ".ORG 10", "main:", body.rstrip(), "        HLT", subs_text.rstrip(), HANDLERS]
    if data:
        lines.append("; ---- data")
        prev = None
        for a in sorted(data):
            if prev is None or a != prev + 1:
                lines.append(f".ORG {a:X}")
            lines.append(f"0x{data[a] & M32:08X}")
            prev = a
    return "\n".join(lines) + "\n"


def instr_lines(text):
    out = []
    for i, ln in enumerate(text.split("\n")):
        m = INSTR_RE.match(ln.split(";")[0])
        if m and m.group(1).upper() in OPS:
            out.append(i)
    return out


def permute_regs(text, rng):
    p = list(range(1, 8)); rng.shuffle(p)
    mp = {str(i + 1): str(p[i]) for i in range(7)}
    return re.sub(r"\b([Rr])([1-7])\b", lambda m: "R" + mp[m.group(2)], text)


def pad_nops(text, rng, prob, maxn):
    lines = text.split("\n")
    idx = set(instr_lines(text))
    out = []
    for i, ln in enumerate(lines):
        out.append(ln)
        if i in idx and rng.random() < prob:
            out += ["        NOP"] * rng.randint(1, maxn)
    return "\n".join(out)


def insert_ints(text, rng, count):
    lines = text.split("\n")
    idx = instr_lines(text)
    picks = sorted(rng.sample(idx, min(count, len(idx))), reverse=True)
    for i in picks:
        if lines[i].split(";")[0].strip().upper().startswith(("RET", "JMP")):
            continue                              # would never execute
        lines.insert(i + 1, f"        INT  {rng.randint(0, 1)}")
    return "\n".join(lines)


def assemble(text):
    a = Assembler(default_radix=16)
    mem, _ = a.assemble(text)
    return {addr: w for addr, (w, _) in mem.items()}


# --------------------------------------------------------------------------
# Hazard-matrix programs
# --------------------------------------------------------------------------
VAL_REGS = [1, 2, 3, 4, 5, 7]          # R6 holds the data base 0x900
TABLE = 0xA80                          # LDD source table


class HazardGen:
    def __init__(self, rng):
        self.rng = rng
        self.lines = []
        self.log = 0
        self.lab = 0
        self.data = {}
        self.in_val = 0x9A0            # IN gives a usable address
        for i in range(32):           # table: values and addresses
            self.data[TABLE + i] = rng.getrandbits(32) if i % 2 else 0x900 + rng.randint(0, 0x40)

    def e(self, s):
        self.lines.append("        " + s)

    def label(self):
        self.lab += 1
        return f"hz{self.lab}"

    def other(self, *excl):
        return self.rng.choice([r for r in VAL_REGS if r not in excl])

    def imm(self):
        return kernels.H(self.rng.randint(-0x8000, 0x7FFF))

    def fillers(self, n, X, flagsafe):
        for _ in range(n):
            F = self.other(X)
            k = self.rng.randint(0, 5 if not flagsafe else 2)
            if k == 0:
                self.e("NOP")
            elif k == 1:
                self.e(f"LDM  R{F}, {self.imm()}")
            elif k == 2:
                self.e(f"MOV  R{F}, R{self.other(X, F)}")
            elif k == 3:
                self.e(f"ADD  R{F}, R{self.other(X)}, R{self.other(X)}")
            elif k == 4:
                self.e(f"IADD R{F}, R{self.other(X)}, {self.imm()}")
            else:
                self.e(f"LDD  R{F}, 0x{self.rng.randint(0, 31):X}(R6)")

    def logreg(self, r):
        self.e(f"STD  R{r}, 0x{0xB00 + (self.log % 0x100):X}(R0)")
        self.log += 1

    # -- producers: write X with a value or an address
    def produce(self, X, want_addr):
        rng = self.rng
        Y, Z = self.other(X), self.other(X)
        if want_addr:
            k = rng.choice(["LDM", "IADD", "MOV", "ADD0", "LDD", "POP", "IN", "SWAP"])
            if k == "LDM":
                self.e(f"LDM  R{X}, 0x{0x900 + rng.randint(0, 0x40):X}")
            elif k == "IADD":
                self.e(f"IADD R{X}, R6, 0x{rng.randint(0, 0x40):X}")
            elif k == "MOV":
                self.e(f"MOV  R{X}, R6")
            elif k == "ADD0":
                self.e(f"ADD  R{X}, R6, R0")
            elif k == "LDD":
                self.e(f"LDD  R{X}, 0x{TABLE + 2 * rng.randint(0, 15):X}(R0)")
            elif k == "POP":
                self.e("PUSH R6"); self.fillers(rng.randint(0, 2), X, False)
                self.e(f"POP  R{X}")
            elif k == "IN":
                self.e(f"IN   R{X}")
            else:
                self.e(f"MOV  R{Y}, R6")
                self.e(f"SWAP R{X}, R{Y}" if rng.random() < 0.5 else f"SWAP R{Y}, R{X}")
            return k
        k = rng.choice(["LDM", "ADD", "SUB", "AND", "IADD", "INC", "NOT", "SHL", "SHR", "MOV",
                        "SWAPa", "SWAPb", "LDD", "POP", "IN", "R0"])
        if k == "LDM":
            self.e(f"LDM  R{X}, {self.imm()}")
        elif k in ("ADD", "SUB", "AND"):
            self.e(f"{k:4} R{X}, R{Y}, R{Z}")
        elif k == "IADD":
            self.e(f"IADD R{X}, R{Y}, {self.imm()}")
        elif k in ("INC", "NOT"):
            self.e(f"{k:4} R{X}")
        elif k in ("SHL", "SHR"):
            self.e(f"{k:4} R{X}, 0x{rng.randint(1, 31):X}")
        elif k == "MOV":
            self.e(f"MOV  R{X}, R{Y}")
        elif k == "SWAPa":
            self.e(f"SWAP R{X}, R{Y}")
        elif k == "SWAPb":
            self.e(f"SWAP R{Y}, R{X}")
        elif k == "LDD":
            self.e(f"LDD  R{X}, 0x{TABLE + 2 * rng.randint(0, 15) + 1:X}(R0)")
        elif k == "POP":
            self.e(f"PUSH R{Y}"); self.fillers(rng.randint(0, 2), X, False)
            self.e(f"POP  R{X}")
        elif k == "IN":
            self.e(f"IN   R{X}")
        else:                                   # write R0, read it back, restore R0 = 0
            if rng.random() < 0.5:
                self.e(f"LDM  R0, {self.imm()}")
            else:                               # load into R0: load-use stall on R0
                self.e(f"LDD  R0, 0x{TABLE + 2 * rng.randint(0, 15) + 1:X}(R0)")
            self.fillers(rng.randint(0, 2), X, False)
            self.e(f"ADD  R{X}, R0, R{Y}" if rng.random() < 0.5 else f"ADD  R{X}, R{Y}, R0")
            self.e("LDM  R0, 0")                # the programs use (R0) as a zero base
            return "R0"
        return k

    # -- consumers: read X
    def consume(self, X, kind_addr):
        rng = self.rng
        Y, D = self.other(X), self.other(X)
        if kind_addr:
            if rng.random() < 0.5:
                self.e(f"LDD  R{D}, 0x{rng.randint(0, 15):X}(R{X})"); self.logreg(D)
            else:
                self.e(f"STD  R{Y}, 0x{rng.randint(0, 15):X}(R{X})")
            return
        k = rng.choice(["ADD1", "ADD2", "SUB1", "SUB2", "AND1", "AND2", "IADD", "INC", "NOT",
                        "SHL", "SHR", "MOV", "SWAP1", "SWAP2", "PUSH", "OUT", "STD", "CMP"])
        if k in ("ADD1", "SUB1", "AND1"):
            self.e(f"{k[:-1]:4} R{D}, R{X}, R{Y}"); self.logreg(D)
        elif k in ("ADD2", "SUB2", "AND2"):
            self.e(f"{k[:-1]:4} R{D}, R{Y}, R{X}"); self.logreg(D)
        elif k == "IADD":
            self.e(f"IADD R{D}, R{X}, {self.imm()}"); self.logreg(D)
        elif k in ("INC", "NOT"):
            self.e(f"{k:4} R{X}"); self.logreg(X)
        elif k in ("SHL", "SHR"):
            self.e(f"{k:4} R{X}, 0x{rng.randint(1, 31):X}"); self.logreg(X)
        elif k == "MOV":
            self.e(f"MOV  R{D}, R{X}"); self.logreg(D)
        elif k == "SWAP1":
            self.e(f"SWAP R{D}, R{X}"); self.logreg(D); self.logreg(X)
        elif k == "SWAP2":
            self.e(f"SWAP R{X}, R{D}"); self.logreg(D); self.logreg(X)
        elif k == "PUSH":
            self.e(f"PUSH R{X}"); self.e(f"POP  R{D}"); self.logreg(D)
        elif k == "OUT":
            self.e(f"OUT  R{X}")
        elif k == "STD":
            self.e(f"STD  R{X}, 0x{rng.randint(0, 0x3F):X}(R6)")
        else:
            self.e(f"CMP  R{X}, R{Y}" if rng.random() < 0.5 else f"CMP  R{Y}, R{X}")
            self.branch_log()

    def branch_log(self):
        M = self.rng.choice(VAL_REGS)
        L = self.label()
        j = self.rng.choice(["JZ", "JN", "JC"])
        self.e(f"LDM  R{M}, 0x0")
        self.e(f"{j:4} {L}")
        self.e(f"LDM  R{M}, 0x1")
        self.lines.append(f"{L}:")
        self.logreg(M)

    def flag_case(self):
        rng = self.rng
        X, Y = self.other(), self.other()
        op = rng.choice(["ADD", "SUB", "AND", "IADD", "INC", "NOT", "SHL", "SHR", "CMP", "SETC"])
        if rng.random() < 0.5:                  # make Z/N/C cases likely
            self.e(f"LDM  R{X}, {kernels.H(rng.choice([0, 1, -1, 0x7FFF, -0x8000]))}")
            self.e(f"MOV  R{Y}, R{X}" if rng.random() < 0.4 else f"LDM  R{Y}, {self.imm()}")
        if op in ("ADD", "SUB", "AND"):
            self.e(f"{op:4} R{self.other()}, R{X}, R{Y}")
        elif op == "IADD":
            self.e(f"IADD R{self.other()}, R{X}, {self.imm()}")
        elif op in ("INC", "NOT"):
            self.e(f"{op:4} R{X}")
        elif op in ("SHL", "SHR"):
            self.e(f"{op:4} R{X}, 0x{rng.randint(1, 31):X}")
        elif op == "CMP":
            self.e(f"CMP  R{X}, R{Y}")
        else:
            self.e("SETC")
        M = self.other()
        self.fillers(rng.randint(0, 3), M, True)
        if rng.random() < 0.15:
            self.e(f"INT  {rng.randint(0, 1)}")      # flags must survive INT
        L = self.label()
        self.e(f"LDM  R{M}, 0x0") if rng.random() < 0.5 else None
        j = rng.choice(["JZ", "JN", "JC"])
        self.e(f"{j:4} {L}")
        self.e(f"LDM  R{M}, 0x77")
        self.lines.append(f"{L}:")
        self.logreg(M)

    def call_case(self):
        rng = self.rng
        k = rng.randint(0, 3)
        if k == 0:                               # producer right before CALL
            self.e(f"LDM  R1, {self.imm()}")
            self.e("CALL hz_add")
            self.logreg(5)
        elif k == 1:                             # load right before RET, used after
            self.e("CALL hz_ld")
            self.e("ADD  R5, R7, R7")
            self.logreg(5)
        elif k == 2:                             # nested call, stack values
            self.e("PUSH R2")
            self.e("CALL hz_nest")
            self.e("POP  R3")
            self.logreg(3); self.logreg(4)
        else:                                    # INT between producer and consumer
            X = self.other()
            self.produce(X, False)
            self.e(f"INT  {rng.randint(0, 1)}")
            self.consume(X, False)

    def program(self, ncase=45):
        rng = self.rng
        self.e("LDM  R6, 0x900")
        for r in VAL_REGS:
            self.e(f"LDM  R{r}, {self.imm()}")
        for _ in range(ncase):
            t = rng.random()
            if t < 0.55:
                X = self.other()
                self.produce(X, False)
                self.fillers(rng.randint(0, 3), X, False)
                self.consume(X, False)
            elif t < 0.75:
                X = self.other()
                self.produce(X, True)
                self.fillers(rng.randint(0, 3), X, False)
                self.consume(X, True)
            elif t < 0.92:
                self.flag_case()
            else:
                self.call_case()
        for r in VAL_REGS:
            self.e(f"OUT  R{r}")
        subs = """
hz_add: ADD  R5, R1, R2
        RET
hz_ld:  LDD  R7, 0x5(R6)
        RET
hz_nest: PUSH R1
        LDM  R1, 0x1234
        CALL hz_add
        POP  R1
        MOV  R4, R5
        RET
"""
        return "\n".join(self.lines), subs, self.data, self.in_val


# --------------------------------------------------------------------------
# Random stress programs
# --------------------------------------------------------------------------
class RandomGen:
    V = [1, 2, 3, 4, 5]

    def __init__(self, rng):
        self.rng = rng
        self.lines = []
        self.lab = 0
        self.nsub = rng.randint(1, 3)
        self.outs = 0

    def e(self, s):
        self.lines.append("        " + s)

    def label(self):
        self.lab += 1
        return f"rn{self.lab}"

    def v(self):
        return self.rng.choice(self.V)

    def src(self):
        return self.rng.choice(self.V + [0, 6, 7])

    def simple(self, out=None):
        rng, o = self.rng, (out if out is not None else self.lines)
        d, a, b = self.v(), self.src(), self.src()
        k = rng.randint(0, 21)
        s = [f"ADD  R{d}, R{a}, R{b}", f"SUB  R{d}, R{a}, R{b}", f"AND  R{d}, R{a}, R{b}",
             f"IADD R{d}, R{a}, {kernels.H(rng.randint(-0x8000, 0x7FFF))}",
             f"LDM  R{d}, {kernels.H(rng.randint(-0x8000, 0x7FFF))}", f"MOV  R{d}, R{a}",
             f"SWAP R{d}, R{self.v()}", f"NOT  R{d}", f"INC  R{d}",
             f"SHL  R{d}, 0x{rng.randint(1, 31):X}", f"SHR  R{d}, 0x{rng.randint(1, 31):X}",
             f"CMP  R{a}, R{b}", "SETC", f"IN   R{d}", "NOP",
             f"LDD  R{d}, 0x{rng.randint(0, 63):X}(R6)", f"STD  R{a}, 0x{rng.randint(0, 63):X}(R6)",
             f"LDD  R{d}, 0x{rng.randint(0, 63):X}(R6)", f"ADD  R{d}, R{d}, R{a}",
             f"SUB  R{d}, R{a}, R{d}", f"STD  R{d}, 0x{rng.randint(0, 63):X}(R6)", None][k]
        if s is None:
            if self.outs < 150:
                s = f"OUT  R{a}"; self.outs += 1
            else:
                s = "NOP"
        o.append("        " + s)

    def chunk(self, depth, in_sub=False):
        rng = self.rng
        t = rng.random()
        if t < 0.55:
            self.simple()
        elif t < 0.65:                                   # stack chunk
            self.e(f"PUSH R{self.src()}")
            for _ in range(rng.randint(0, 3)):
                self.simple()
            self.e(f"POP  R{self.v()}")
        elif t < 0.75:                                   # address chunk
            A = self.v()
            self.e(f"IADD R{A}, R6, 0x{rng.randint(0, 0x30):X}")
            for _ in range(rng.randint(0, 2)):
                d = self.v()
                if d != A:
                    self.e(f"LDM  R{d}, {kernels.H(rng.randint(-99, 99))}")
            if rng.random() < 0.5:
                self.e(f"LDD  R{self.v()}, 0x{rng.randint(0, 15):X}(R{A})")
            else:
                self.e(f"STD  R{self.src()}, 0x{rng.randint(0, 15):X}(R{A})")
        elif t < 0.87:                                   # forward branch
            L = self.label()
            self.e(f"{rng.choice(['JZ', 'JN', 'JC', 'JZ', 'JN', 'JC', 'JMP']):4} {L}")
            for _ in range(rng.randint(1, 4)):
                self.simple()
            self.lines.append(f"{L}:")
        elif t < 0.93 and not in_sub:
            self.e(f"CALL rs{rng.randint(1, self.nsub)}")
        elif t < 0.97:
            self.e(f"INT  {rng.randint(0, 1)}")
        elif depth == 0 and not in_sub:                  # bounded loop
            L, E = self.label(), self.label()
            self.e(f"LDM  R7, 0x{rng.randint(1, 6):X}")
            self.lines.append(f"{L}:")
            for _ in range(rng.randint(3, 8)):
                self.chunk(1)
            self.e("IADD R7, R7, -0x1")
            self.e(f"JZ   {E}")
            self.e(f"JMP  {L}")
            self.lines.append(f"{E}:")
        else:
            self.simple()

    def program(self, n=None):
        rng = self.rng
        n = n or rng.randint(40, 120)
        self.e("LDM  R6, 0x900")
        for r in self.V:
            self.e(f"LDM  R{r}, {kernels.H(rng.randint(-0x8000, 0x7FFF))}")
        for _ in range(n):
            self.chunk(0)
        for r in self.V:
            self.e(f"OUT  R{r}")
        body = "\n".join(self.lines)
        subs = []
        for s in range(1, self.nsub + 1):
            self.lines = [f"rs{s}:"]
            for _ in range(rng.randint(2, 8)):
                self.chunk(1, in_sub=True)
            self.e("RET")
            subs.append("\n".join(self.lines))
        data = {0x900 + i: rng.getrandbits(32) for i in range(64)}
        return body, "\n".join(subs), data, rng.getrandbits(32)


# --------------------------------------------------------------------------
# Build
# --------------------------------------------------------------------------
def golden_run(words, in_val):
    m = Machine(words, in_val)
    m.run()
    return m


def check_kernel(k, m):
    errs = []
    if k["out"] and [x & M32 for x in m.out] != [x & M32 for x in k["out"]]:
        errs.append(f"OUT {[hex(x) for x in m.out]} != {[hex(x & M32) for x in k['out']]}")
    for a, v in k["mem"].items():
        if m.m[a] != v & M32:
            errs.append(f"M[{a:03X}] = {m.m[a]:X} != {v & M32:X}")
    if m.sp != 0xFFF:
        errs.append(f"SP = {m.sp:X}")
    return errs


def slug(s):
    return re.sub(r"[^a-z0-9]+", "_", s.lower()).strip("_")[:40]


def header(meta, m):
    regs = "  ".join(f"R{i}={m.r[i]:X}" for i in range(8))
    outs = " ".join(f"{x:X}" for x in m.out[:40]) + (" ..." if len(m.out) > 40 else "")
    return (f"; ==========================================================================\n"
            f"; Program {meta['id']:03d}: {meta['title']}\n"
            f"; Family: {meta['family']}   variant: {meta['variant']}\n"
            f"; IN.PORT = {meta['in_val']:X}\n"
            f"; Expected after HLT (no hardware interrupt):\n"
            f";   {regs}\n"
            f";   SP={m.sp:X}  Flags(C N Z)={m.flags():03b}  OUT({len(m.out)}): {outs}\n"
            f";   instructions executed: {m.steps}\n"
            f"; ==========================================================================\n")


def main():
    os.makedirs(PROG_DIR, exist_ok=True)
    for f in os.listdir(PROG_DIR):
        os.remove(os.path.join(PROG_DIR, f))
    master = random.Random(301)
    progs = []
    pid = 0

    def emit(title, family, variant, body, subs, data, in_val, kernel=None):
        nonlocal pid
        text = wrap(body, subs, data, title)
        words = assemble(text)
        m = golden_run(words, in_val)
        if kernel is not None:
            errs = check_kernel(kernel, m)
            if errs:
                raise SystemExit(f"kernel '{title}' disagrees with Python reference: {errs[:4]}")
        pid += 1
        meta = dict(id=pid, title=title, family=family, variant=variant, in_val=in_val)
        name = f"{pid:03d}_{slug(title)}"
        text = header(meta, m) + text
        with open(os.path.join(PROG_DIR, name + ".asm"), "w") as f:
            f.write(text)
        with open(os.path.join(PROG_DIR, name + ".mem"), "w") as f:
            for a in range(4096):
                f.write(f"{words.get(a, 0):08X}\n")
        progs.append(dict(name=name, title=title, family=family, variant=variant,
                          in_val=in_val, steps=m.steps, est_cycles=m.est_cycles(),
                          regs=m.r, sp=m.sp, flags=m.flags(), out=m.out, mem=m.m))

    # -- kernels
    K = kernels.KERNELS
    for i in range(N_KERNEL):
        kf, v = K[i % len(K)], i // len(K)
        for attempt in range(20):
            rng = random.Random(master.getrandbits(64))
            k = kf(rng)
            text = k["body"] + "\n        HLT\n" + "".join(kernels.LIB[s] for s in k["subs"]) + k["extra"]
            body, subs = k["body"], "".join(kernels.LIB[s] for s in k["subs"]) + k["extra"]
            if v in (2, 3, 4, 5):
                joined = permute_regs(body + "\n;;SPLIT;;\n" + subs, rng)
                body, subs = joined.split("\n;;SPLIT;;\n")
            if v in (1, 3, 5):
                p, n = (0.25, 1) if v == 1 else (0.5, 3)
                body, subs = pad_nops(body, rng, p, n), pad_nops(subs, rng, p, n)
            if v in (4, 5):
                body = insert_ints(body, rng, rng.randint(1, 4))
            try:
                emit(k["name"], "algorithm", f"v{v}", body, subs, k["data"], k["in_val"], kernel=k)
                break
            except AsmError as e:                # too big after padding: retry
                if attempt == 19:
                    raise
                continue

    # -- hazard matrix
    for i in range(N_HAZARD):
        rng = random.Random(master.getrandbits(64))
        body, subs, data, in_val = HazardGen(rng).program()
        emit(f"Hazard matrix {i + 1}", "hazard", "-", body, subs, data, in_val)

    # -- random stress
    for i in range(N_RANDOM):
        rng = random.Random(master.getrandbits(64))
        body, subs, data, in_val = RandomGen(rng).program()
        emit(f"Random stress {i + 1}", "random", "-", body, subs, data, in_val)

    with open(os.path.join(HERE, "expected.json"), "w") as f:
        json.dump(progs, f)
    steps = sum(p["steps"] for p in progs)
    print(f"{len(progs)} programs, {steps} instructions in total (golden model)")


if __name__ == "__main__":
    main()
