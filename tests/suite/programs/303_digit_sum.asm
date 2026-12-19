; ==========================================================================
; Program 303: Digit Sum
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=9  R4=A  R5=1C  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 1C
;   instructions executed: 1860
; ==========================================================================
; Digit Sum
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R1, 0x800(R0)
        LDM  R5, 0x0
ds_l:   IADD R1, R1, 0x0
        JZ   ds_d
        INT  1
        MOV  R7, R1
        LDM  R4, 0xA
        CALL div
        ADD  R5, R5, R3
        MOV  R1, R6
        INT  0
        JMP  ds_l
ds_d:   OUT  R5
        INT  1
        HLT

div:    PUSH R2
        LDM  R6, 0x0
        LDM  R3, 0x0
        LDM  R2, 0x20
div_l:  SHL  R3, 0x1
        SHL  R7, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R3
div_c:  SHL  R6, 0x1
        CMP  R3, R4
        JC   div_n
        SUB  R3, R3, R4
        INC  R6
div_n:  IADD R2, R2, -0x1
        JZ   div_e
        JMP  div_l
div_e:  POP  R2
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
0x000176C5
