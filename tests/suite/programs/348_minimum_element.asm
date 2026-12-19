; ==========================================================================
; Program 348: Minimum Element
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=FFFFFFC4  R4=FFFFFC9E  R5=0  R6=80C  R7=326
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFC9E
;   instructions executed: 325
; ==========================================================================
; Minimum Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R2, 0xD
        NOP
        NOP
        NOP
        INT  0
        LDD  R4, 0x0(R6)
mn_l:   IADD R2, R2, -0x1
        NOP
        NOP
        JZ   mn_d
        NOP
        NOP
        INC  R6
        NOP
        LDD  R3, 0x0(R6)
        NOP
        NOP
        SUB  R7, R3, R4
        JN   mn_u
        INT  1
        NOP
        JMP  mn_l
        NOP
        INT  0
mn_u:   MOV  R4, R3
        NOP
        NOP
        JMP  mn_l
mn_d:   OUT  R4
        INT  0
        NOP
        NOP
        NOP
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
0x00000318
0x0000011F
0x0000013A
0x000000F1
0x0000034E
0xFFFFFCE7
0xFFFFFE6D
0xFFFFFF68
0x00000095
0xFFFFFCB1
0xFFFFFC9E
0xFFFFFF72
0xFFFFFFC4
