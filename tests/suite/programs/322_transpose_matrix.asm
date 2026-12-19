; ==========================================================================
; Program 322: Transpose Matrix
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=18  R2=0  R3=89D  R4=0  R5=5  R6=5  R7=819
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 486
; ==========================================================================
; Transpose Matrix
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x800
        LDM  R5, 0x0
tp_i:   LDM  R6, 0x5
        CMP  R5, R6
        JZ   tp_d
        IADD R3, R5, 0x880
        LDM  R4, 0x5
        INT  0
tp_j:   LDD  R1, 0x0(R7)
        STD  R1, 0x0(R3)
        INC  R7
        IADD R3, R3, 0x5
        IADD R4, R4, -0x1
        JZ   tp_ni
        INT  0
        JMP  tp_j
tp_ni:  INC  R5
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
0x00000018
0x0000002F
0xFFFFFFF8
0xFFFFFF9F
0x00000053
0x00000013
0x00000039
0x00000007
0xFFFFFFAB
0xFFFFFFD2
0xFFFFFFEA
0xFFFFFFFA
0xFFFFFFD4
0xFFFFFFC0
0xFFFFFFD6
0xFFFFFFF4
0xFFFFFFD5
0x00000003
0xFFFFFFA9
0x0000004A
0xFFFFFFF3
0x00000061
0x00000025
0x0000001C
0x00000018
