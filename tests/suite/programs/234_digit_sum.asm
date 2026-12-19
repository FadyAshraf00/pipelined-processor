; ==========================================================================
; Program 234: Digit Sum
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=A  R4=0  R5=1  R6=0  R7=8
;   SP=FFF  Flags(C N Z)=000  OUT(1): 8
;   instructions executed: 2338
; ==========================================================================
; Digit Sum
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R4, 0x800(R0)
        NOP
        NOP
        LDM  R7, 0x0
        NOP
ds_l:   IADD R4, R4, 0x0
        NOP
        NOP
        NOP
        JZ   ds_d
        MOV  R2, R4
        LDM  R3, 0xA
        CALL div
        NOP
        ADD  R7, R7, R5
        NOP
        MOV  R4, R6
        NOP
        NOP
        JMP  ds_l
        NOP
        NOP
        NOP
ds_d:   OUT  R7
        HLT

div:    PUSH R1
        NOP
        NOP
        NOP
        LDM  R6, 0x0
        NOP
        NOP
        NOP
        LDM  R5, 0x0
        NOP
        NOP
        LDM  R1, 0x20
        NOP
        NOP
div_l:  SHL  R5, 0x1
        SHL  R2, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R5
        NOP
        NOP
div_c:  SHL  R6, 0x1
        CMP  R5, R3
        NOP
        NOP
        NOP
        JC   div_n
        NOP
        NOP
        SUB  R5, R5, R3
        INC  R6
        NOP
        NOP
div_n:  IADD R1, R1, -0x1
        JZ   div_e
        JMP  div_l
div_e:  POP  R1
        NOP
        NOP
        RET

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
0x000028B5
