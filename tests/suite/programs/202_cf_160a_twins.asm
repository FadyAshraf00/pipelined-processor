; ==========================================================================
; Program 202: CF 160A Twins
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=12  R3=19  R4=801  R5=0  R6=0  R7=19
;   SP=FFF  Flags(C N Z)=010  OUT(1): 1
;   instructions executed: 41
; ==========================================================================
; CF 160A Twins
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x1
        IADD R5, R5, 0x0
        JZ   tw_s
tw_o:   LDM  R4, 0x800
        MOV  R6, R5
tw_i:   LDD  R3, 0x0(R4)
        LDD  R7, 0x1(R4)
        CMP  R3, R7
        JC   tw_sw
        JMP  tw_c
tw_sw:  STD  R7, 0x0(R4)
        STD  R3, 0x1(R4)
tw_c:   INC  R4
        IADD R6, R6, -0x1
        JZ   tw_oe
        JMP  tw_i
tw_oe:  IADD R5, R5, -0x1
        JZ   tw_s
        JMP  tw_o
tw_s:   LDM  R4, 0x800
        LDM  R6, 0x2
        LDM  R2, 0x0
tw_t:   LDD  R3, 0x0(R4)
        ADD  R2, R2, R3
        INC  R4
        IADD R6, R6, -0x1
        JZ   tw_g
        JMP  tw_t
tw_g:   LDM  R4, 0x800
        LDM  R7, 0x0
        LDM  R1, 0x0
tw_k:   LDD  R3, 0x0(R4)
        ADD  R7, R7, R3
        SUB  R2, R2, R3
        INC  R1
        INC  R4
        CMP  R2, R7
        JC   tw_d
        JMP  tw_k
tw_d:   OUT  R1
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
0x00000019
0x00000012
