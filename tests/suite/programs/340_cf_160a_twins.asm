; ==========================================================================
; Program 340: CF 160A Twins
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=CB  R3=804  R4=23  R5=4  R6=BB  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(1): 4
;   instructions executed: 929
; ==========================================================================
; CF 160A Twins
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0xB
        IADD R1, R1, 0x0
        JZ   tw_s
tw_o:   LDM  R3, 0x800
        MOV  R7, R1
tw_i:   LDD  R4, 0x0(R3)
        LDD  R2, 0x1(R3)
        CMP  R4, R2
        JC   tw_sw
        JMP  tw_c
tw_sw:  STD  R2, 0x0(R3)
        STD  R4, 0x1(R3)
tw_c:   INC  R3
        IADD R7, R7, -0x1
        JZ   tw_oe
        JMP  tw_i
tw_oe:  IADD R1, R1, -0x1
        JZ   tw_s
        JMP  tw_o
tw_s:   LDM  R3, 0x800
        INT  1
        LDM  R7, 0xC
        LDM  R6, 0x0
tw_t:   LDD  R4, 0x0(R3)
        ADD  R6, R6, R4
        INC  R3
        IADD R7, R7, -0x1
        JZ   tw_g
        INT  0
        JMP  tw_t
tw_g:   LDM  R3, 0x800
        LDM  R2, 0x0
        LDM  R5, 0x0
tw_k:   LDD  R4, 0x0(R3)
        ADD  R2, R2, R4
        SUB  R6, R6, R4
        INC  R5
        INC  R3
        CMP  R6, R2
        JC   tw_d
        JMP  tw_k
tw_d:   OUT  R5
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
0x00000008
0x0000001F
0x00000020
0x00000013
0x00000033
0x00000036
0x00000020
0x0000000E
0x00000011
0x00000022
0x0000003F
0x00000023
