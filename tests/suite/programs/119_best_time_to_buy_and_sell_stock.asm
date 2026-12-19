; ==========================================================================
; Program 119: Best Time to Buy and Sell Stock
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=803  R2=0  R3=1  R4=58  R5=59  R6=58  R7=FFFFFFA8
;   SP=FFF  Flags(C N Z)=100  OUT(1): 58
;   instructions executed: 43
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
        LDM  R2, 0x4
        NOP
        LDD  R3, 0x0(R1)
        LDM  R4, 0x0
st_l:   IADD R2, R2, -0x1
        NOP
        JZ   st_d
        INC  R1
        NOP
        LDD  R5, 0x0(R1)
        SUB  R6, R5, R3
        JN   st_nm
        SUB  R7, R4, R6
        JN   st_ub
        JMP  st_l
st_nm:  MOV  R3, R5
        JMP  st_l
        NOP
st_ub:  MOV  R4, R6
        NOP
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
0x00000085
0x00000056
0x00000001
0x00000059
