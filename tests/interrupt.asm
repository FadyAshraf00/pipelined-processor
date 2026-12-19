# Interrupts: INT 0, INT 1, RTI, and the hardware interrupt (INTR.IN)
# Flags must survive the handlers: each handler changes the flags and RTI
# restores them.
# All numbers are hex.
# Run with the hardware interrupt 60 (decimal) cycles after reset:
#   do run.do ../tests/interrupt.mem 0 60
# Cycle 60 lands inside the counting loop (20 passes, about 100 cycles long).
# Any cycle before HLT should give the same final registers.
#
# Expected after HLT:
#   R1 = 0   R2 = 1   R3 = 0   R4 = 14   R5 = 140   R6 = B1   R7 = C8
#   OUT.PORT = 14   Flags (C N Z) = 0 0 0   SP = FFF
#   R7 = C8 shows the hardware-interrupt handler ran (R7 = 0: it never ran).
#   R7 = BAD means the flags were not restored after INT 0.

.ORG 0
10              # M[0]: reset vector
80              # M[1]: hardware interrupt handler
60              # M[2]: INT 0 handler
70              # M[3]: INT 1 handler

.ORG 10
        LDM  R1, 0
        LDM  R2, 1
        CMP  R1, R1         # Z = 1
        INT  0              # handler sets Z = 0, RTI restores Z = 1
        JZ   z_ok           # taken only if the flags were restored
        LDM  R7, BAD
z_ok:   INT  1
        LDM  R3, 14         # loop 20 times
        LDM  R4, 0
loop:   ADD  R4, R4, R2     # R4 counts up
        SUB  R3, R3, R2
        JZ   end
        JMP  loop
end:    OUT  R4             # OUT.PORT = 14
        HLT

.ORG 60                     # INT 0
        LDM  R5, A0
        ADD  R5, R5, R5     # R5 = 140, Z = 0
        RTI

.ORG 70                     # INT 1
        LDM  R6, B1
        RTI

.ORG 80                     # hardware interrupt
        LDM  R7, C7
        INC  R7             # R7 = C8, flags change
        RTI
