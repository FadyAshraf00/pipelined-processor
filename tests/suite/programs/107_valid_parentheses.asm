; ==========================================================================
; Program 107: Valid Parentheses
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80C  R2=2  R3=0  R4=1  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 0
;   instructions executed: 207
; ==========================================================================
; Valid Parentheses
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R7, 0x0
bp_l:   LDD  R2, 0x0(R1)
        IADD R2, R2, 0x0
        NOP
        JZ   bp_end
        LDM  R3, 0x1
        AND  R3, R2, R3
        JZ   bp_cl
        PUSH R2
        INC  R7
        JMP  bp_nx
bp_cl:  IADD R7, R7, 0x0
        JZ   bp_bad
        POP  R4
        IADD R7, R7, -0x1
        INC  R4
        CMP  R4, R2
        NOP
        JZ   bp_nx
        JMP  bp_bad
bp_nx:  INC  R1
        JMP  bp_l
bp_end: IADD R7, R7, 0x0
        JZ   bp_ok
        NOP
bp_bad: IADD R7, R7, 0x0
        JZ   bp_ub
        POP  R4
        NOP
        IADD R7, R7, -0x1
        JMP  bp_bad
bp_ub:  LDM  R5, 0x0
        OUT  R5
        NOP
        JMP  bp_e
bp_ok:  LDM  R5, 0x1
        OUT  R5
bp_e:
        HLT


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

; ---- data
.ORG 800
0x00000001
0x00000001
0x00000005
0x00000003
0x00000001
0x00000005
0x00000006
0x00000003
0x00000004
0x00000002
0x00000003
0x00000004
0x00000002
0x00000002
0x00000005
0x00000006
0x00000005
0x00000001
0x00000001
0x00000002
0x00000005
0x00000006
0x00000002
0x00000005
0x00000001
0x00000002
0x00000003
0x00000003
0x00000004
0x00000004
0x00000005
0x00000006
0x00000006
0x00000003
0x00000001
0x00000005
0x00000006
0x00000001
0x00000002
0x00000003
0x00000004
0x00000002
0x00000004
0x00000000
