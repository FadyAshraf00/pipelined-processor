; ==========================================================================
; Program 113: Matrix Addition
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=9  R2=27  R3=22  R4=49  R5=0  R6=0  R7=9
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 101
; ==========================================================================
; Matrix Addition
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x0
        LDM  R7, 0x9
ma_l:   LDD  R2, 0x800(R1)
        LDD  R3, 0x840(R1)
        NOP
        ADD  R4, R2, R3
        NOP
        STD  R4, 0x880(R1)
        INC  R1
        CMP  R1, R7
        NOP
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
0x0000005E
0x0000005F
0x00000053
0xFFFFFFA9
0xFFFFFFE6
0x0000003C
0x0000003E
0xFFFFFFDE
0x00000027
.ORG 840
0xFFFFFFD9
0x00000026
0xFFFFFFF7
0xFFFFFFEE
0xFFFFFFFF
0x0000005E
0x00000046
0x00000002
0x00000022
