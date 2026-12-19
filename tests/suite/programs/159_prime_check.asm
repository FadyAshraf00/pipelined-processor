; ==========================================================================
; Program 159: Prime Check
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=D3  R2=0  R3=0  R4=E1  R5=1  R6=F  R7=1
;   SP=FFF  Flags(C N Z)=010  OUT(1): 1
;   instructions executed: 4856
; ==========================================================================
; Prime Check
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0xD3
        LDM  R6, 0x2
        LDM  R7, 0x2
        CMP  R1, R7
        JC   ip_np
ip_l:   MOV  R7, R6
        MOV  R2, R6
        CALL mul
        CMP  R1, R4
        JC   ip_p
        MOV  R7, R1
        MOV  R2, R6
        CALL div
        IADD R5, R5, 0x0
        JZ   ip_np
        INC  R6
        JMP  ip_l
ip_p:   LDM  R7, 0x1
        OUT  R7
        JMP  ip_e
ip_np:  LDM  R7, 0x0
        OUT  R7
ip_e:
        HLT

mul:    LDM  R4, 0x0
mul_l:  LDM  R5, 0x1
        AND  R5, R2, R5
        JZ   mul_s
        ADD  R4, R4, R7
mul_s:  SHL  R7, 0x1
        SHR  R2, 0x1
        JZ   mul_d
        JMP  mul_l
mul_d:  RET

div:    PUSH R3
        LDM  R4, 0x0
        LDM  R5, 0x0
        LDM  R3, 0x20
div_l:  SHL  R5, 0x1
        SHL  R7, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R5
div_c:  SHL  R4, 0x1
        CMP  R5, R2
        JC   div_n
        SUB  R5, R5, R2
        INC  R4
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

