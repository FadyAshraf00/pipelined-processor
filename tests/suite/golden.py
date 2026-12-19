"""
Golden model: executes the machine code one instruction at a time (no
pipeline), following the ISA specification and the documented design
decisions:
  * R0 is an ordinary register (writes to R0 are kept)
  * immediates and offsets are 16-bit sign-extended
  * LDD/STD address = (R[base] + offset) mod 4096
  * INT / hardware interrupt push one word: flags (C N Z) in bits 31..29,
    return PC in bits 11..0; RTI restores both. CALL pushes PC+1 only.
  * flags: ADD/SUB/IADD/INC/CMP/SHL/SHR update Z N C; AND/NOT update Z N;
    SETC sets C; SUB/CMP carry = borrow; a taken JZ/JN/JC clears its flag.
"""

MASK = 0xFFFFFFFF


def sext16(v):
    return (v - 0x10000) if v & 0x8000 else v


class Halted(Exception):
    pass


class Machine:
    def __init__(self, words, in_val=0):
        self.m = [0] * 4096
        for a, w in words.items():
            self.m[a] = w & MASK
        self.r = [0] * 8
        self.sp = 0xFFF
        self.z = self.n = self.c = 0
        self.pc = self.m[0] & 0xFFF
        self.in_val = in_val & MASK
        self.out = []
        self.halted = False
        self.steps = 0
        self.extra_cycles = 0        # rough pipeline-cost estimate

    # ---- helpers
    def flags(self):
        return (self.c << 2) | (self.n << 1) | self.z

    def set_flags(self, f):
        self.c, self.n, self.z = (f >> 2) & 1, (f >> 1) & 1, f & 1

    def zn(self, v):
        self.z = int(v == 0)
        self.n = (v >> 31) & 1

    def wr(self, d, v):
        self.r[d] = v & MASK

    # ---- one instruction
    def step(self):
        if self.halted:
            raise Halted()
        w = self.m[self.pc]
        op = w >> 27
        d, s1, s2 = (w >> 24) & 7, (w >> 21) & 7, (w >> 18) & 7
        idx = (w >> 16) & 1
        imm = w & 0xFFFF
        si = sext16(imm) & MASK
        npc = (self.pc + 1) & 0xFFF
        r = self.r
        self.steps += 1
        nxt = npc

        if op == 0b00000:                                   # NOP
            pass
        elif op == 0b11111:                                 # HLT
            self.halted = True
            return
        elif op == 0b00111:                                 # SETC
            self.c = 1
        elif op == 0b11000:                                 # NOT
            v = (~r[s1]) & MASK
            self.wr(d, v); self.zn(v)
        elif op == 0b11001:                                 # INC
            t = r[s1] + 1
            v = t & MASK
            self.wr(d, v); self.zn(v); self.c = t >> 32
        elif op == 0b11010:                                 # OUT
            self.out.append(r[s1])
        elif op == 0b11100:                                 # IN
            self.wr(d, self.in_val)
        elif op == 0b01100:                                 # MOV
            self.wr(d, r[s1])
        elif op == 0b01101:                                 # SWAP Rdst(d), Rsrc(s1)
            a, b = r[d], r[s1]
            self.wr(d, b); self.wr(s1, a)
        elif op in (0b01000, 0b00001):                      # ADD, IADD
            b = r[s2] if op == 0b01000 else si
            t = r[s1] + b
            v = t & MASK
            self.wr(d, v); self.zn(v); self.c = t >> 32
        elif op in (0b01001, 0b01110):                      # SUB, CMP
            a, b = r[s1], r[s2]
            v = (a - b) & MASK
            if op == 0b01001:
                self.wr(d, v)
            self.zn(v); self.c = int(a < b)
        elif op == 0b01010:                                 # AND
            v = r[s1] & r[s2]
            self.wr(d, v); self.zn(v)
        elif op == 0b00100:                                 # SHL
            a, k = r[s1], si
            if k == 0:
                v, c = a, 0
            elif k < 32:
                t = a << k
                v, c = t & MASK, (t >> 32) & 1
            elif k == 32:
                v, c = 0, a & 1
            else:
                v, c = 0, 0
            self.wr(d, v); self.zn(v); self.c = c
        elif op == 0b00101:                                 # SHR
            a, k = r[s1], si
            if k == 0:
                v, c = a, 0
            elif k < 32:
                v, c = a >> k, (a >> (k - 1)) & 1
            elif k == 32:
                v, c = 0, (a >> 31) & 1
            else:
                v, c = 0, 0
            self.wr(d, v); self.zn(v); self.c = c
        elif op == 0b00110:                                 # LDM
            self.wr(d, si)
        elif op == 0b00010:                                 # LDD
            self.wr(d, self.m[(r[s2] + si) & 0xFFF])
        elif op == 0b00011:                                 # STD
            self.m[(r[s2] + si) & 0xFFF] = r[s1]
        elif op == 0b11110:                                 # PUSH
            self.m[self.sp] = r[s1]
            self.sp = (self.sp - 1) & 0xFFF
        elif op == 0b11101:                                 # POP
            self.sp = (self.sp + 1) & 0xFFF
            self.wr(d, self.m[self.sp])
        elif op in (0b10000, 0b10001, 0b10010, 0b10011):    # JZ JN JC JMP
            tgt = imm & 0xFFF
            if op == 0b10011:
                nxt = tgt; self.extra_cycles += 1
            elif op == 0b10000 and self.z:
                nxt = tgt; self.z = 0; self.extra_cycles += 3
            elif op == 0b10001 and self.n:
                nxt = tgt; self.n = 0; self.extra_cycles += 3
            elif op == 0b10010 and self.c:
                nxt = tgt; self.c = 0; self.extra_cycles += 3
        elif op == 0b10100:                                 # CALL
            self.m[self.sp] = npc
            self.sp = (self.sp - 1) & 0xFFF
            nxt = imm & 0xFFF; self.extra_cycles += 1
        elif op == 0b10101:                                 # RET
            self.sp = (self.sp + 1) & 0xFFF
            nxt = self.m[self.sp] & 0xFFF; self.extra_cycles += 5
        elif op == 0b10110:                                 # INT
            self.m[self.sp] = (self.flags() << 29) | npc
            self.sp = (self.sp - 1) & 0xFFF
            nxt = self.m[2 + idx] & 0xFFF; self.extra_cycles += 6
        elif op == 0b10111:                                 # RTI
            self.sp = (self.sp + 1) & 0xFFF
            v = self.m[self.sp]
            nxt = v & 0xFFF
            self.set_flags((v >> 29) & 7); self.extra_cycles += 5
        else:
            raise ValueError(f"illegal opcode {op:05b} at {self.pc:03X}")
        if op in (0b00010, 0b11101):                        # loads: possible stall
            self.extra_cycles += 1
        self.pc = nxt

    def run(self, max_steps=400000):
        while not self.halted:
            if self.steps >= max_steps:
                raise RuntimeError(f"no HLT after {max_steps} instructions (pc={self.pc:03X})")
            self.step()
        return self

    def est_cycles(self):
        return self.steps + self.extra_cycles + 20
