; ==========================================================================
; Program 115: Transpose Matrix
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=824  R2=8A9  R3=0  R4=FFFFFFEF  R5=0  R6=6  R7=6
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 308
; ==========================================================================
; Transpose Matrix
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        NOP
        LDM  R6, 0x0
tp_i:   LDM  R7, 0x6
        NOP
        CMP  R6, R7
        JZ   tp_d
        IADD R2, R6, 0x880
        LDM  R3, 0x6
        NOP
tp_j:   LDD  R4, 0x0(R1)
        STD  R4, 0x0(R2)
        INC  R1
        IADD R2, R2, 0x6
        IADD R3, R3, -0x1
        JZ   tp_ni
        JMP  tp_j
        NOP
tp_ni:  INC  R6
        JMP  tp_i
tp_d:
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
0x00000004
0xFFFFFFFF
0x00000034
0x00000008
0x00000010
0xFFFFFFF5
0x00000029
0x0000005D
0xFFFFFFE1
0xFFFFFFE2
0xFFFFFFC5
0xFFFFFFDF
0xFFFFFFE9
0x0000001E
0xFFFFFFD6
0xFFFFFFB3
0x0000000C
0x00000023
0xFFFFFFFD
0xFFFFFFC9
0xFFFFFFAF
0xFFFFFFCF
0xFFFFFFC4
0xFFFFFFA1
0xFFFFFFFD
0x00000004
0x00000014
0x00000059
0x00000025
0xFFFFFFA5
0x00000003
0x00000037
0x00000037
0xFFFFFFD3
0x0000003E
0xFFFFFFEF
