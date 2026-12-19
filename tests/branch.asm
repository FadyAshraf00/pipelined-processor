# Branches and calls: JZ, JN, JC, JMP, CALL, RET
# A taken JZ / JN / JC clears its flag. R7 must stay 0: it is only written
# on paths that should never run.
# All numbers are hex.
# Run:   do run.do ../tests/branch.mem
# Dynamic prediction build:   do run.do ../tests/branch.mem 0 0 1
#
# Expected after HLT:
#   R1 = 0   R2 = 6   R3 = 1   R4 = 66   R5 = FFFFFFFF   R6 = 1   R7 = 0
#   OUT.PORT = 66   Flags (C N Z) = 0 0 0   SP = FFF

.ORG 0
10

.ORG 10
        LDM  R1, 3          # loop counter
        LDM  R2, 0          # sum
        LDM  R3, 1
loop:   ADD  R2, R2, R1     # R2 = 3, 5, 6
        SUB  R1, R1, R3     # R1 = 2, 1, 0 (Z = 1 the last time)
        JZ   done           # taken once, clears Z
        JMP  loop
        LDM  R7, BAD        # never runs
done:   CALL func           # pushes the return address, SP = FFE
        OUT  R4             # OUT.PORT = 66
        SUB  R5, R1, R3     # 0 - 1 = FFFFFFFF: N = 1, C = 1 (borrow), Z = 0
        JN   neg            # taken, clears N
        LDM  R7, BAD
neg:    JC   carry          # taken, clears C
        LDM  R7, BAD
carry:  JZ   wrong          # Z = 0: not taken
        LDM  R6, 1
        HLT
wrong:  LDM  R7, BAD
        HLT

func:   LDM  R4, 66
        RET                 # SP back to FFF
