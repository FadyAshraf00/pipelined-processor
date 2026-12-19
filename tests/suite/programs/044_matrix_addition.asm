; ==========================================================================
; Program 044: Matrix Addition
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=9  R2=FFFFFFF7  R3=51  R4=48  R5=0  R6=0  R7=9
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 74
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
        ADD  R4, R2, R3
        STD  R4, 0x880(R1)
        INC  R1
        CMP  R1, R7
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
0xFFFFFFE4
0x0000002B
0xFFFFFFFF
0x00000028
0x00000009
0xFFFFFFCB
0xFFFFFFDD
0xFFFFFFE5
0xFFFFFFF7
.ORG 840
0xFFFFFFA2
0xFFFFFFE5
0x00000062
0x00000060
0x0000002C
0xFFFFFF9D
0xFFFFFFBD
0xFFFFFFC1
0x00000051
