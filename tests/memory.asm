# Memory instructions: PUSH, POP, LDM, LDD, STD
# Tests the structural hazard (fetch vs. memory stage) and load-use stalls.
# All numbers are hex.
# Run:   do run.do ../tests/memory.mem
#
# Expected after HLT:
#   R1 = 9   R2 = 100   R3 = 9   R4 = 5   R5 = E   R6 = F
#   Flags (C N Z) = 0 0 0   SP = FFF
#   Memory: M[FFF] = 5   M[FFE] = 9   M[103] = E   M[100] = F

.ORG 0
10

.ORG 10
LDM  R1, 5
LDM  R2, 100        # base address for LDD / STD
PUSH R1             # M[FFF] = 5, SP = FFE
LDM  R1, 9
PUSH R1             # M[FFE] = 9, SP = FFD
POP  R3             # SP = FFE, R3 = 9
POP  R4             # SP = FFF, R4 = 5
ADD  R5, R3, R4     # R5 = E     (load-use stall)
STD  R5, 3(R2)      # M[103] = E
LDD  R6, 3(R2)      # R6 = E
INC  R6             # R6 = F     (load-use stall)
STD  R6, 0(R2)      # M[100] = F
HLT
