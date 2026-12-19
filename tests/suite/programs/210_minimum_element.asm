; ==========================================================================
; Program 210: Minimum Element
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=807  R2=0  R3=FFFFFEAC  R4=0  R5=0  R6=529  R7=3D5
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFEAC
;   instructions executed: 107
; ==========================================================================
; Minimum Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x8
        LDD  R3, 0x0(R1)
        NOP
        NOP
        NOP
mn_l:   IADD R2, R2, -0x1
        NOP
        NOP
        JZ   mn_d
        NOP
        NOP
        NOP
        INC  R1
        LDD  R7, 0x0(R1)
        SUB  R6, R7, R3
        JN   mn_u
        NOP
        JMP  mn_l
        NOP
mn_u:   MOV  R3, R7
        NOP
        NOP
        JMP  mn_l
mn_d:   OUT  R3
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
0x0000035B
0xFFFFFF44
0xFFFFFEAC
0xFFFFFF48
0x00000226
0x00000067
0x0000025A
0x000003D5
