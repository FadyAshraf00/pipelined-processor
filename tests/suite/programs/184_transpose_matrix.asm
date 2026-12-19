; ==========================================================================
; Program 184: Transpose Matrix
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8A9  R2=6  R3=38  R4=0  R5=0  R6=824  R7=6
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 294
; ==========================================================================
; Transpose Matrix
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R2, 0x0
tp_i:   LDM  R7, 0x6
        CMP  R2, R7
        JZ   tp_d
        IADD R1, R2, 0x880
        LDM  R4, 0x6
tp_j:   LDD  R3, 0x0(R6)
        STD  R3, 0x0(R1)
        INC  R6
        IADD R1, R1, 0x6
        IADD R4, R4, -0x1
        JZ   tp_ni
        JMP  tp_j
tp_ni:  INC  R2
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
0x00000043
0xFFFFFFCA
0x00000050
0x0000005E
0xFFFFFFD6
0xFFFFFFCB
0x00000049
0xFFFFFFB2
0x0000002A
0x00000018
0xFFFFFFFC
0xFFFFFFC1
0x00000043
0x0000000F
0x0000002D
0xFFFFFFEA
0xFFFFFFF2
0xFFFFFFF7
0xFFFFFFF9
0xFFFFFFC6
0xFFFFFFD1
0x00000059
0xFFFFFFA4
0x00000018
0x00000056
0x0000003B
0x00000061
0x00000038
0xFFFFFFCD
0x0000003E
0xFFFFFFC6
0xFFFFFFB2
0xFFFFFFD7
0x00000032
0xFFFFFFAD
0x00000038
