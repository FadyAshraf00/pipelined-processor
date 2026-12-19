; ==========================================================================
; Program 257: Best Time to Buy and Sell Stock
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=A  R2=B9  R3=B  R4=1  R5=C3  R6=816  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): C3
;   instructions executed: 441
; ==========================================================================
; Best Time to Buy and Sell Stock
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R7, 0x17
        NOP
        NOP
        NOP
        LDD  R4, 0x0(R6)
        NOP
        LDM  R5, 0x0
        NOP
        NOP
st_l:   IADD R7, R7, -0x1
        JZ   st_d
        INC  R6
        NOP
        NOP
        NOP
        LDD  R3, 0x0(R6)
        NOP
        NOP
        SUB  R1, R3, R4
        NOP
        JN   st_nm
        NOP
        NOP
        NOP
        SUB  R2, R5, R1
        JN   st_ub
        NOP
        NOP
        NOP
        JMP  st_l
st_nm:  MOV  R4, R3
        JMP  st_l
        NOP
        NOP
        NOP
st_ub:  MOV  R5, R1
        JMP  st_l
st_d:   OUT  R5
        NOP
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
0x000000C1
0x00000052
0x0000000B
0x0000004C
0x00000008
0x0000003E
0x00000044
0x00000001
0x00000019
0x0000004F
0x00000094
0x00000026
0x00000065
0x00000009
0x00000072
0x0000000D
0x000000C4
0x00000083
0x00000038
0x0000003F
0x00000057
0x00000070
0x0000000B
