; ==========================================================================
; Program 182: Matrix Addition
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=3C  R3=25  R4=19  R5=19  R6=61  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 202
; ==========================================================================
; Matrix Addition
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x0
        LDM  R4, 0x19
ma_l:   LDD  R2, 0x800(R5)
        LDD  R3, 0x840(R5)
        ADD  R6, R2, R3
        STD  R6, 0x880(R5)
        INC  R5
        CMP  R5, R4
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
0xFFFFFFCA
0x0000001D
0xFFFFFFBF
0x0000002C
0xFFFFFFEA
0xFFFFFFB8
0xFFFFFFBD
0x0000000B
0x00000052
0xFFFFFFC8
0x00000035
0x0000005E
0xFFFFFFB0
0x00000006
0x00000007
0xFFFFFFF3
0xFFFFFFF9
0xFFFFFFC8
0xFFFFFFD3
0xFFFFFFAA
0x00000055
0x00000018
0xFFFFFFF3
0x0000002D
0x0000003C
.ORG 840
0xFFFFFFD2
0x00000027
0xFFFFFFC9
0xFFFFFFD7
0x0000003E
0x0000001B
0x0000001D
0x00000023
0xFFFFFFBF
0xFFFFFFC1
0xFFFFFFE0
0x00000008
0xFFFFFFFA
0x0000004A
0x00000060
0x00000040
0xFFFFFFFD
0x0000003E
0x0000002A
0xFFFFFFC0
0x00000032
0xFFFFFFD7
0xFFFFFFBB
0xFFFFFFEC
0x00000025
