; ==========================================================================
; Program 271: CF 160A Twins
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=91  R2=0  R3=90  R4=802  R5=0  R6=3E  R7=2
;   SP=FFF  Flags(C N Z)=010  OUT(1): 2
;   instructions executed: 420
; ==========================================================================
; CF 160A Twins
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x5
        IADD R2, R2, 0x0
        JZ   tw_s
tw_o:   LDM  R4, 0x800
        MOV  R5, R2
        NOP
        NOP
        NOP
tw_i:   LDD  R6, 0x0(R4)
        LDD  R1, 0x1(R4)
        CMP  R6, R1
        NOP
        NOP
        JC   tw_sw
        NOP
        JMP  tw_c
        NOP
tw_sw:  STD  R1, 0x0(R4)
        STD  R6, 0x1(R4)
        NOP
tw_c:   INC  R4
        NOP
        NOP
        NOP
        IADD R5, R5, -0x1
        JZ   tw_oe
        NOP
        NOP
        NOP
        JMP  tw_i
tw_oe:  IADD R2, R2, -0x1
        JZ   tw_s
        NOP
        JMP  tw_o
        NOP
tw_s:   LDM  R4, 0x800
        LDM  R5, 0x6
        NOP
        NOP
        NOP
        LDM  R3, 0x0
        NOP
        NOP
tw_t:   LDD  R6, 0x0(R4)
        NOP
        NOP
        ADD  R3, R3, R6
        INC  R4
        NOP
        NOP
        NOP
        IADD R5, R5, -0x1
        JZ   tw_g
        JMP  tw_t
        NOP
tw_g:   LDM  R4, 0x800
        LDM  R1, 0x0
        NOP
        NOP
        NOP
        LDM  R7, 0x0
        NOP
        NOP
        NOP
tw_k:   LDD  R6, 0x0(R4)
        ADD  R1, R1, R6
        NOP
        NOP
        NOP
        SUB  R3, R3, R6
        NOP
        NOP
        INC  R7
        NOP
        INC  R4
        NOP
        CMP  R3, R1
        JC   tw_d
        JMP  tw_k
tw_d:   OUT  R7
        NOP
        NOP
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
0x00000016
0x00000010
0x00000053
0x0000003E
0x00000035
0x00000035
