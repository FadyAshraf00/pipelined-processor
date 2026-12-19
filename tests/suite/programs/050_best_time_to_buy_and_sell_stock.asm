; ==========================================================================
; Program 050: Best Time to Buy and Sell Stock
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=807  R2=0  R3=F  R4=B5  R5=60  R6=51  R7=64
;   SP=FFF  Flags(C N Z)=100  OUT(1): B5
;   instructions executed: 73
; ==========================================================================
; Best Time to Buy and Sell Stock
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x8
        LDD  R3, 0x0(R1)
        LDM  R4, 0x0
st_l:   IADD R2, R2, -0x1
        JZ   st_d
        INC  R1
        LDD  R5, 0x0(R1)
        SUB  R6, R5, R3
        JN   st_nm
        SUB  R7, R4, R6
        JN   st_ub
        JMP  st_l
st_nm:  MOV  R3, R5
        JMP  st_l
st_ub:  MOV  R4, R6
        JMP  st_l
st_d:   OUT  R4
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
0x0000000F
0x00000060
0x000000C4
0x00000014
0x00000011
0x0000005E
0x00000014
0x00000060
