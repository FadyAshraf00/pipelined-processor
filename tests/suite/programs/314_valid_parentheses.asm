; ==========================================================================
; Program 314: Valid Parentheses
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=1  R4=0  R5=0  R6=81A  R7=6
;   SP=FFF  Flags(C N Z)=000  OUT(1): 1
;   instructions executed: 1076
; ==========================================================================
; Valid Parentheses
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R5, 0x0
bp_l:   LDD  R4, 0x0(R6)
        IADD R4, R4, 0x0
        JZ   bp_end
        LDM  R1, 0x1
        AND  R1, R4, R1
        INT  1
        JZ   bp_cl
        PUSH R4
        INC  R5
        JMP  bp_nx
bp_cl:  IADD R5, R5, 0x0
        INT  1
        JZ   bp_bad
        INT  1
        POP  R7
        IADD R5, R5, -0x1
        INC  R7
        CMP  R7, R4
        JZ   bp_nx
        JMP  bp_bad
bp_nx:  INC  R6
        JMP  bp_l
bp_end: IADD R5, R5, 0x0
        JZ   bp_ok
bp_bad: IADD R5, R5, 0x0
        JZ   bp_ub
        POP  R7
        IADD R5, R5, -0x1
        JMP  bp_bad
bp_ub:  LDM  R3, 0x0
        OUT  R3
        JMP  bp_e
bp_ok:  LDM  R3, 0x1
        OUT  R3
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
0x00000003
0x00000003
0x00000005
0x00000006
0x00000004
0x00000005
0x00000005
0x00000006
0x00000006
0x00000004
0x00000005
0x00000005
0x00000006
0x00000005
0x00000001
0x00000002
0x00000005
0x00000003
0x00000004
0x00000003
0x00000004
0x00000003
0x00000004
0x00000006
0x00000006
0x00000006
0x00000000
