; ==========================================================================
; Program 225: LCM
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=104  R3=1A0  R4=0  R5=1  R6=2  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 104
;   instructions executed: 1869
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
        LDD  R4, 0x801(R0)
lc_l:   IADD R4, R4, 0x0
        JZ   lc_g
        NOP
        MOV  R3, R6
        NOP
        NOP
        MOV  R7, R4
        NOP
        NOP
        NOP
        CALL div
        MOV  R6, R4
        MOV  R4, R5
        JMP  lc_l
        NOP
        NOP
lc_g:   LDD  R3, 0x800(R0)
        NOP
        NOP
        MOV  R7, R6
        CALL div
        MOV  R3, R2
        NOP
        NOP
        NOP
        LDD  R7, 0x801(R0)
        CALL mul
        OUT  R2
        HLT

div:    PUSH R1
        NOP
        NOP
        LDM  R2, 0x0
        LDM  R5, 0x0
        LDM  R1, 0x20
        NOP
        NOP
div_l:  SHL  R5, 0x1
        SHL  R3, 0x1
        JC   div_1
        NOP
        JMP  div_c
        NOP
        NOP
div_1:  INC  R5
        NOP
        NOP
        NOP
div_c:  SHL  R2, 0x1
        CMP  R5, R7
        NOP
        NOP
        JC   div_n
        NOP
        SUB  R5, R5, R7
        INC  R2
div_n:  IADD R1, R1, -0x1
        JZ   div_e
        JMP  div_l
        NOP
        NOP
        NOP
div_e:  POP  R1
        NOP
        RET

mul:    LDM  R2, 0x0
        NOP
mul_l:  LDM  R5, 0x1
        AND  R5, R7, R5
        NOP
        JZ   mul_s
        ADD  R2, R2, R3
mul_s:  SHL  R3, 0x1
        NOP
        NOP
        SHR  R7, 0x1
        JZ   mul_d
        NOP
        NOP
        JMP  mul_l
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
0x0000001A
0x00000014
