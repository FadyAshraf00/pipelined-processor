; ==========================================================================
; Program 133: CF 160A Twins
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=804  R2=0  R3=47  R4=13D  R5=D1  R6=0  R7=4
;   SP=FFF  Flags(C N Z)=010  OUT(1): 4
;   instructions executed: 528
; ==========================================================================
; CF 160A Twins
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x8
        IADD R6, R6, 0x0
        NOP
        JZ   tw_s
tw_o:   LDM  R1, 0x800
        MOV  R2, R6
tw_i:   LDD  R3, 0x0(R1)
        LDD  R4, 0x1(R1)
        CMP  R3, R4
        JC   tw_sw
        JMP  tw_c
tw_sw:  STD  R4, 0x0(R1)
        NOP
        STD  R3, 0x1(R1)
tw_c:   INC  R1
        IADD R2, R2, -0x1
        JZ   tw_oe
        JMP  tw_i
tw_oe:  IADD R6, R6, -0x1
        NOP
        JZ   tw_s
        NOP
        JMP  tw_o
tw_s:   LDM  R1, 0x800
        LDM  R2, 0x9
        NOP
        LDM  R5, 0x0
tw_t:   LDD  R3, 0x0(R1)
        ADD  R5, R5, R3
        INC  R1
        IADD R2, R2, -0x1
        JZ   tw_g
        NOP
        JMP  tw_t
tw_g:   LDM  R1, 0x800
        NOP
        LDM  R4, 0x0
        LDM  R7, 0x0
        NOP
tw_k:   LDD  R3, 0x0(R1)
        ADD  R4, R4, R3
        SUB  R5, R5, R3
        INC  R7
        INC  R1
        NOP
        CMP  R5, R4
        JC   tw_d
        JMP  tw_k
        NOP
tw_d:   OUT  R7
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
0x00000026
0x00000036
0x0000003F
0x00000048
0x00000024
0x00000053
0x00000047
0x00000012
0x0000005B
