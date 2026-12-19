# One-operand instructions: NOP, SETC, IN, INC, NOT, OUT, HLT
# All numbers are hex.
# Run with IN.PORT = 5:   do run.do ../tests/one_operand.mem 5
#
# Expected after HLT:
#   R1 = FFFFFFF9   R2 = 00000000   other registers = 0
#   OUT.PORT = FFFFFFF9 (it shows 6 first)
#   Flags (C N Z) = 1 1 0      SP = FFF

.ORG 0
10              # reset vector: program starts at 10

.ORG 10
NOP
SETC            # C = 1
IN   R1         # R1 = 5
INC  R1         # R1 = 6        (IN result forwarded from EX2)   Z=0 N=0 C=0
NOT  R2         # R2 = FFFFFFFF                                    Z=0 N=1
INC  R2         # R2 = 0                                           Z=1 N=0 C=1
OUT  R1         # OUT.PORT = 6
NOT  R1         # R1 = FFFFFFF9                                    Z=0 N=1
OUT  R1         # OUT.PORT = FFFFFFF9
HLT
