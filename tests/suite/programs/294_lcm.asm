; ==========================================================================
; Program 294: LCM
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=17C0  R2=0  R3=15E5  R4=0  R5=1  R6=1  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 15E5
;   instructions executed: 2757
; ==========================================================================
; LCM
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R5, 0x800(R0)
        LDD  R2, 0x801(R0)
lc_l:   IADD R2, R2, 0x0
        JZ   lc_g
        MOV  R1, R5
        MOV  R7, R2
        CALL div
        MOV  R5, R2
        MOV  R2, R6
        JMP  lc_l
lc_g:   LDD  R1, 0x800(R0)
        MOV  R7, R5
        CALL div
        MOV  R1, R3
        LDD  R7, 0x801(R0)
        CALL mul
        OUT  R3
        INT  0
        HLT

div:    PUSH R4
        LDM  R3, 0x0
        LDM  R6, 0x0
        LDM  R4, 0x20
div_l:  SHL  R6, 0x1
        SHL  R1, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R6
div_c:  SHL  R3, 0x1
        CMP  R6, R7
        JC   div_n
        SUB  R6, R6, R7
        INC  R3
div_n:  IADD R4, R4, -0x1
        JZ   div_e
        JMP  div_l
div_e:  POP  R4
        RET

mul:    LDM  R3, 0x0
mul_l:  LDM  R6, 0x1
        AND  R6, R7, R6
        JZ   mul_s
        ADD  R3, R3, R1
mul_s:  SHL  R1, 0x1
        SHR  R7, 0x1
        JZ   mul_d
        JMP  mul_l
mul_d:  RET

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
0x0000005F
0x0000003B
