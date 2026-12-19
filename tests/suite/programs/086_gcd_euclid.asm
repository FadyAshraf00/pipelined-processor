; ==========================================================================
; Program 086: GCD (Euclid)
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=1  R3=1F  R4=0  R5=0  R6=1  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 1
;   instructions executed: 2697
; ==========================================================================
; GCD (Euclid)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R6, 0x800(R0)
        NOP
        LDD  R7, 0x801(R0)
gm_l:   IADD R7, R7, 0x0
        JZ   gm_d
        MOV  R1, R6
        MOV  R2, R7
        CALL div
        MOV  R6, R7
        NOP
        MOV  R7, R4
        JMP  gm_l
gm_d:   OUT  R6
        HLT

div:    PUSH R5
        NOP
        LDM  R3, 0x0
        NOP
        LDM  R4, 0x0
        LDM  R5, 0x20
div_l:  SHL  R4, 0x1
        SHL  R1, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R4
        NOP
div_c:  SHL  R3, 0x1
        CMP  R4, R2
        JC   div_n
        NOP
        SUB  R4, R4, R2
        NOP
        INC  R3
        NOP
div_n:  IADD R5, R5, -0x1
        NOP
        JZ   div_e
        JMP  div_l
div_e:  POP  R5
        RET
        NOP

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
0x0000BE4A
0x00001639
