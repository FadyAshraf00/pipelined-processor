; ==========================================================================
; Program 087: LCM
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4100  R2=0  R3=3E76  R4=1  R5=0  R6=1  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 3E76
;   instructions executed: 3988
; ==========================================================================
; LCM
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R6, 0x800(R0)
        LDD  R7, 0x801(R0)
        NOP
lc_l:   IADD R7, R7, 0x0
        JZ   lc_g
        MOV  R1, R6
        MOV  R2, R7
        NOP
        CALL div
        MOV  R6, R7
        NOP
        MOV  R7, R4
        JMP  lc_l
lc_g:   LDD  R1, 0x800(R0)
        MOV  R2, R6
        CALL div
        MOV  R1, R3
        LDD  R2, 0x801(R0)
        CALL mul
        OUT  R3
        NOP
        HLT

div:    PUSH R5
        LDM  R3, 0x0
        LDM  R4, 0x0
        NOP
        LDM  R5, 0x20
div_l:  SHL  R4, 0x1
        NOP
        SHL  R1, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R4
div_c:  SHL  R3, 0x1
        NOP
        CMP  R4, R2
        JC   div_n
        SUB  R4, R4, R2
        INC  R3
div_n:  IADD R5, R5, -0x1
        JZ   div_e
        NOP
        JMP  div_l
div_e:  POP  R5
        RET

mul:    LDM  R3, 0x0
mul_l:  LDM  R4, 0x1
        AND  R4, R2, R4
        NOP
        JZ   mul_s
        NOP
        ADD  R3, R3, R1
        NOP
mul_s:  SHL  R1, 0x1
        SHR  R2, 0x1
        JZ   mul_d
        JMP  mul_l
        NOP
mul_d:  RET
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
0x00000041
0x000000F6
