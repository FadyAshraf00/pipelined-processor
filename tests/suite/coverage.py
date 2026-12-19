#!/usr/bin/env python3
"""
Coverage of the suite, measured on the executed instruction stream (golden
model): instructions executed, register dependencies by distance and by
consumer slot, load-use pairs, flag-to-branch distances, branch outcomes.

    python coverage.py      -> prints the tables, writes coverage.txt
"""
import collections
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from golden import Machine          # noqa: E402

NAMES = {0: "NOP", 1: "IADD", 2: "LDD", 3: "STD", 4: "SHL", 5: "SHR", 6: "LDM", 7: "SETC",
         8: "ADD", 9: "SUB", 10: "AND", 12: "MOV", 13: "SWAP", 14: "CMP", 16: "JZ", 17: "JN",
         18: "JC", 19: "JMP", 20: "CALL", 21: "RET", 22: "INT", 23: "RTI", 24: "NOT", 25: "INC",
         26: "OUT", 28: "IN", 29: "POP", 30: "PUSH", 31: "HLT"}
FLAG_SET = {"ADD", "SUB", "AND", "IADD", "INC", "NOT", "SHL", "SHR", "CMP", "SETC", "RTI"}


def regs_rw(op, d, s1, s2):
    """(reads [(slot, reg)], writes [reg])"""
    n = NAMES[op]
    if n in ("ADD", "SUB", "AND"):
        return [("Rsrc1", s1), ("Rsrc2", s2)], [d]
    if n == "CMP":
        return [("Rsrc1", s1), ("Rsrc2", s2)], []
    if n in ("IADD", "NOT", "INC", "SHL", "SHR", "MOV"):
        return [("Rsrc1", s1)], [d]
    if n == "SWAP":
        return [("Rsrc1", s1), ("Rsrc1(swap2)", d)], [d, s1]
    if n in ("OUT", "PUSH"):
        return [("Rsrc1", s1)], []
    if n == "STD":
        return [("store data", s1), ("address base", s2)], []
    if n == "LDD":
        return [("address base", s2)], [d]
    if n in ("LDM", "IN", "POP"):
        return [], [d]
    return [], []


def main():
    progs = json.load(open(os.path.join(HERE, "expected.json")))
    executed = collections.Counter()
    dep = collections.Counter()            # (producer, slot, distance)
    pairs = collections.Counter()          # (producer, consumer) distance 1..3
    loaduse = collections.Counter()
    flagdist = collections.Counter()
    branch = collections.Counter()
    for p in progs:
        words = {}
        with open(os.path.join(HERE, "programs", p["name"] + ".mem")) as f:
            for a, ln in enumerate(f):
                words[a] = int(ln, 16)
        m = Machine(words, p["in_val"])
        last_w = {}                        # reg -> (index, producer name)
        last_f = None
        i = 0
        while not m.halted:
            w = m.m[m.pc]
            op = w >> 27
            n = NAMES[op]
            d, s1, s2 = (w >> 24) & 7, (w >> 21) & 7, (w >> 18) & 7
            flags_before = m.flags()
            executed[n] += 1
            reads, writes = regs_rw(op, d, s1, s2)
            for slot, r in reads:
                if r and r in last_w:
                    j, prod = last_w[r]
                    dist = i - j
                    db = dist if dist <= 4 else "5+"
                    dep[(prod, slot, db)] += 1
                    if dist <= 3:
                        pairs[(prod, n, dist)] += 1
                    if prod in ("LDD", "POP") and dist <= 2:
                        loaduse[(prod, n, slot, dist)] += 1
            if n in ("JZ", "JN", "JC") and last_f is not None:
                fd = i - last_f
                flagdist[(n, fd if fd <= 4 else "5+")] += 1
            pc0 = m.pc
            m.step()
            if n in ("JZ", "JN", "JC"):
                branch[(n, "taken" if m.pc != (pc0 + 1) & 0xFFF else "not taken")] += 1
            for r in writes:
                if r:
                    last_w[r] = (i, n)
            if n in FLAG_SET:
                last_f = i
            i += 1

    lines = ["Instructions executed:"]
    for k in sorted(NAMES.values()):
        lines.append(f"  {k:5} {executed[k]:8d}")
    lines.append("\nRegister dependencies (producer -> consumer slot), by distance:")
    lines.append(f"  {'producer':9} {'slot':14} " + " ".join(f"{d!s:>7}" for d in (1, 2, 3, 4, "5+")))
    prods = sorted({k[0] for k in dep})
    slots = ["Rsrc1", "Rsrc2", "Rsrc1(swap2)", "store data", "address base"]
    for pr in prods:
        for sl in slots:
            row = [dep[(pr, sl, d)] for d in (1, 2, 3, 4, "5+")]
            if any(row):
                lines.append(f"  {pr:9} {sl:14} " + " ".join(f"{x:7d}" for x in row))
    lines.append("\nLoad-use (LDD/POP result used 1 or 2 instructions later):")
    for k, v in sorted(loaduse.items(), key=lambda kv: (kv[0][0], kv[0][1], kv[0][2], kv[0][3])):
        lines.append(f"  {k[0]:4} -> {k[1]:5} {k[2]:14} dist {k[3]}: {v}")
    lines.append("\nFlag producer -> conditional branch distance:")
    for b in ("JZ", "JN", "JC"):
        lines.append(f"  {b}: " + "  ".join(f"d{d}={flagdist[(b, d)]}" for d in (1, 2, 3, 4, "5+")))
    lines.append("\nBranch outcomes:")
    for b in ("JZ", "JN", "JC"):
        lines.append(f"  {b}: taken {branch[(b, 'taken')]}, not taken {branch[(b, 'not taken')]}")
    pc = sum(1 for k in pairs if k[2] == 1)
    lines.append(f"\nDistinct producer->consumer instruction pairs at distance 1: {pc}")
    text = "\n".join(lines)
    with open(os.path.join(HERE, "coverage.txt"), "w") as f:
        f.write(text + "\n")
    print(text)


if __name__ == "__main__":
    main()
