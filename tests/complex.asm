# Complex test: memory access, SWAP, INT, hardware interrupt, two-operand
# instructions, with back-to-back data dependencies (forwarding) and
# load-use stalls.
# All numbers are hex.
#
# Run with the hardware interrupt 80 (decimal) cycles after reset:
#   do run.do ../tests/complex.mem 0 80
# The loop runs from about cycle 42 to 150 (static build) or 42 to 138
# (dynamic build), so any cycle from 42 to 135 interrupts it in both.
# A later cycle can land in the INT 1 handler instead (a nested interrupt):
# the registers are still the same, but M[FFE] then holds a return address.
# With no hardware interrupt (0), M[102] stays 0 and M[FFE] = 106;
# everything else is the same.
#
# Expected after HLT:
#   R0 = 0     R1 = 100   R2 = 8     R3 = 127
#   R4 = 11F   R5 = 11F   R6 = 104   R7 = 0
#   OUT.PORT = 127   Flags (C N Z) = 0 0 0   SP = FFF
#   M[100] = 103   M[101] = 11F   M[102] = A0   M[FFE] = 103
#
#   M[102] = A0 and M[FFE] = 103 show the hardware-interrupt handler ran.
#   R7 = BAD means the flags were not restored after INT 0.

.ORG 0
10              # M[0]: reset vector
90              # M[1]: hardware interrupt handler
A0              # M[2]: INT 0 handler
B0              # M[3]: INT 1 handler

.ORG 10
# ---- part 1: forwarding, memory, load-use, SWAP --------------------------
        LDM  R1, 100        # R1 = 100 (data base address)
        LDM  R2, 3          # R2 = 3
        ADD  R3, R1, R2     # R3 = 103     R2 from EX2, R1 from MEM
        STD  R3, 0(R1)      # M[100] = 103 R3 forwarded into the store
        LDD  R4, 0(R1)      # R4 = 103
        ADD  R5, R4, R2     # R5 = 106     load-use stall on R4
        PUSH R5             # M[FFF] = 106, SP = FFE
        SWAP R5, R2         # R5 = 3, R2 = 106
        POP  R6             # R6 = 106, SP = FFF
        SUB  R7, R6, R5     # R7 = 103     load-use on R6, R5 from SWAP
        STD  R7, 1(R1)      # M[101] = 103
        CMP  R7, R3         # Z = 1

# ---- part 2: INT 0 must give back the flags -------------------------------
        INT  0              # handler sets Z = 0, RTI restores Z = 1
        JZ   ok1            # taken only if the flags were restored
        LDM  R7, BAD
ok1:    LDM  R2, 1
        LDM  R4, 0
        LDM  R6, 8          # 8 passes

# ---- part 3: read-modify-write loop (hardware interrupt lands here) -------
loop:   LDD  R5, 1(R1)      # R5 = M[101]
        ADD  R5, R5, R4     # load-use stall
        STD  R5, 1(R1)      # M[101] += R4 -> 103 + (0+1+...+7) = 11F
        IADD R4, R4, 1      # R4 = 1 .. 8
        SUB  R6, R6, R2     # R6 = 7 .. 0
        JZ   done
        JMP  loop

# ---- part 4: INT 1, then SWAP right after a load --------------------------
done:   INT  1              # handler: R6 = 104, R7 = 0
        LDD  R2, 1(R1)      # R2 = 11F
        SWAP R2, R4         # R2 = 8, R4 = 11F  (second move reads the loaded R2)
        ADD  R3, R4, R2     # R3 = 11F + 8 = 127
        OUT  R3             # OUT.PORT = 127
        HLT

# ---- hardware interrupt handler -------------------------------------------
.ORG 90
        PUSH R3             # M[FFE] = 103
        LDM  R3, 50
        ADD  R3, R3, R3     # R3 = A0, flags change
        STD  R3, 2(R1)      # M[102] = A0
        POP  R3             # R3 = 103 again
        RTI

# ---- INT 0 handler ---------------------------------------------------------
.ORG A0
        PUSH R2
        LDM  R2, 5
        ADD  R2, R2, R2     # R2 = A, Z = 0
        POP  R2             # R2 = 106 again
        RTI

# ---- INT 1 handler ---------------------------------------------------------
.ORG B0
        SWAP R6, R7         # R6 = 103, R7 = 0
        IADD R6, R6, 1      # R6 = 104
        RTI
