; ==========================================================================
; Program 188: Best Time to Buy and Sell Stock
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=A0  R2=B2  R3=0  R4=817  R5=FFFFFFF1  R6=12  R7=A0
;   SP=FFF  Flags(C N Z)=100  OUT(1): A0
;   instructions executed: 216
; ==========================================================================
; Best Time to Buy and Sell Stock
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        LDM  R3, 0x18
        LDD  R6, 0x0(R4)
        LDM  R1, 0x0
st_l:   IADD R3, R3, -0x1
        JZ   st_d
        INC  R4
        LDD  R2, 0x0(R4)
        SUB  R7, R2, R6
        JN   st_nm
        SUB  R5, R1, R7
        JN   st_ub
        JMP  st_l
st_nm:  MOV  R6, R2
        JMP  st_l
st_ub:  MOV  R1, R7
        JMP  st_l
st_d:   OUT  R1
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
0x00000046
0x000000BE
0x00000086
0x0000005D
0x00000054
0x000000AC
0x00000057
0x000000B6
0x00000096
0x0000003A
0x00000023
0x00000096
0x00000061
0x00000031
0x000000A0
0x000000B4
0x000000AD
0x0000003D
0x0000006D
0x00000091
0x00000012
0x00000012
0x00000093
0x000000B2
