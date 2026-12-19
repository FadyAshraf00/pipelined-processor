; ==========================================================================
; Program 320: Matrix Addition
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2B  R2=4  R3=0  R4=32  R5=0  R6=7  R7=4
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 246
; ==========================================================================
; Matrix Addition
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x0
        LDM  R2, 0x4
ma_l:   LDD  R6, 0x800(R7)
        LDD  R1, 0x840(R7)
        INT  0
        ADD  R4, R6, R1
        STD  R4, 0x880(R7)
        INT  1
        INC  R7
        INT  1
        CMP  R7, R2
        INT  1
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
0x00000015
0x0000003B
0x00000007
.ORG 840
0xFFFFFFE6
0x00000034
0xFFFFFFE9
0x0000002B
