; ==========================================================================
; Program 350: Count Negative Numbers
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4  R2=80F  R3=0  R4=FFFFFFEF  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 4
;   instructions executed: 398
; ==========================================================================
; Count Negative Numbers
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        LDM  R7, 0xF
        NOP
        LDM  R1, 0x0
cn_l:   LDD  R4, 0x0(R2)
        NOP
        CMP  R4, R0
        NOP
        NOP
        JN   cn_y
        INT  1
        JMP  cn_n
cn_y:   INC  R1
        NOP
        INT  1
cn_n:   INC  R2
        IADD R7, R7, -0x1
        JZ   cn_d
        NOP
        JMP  cn_l
        NOP
        NOP
        NOP
cn_d:   OUT  R1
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
0x0000000E
0x00000015
0x0000001F
0x00000018
0x0000000C
0xFFFFFFDF
0x0000002E
0xFFFFFFF4
0x00000009
0x0000000C
0xFFFFFFED
0x00000018
0x00000030
0x00000022
0xFFFFFFEF
