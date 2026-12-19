; ==========================================================================
; Program 002: Maximum Element
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=810  R2=0  R3=3E0  R4=21E  R5=1C2  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 3E0
;   instructions executed: 121
; ==========================================================================
; Maximum Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x11
        LDD  R3, 0x0(R1)
mx_l:   IADD R2, R2, -0x1
        JZ   mx_d
        INC  R1
        LDD  R4, 0x0(R1)
        SUB  R5, R3, R4
        JN   mx_u
        JMP  mx_l
mx_u:   MOV  R3, R4
        JMP  mx_l
mx_d:   OUT  R3
        STD  R3, 0xC00(R0)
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
0x000003BF
0x00000049
0x00000269
0x000002B9
0xFFFFFEF2
0x00000311
0x00000343
0x000003E0
0xFFFFFDA6
0xFFFFFDC4
0x00000029
0xFFFFFFF6
0xFFFFFF56
0x00000313
0xFFFFFEDA
0xFFFFFD13
0x0000021E
