; ==========================================================================
; Program 141: Minimum Element
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=0  R4=FFFFFC8D  R5=6E2  R6=813  R7=36F
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFC8D
;   instructions executed: 142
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
        LDM  R3, 0x14
        LDD  R4, 0x0(R6)
mn_l:   IADD R3, R3, -0x1
        JZ   mn_d
        INC  R6
        LDD  R7, 0x0(R6)
        SUB  R5, R7, R4
        JN   mn_u
        JMP  mn_l
mn_u:   MOV  R4, R7
        JMP  mn_l
mn_d:   OUT  R4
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
0x000000F6
0x00000114
0xFFFFFD8C
0x0000019B
0xFFFFFC8D
0xFFFFFD71
0xFFFFFD59
0xFFFFFF3D
0xFFFFFD1F
0x0000002E
0x000001B5
0x00000183
0xFFFFFFAC
0xFFFFFFF3
0x000001F7
0xFFFFFD5B
0xFFFFFE51
0x000001A7
0x00000065
0x0000036F
