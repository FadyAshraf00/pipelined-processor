; ==========================================================================
; Program 251: Matrix Addition
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=10  R3=FFFFFFE8  R4=10  R5=2  R6=0  R7=FFFFFFEA
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 244
; ==========================================================================
; Matrix Addition
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x0
        LDM  R4, 0x10
        NOP
        NOP
ma_l:   LDD  R5, 0x800(R2)
        NOP
        NOP
        LDD  R3, 0x840(R2)
        NOP
        ADD  R7, R5, R3
        STD  R7, 0x880(R2)
        NOP
        INC  R2
        NOP
        NOP
        NOP
        CMP  R2, R4
        JZ   ma_d
        JMP  ma_l
ma_d:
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
0x0000005A
0x0000004D
0xFFFFFF9F
0x00000015
0x00000040
0x00000008
0xFFFFFFA3
0x00000035
0xFFFFFFA2
0xFFFFFFE3
0x00000037
0xFFFFFFFF
0x00000040
0x00000034
0x00000032
0x00000002
.ORG 840
0xFFFFFFD6
0xFFFFFFF7
0x00000061
0xFFFFFFE9
0xFFFFFFB5
0xFFFFFFF0
0xFFFFFFE7
0x00000048
0xFFFFFFE8
0xFFFFFFC6
0xFFFFFFC0
0x00000014
0xFFFFFFC3
0xFFFFFFB8
0x0000005A
0xFFFFFFE8
