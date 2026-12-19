; ==========================================================================
; Program 326: Best Time to Buy and Sell Stock
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=96  R3=0  R4=28  R5=816  R6=28  R7=96
;   SP=FFF  Flags(C N Z)=100  OUT(1): 96
;   instructions executed: 815
; ==========================================================================
; Best Time to Buy and Sell Stock
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        LDM  R3, 0x17
        LDD  R4, 0x0(R5)
        LDM  R7, 0x0
st_l:   IADD R3, R3, -0x1
        INT  1
        JZ   st_d
        INC  R5
        LDD  R6, 0x0(R5)
        SUB  R1, R6, R4
        INT  0
        JN   st_nm
        SUB  R2, R7, R1
        JN   st_ub
        JMP  st_l
st_nm:  MOV  R4, R6
        JMP  st_l
st_ub:  MOV  R7, R1
        INT  0
        JMP  st_l
st_d:   OUT  R7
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
0x00000067
0x0000003E
0x0000004C
0x000000C0
0x000000C8
0x0000006E
0x00000031
0x0000003A
0x00000056
0x00000069
0x00000098
0x000000A7
0x000000AA
0x00000052
0x00000086
0x0000006C
0x000000B9
0x0000005B
0x00000093
0x00000071
0x000000C7
0x00000028
0x00000028
