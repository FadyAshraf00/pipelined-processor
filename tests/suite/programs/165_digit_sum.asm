; ==========================================================================
; Program 165: Digit Sum
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=A  R3=0  R4=10  R5=0  R6=0  R7=5
;   SP=FFF  Flags(C N Z)=000  OUT(1): 10
;   instructions executed: 1693
; ==========================================================================
; Digit Sum
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R5, 0x800(R0)
        LDM  R4, 0x0
ds_l:   IADD R5, R5, 0x0
        JZ   ds_d
        MOV  R1, R5
        LDM  R2, 0xA
        CALL div
        ADD  R4, R4, R7
        MOV  R5, R6
        JMP  ds_l
ds_d:   OUT  R4
        HLT

div:    PUSH R3
        LDM  R6, 0x0
        LDM  R7, 0x0
        LDM  R3, 0x20
div_l:  SHL  R7, 0x1
        SHL  R1, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R7
div_c:  SHL  R6, 0x1
        CMP  R7, R2
        JC   div_n
        SUB  R7, R7, R2
        INC  R6
div_n:  IADD R3, R3, -0x1
        JZ   div_e
        JMP  div_l
div_e:  POP  R3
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
0x0000C83E
