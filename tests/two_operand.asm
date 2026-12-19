# Two-operand instructions and data forwarding:
# LDM, ADD, SUB, AND, MOV, SWAP, IADD, CMP, SHL, SHR
# Almost every instruction uses the result of the one just before it.
# All numbers are hex.
# Run:   do run.do ../tests/two_operand.mem
#
# Expected after HLT:
#   R1 = 2   R2 = 30   R3 = A   R4 = 7   R5 = 2   R6 = 7   R7 = B
#   Flags (C N Z) = 1 0 0      SP = FFF

.ORG 0
10

.ORG 10
LDM  R1, 7          # R1 = 7
LDM  R2, 3          # R2 = 3
ADD  R3, R1, R2     # R3 = A    (R2 from EX2, R1 from MEM)
SUB  R4, R3, R2     # R4 = 7
AND  R5, R4, R3     # R5 = 7 AND A = 2
MOV  R6, R5         # R6 = 2
SWAP R6, R1         # R6 = 7, R1 = 2   (old R6 comes from MEM forwarding)
IADD R7, R6, 10     # R7 = 7 + 10 = 17 
CMP  R7, R7         # Z = 1
SHL  R2, 4          # R2 = 30                    Z=0 N=0 C=0
SHR  R7, 1          # R7 = B, bit shifted out = 1 -> C=1
HLT
