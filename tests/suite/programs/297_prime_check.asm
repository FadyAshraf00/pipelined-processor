; ==========================================================================
; Program 297: Prime Check
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2  R2=1  R3=1  R4=0  R5=2  R6=0  R7=4
;   SP=FFF  Flags(C N Z)=010  OUT(1): 1
;   instructions executed: 58
; ==========================================================================
; Prime Check
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x2
        LDM  R1, 0x2
        LDM  R3, 0x2
        CMP  R5, R3
        JC   ip_np
ip_l:   MOV  R3, R1
        INT  1
        MOV  R6, R1
        CALL mul
        CMP  R5, R7
        JC   ip_p
        MOV  R3, R5
        MOV  R6, R1
        CALL div
        IADD R2, R2, 0x0
        JZ   ip_np
        INT  0
        INC  R1
        INT  1
        JMP  ip_l
ip_p:   LDM  R3, 0x1
        INT  1
        OUT  R3
        JMP  ip_e
ip_np:  LDM  R3, 0x0
        OUT  R3
ip_e:
        HLT

mul:    LDM  R7, 0x0
mul_l:  LDM  R2, 0x1
        AND  R2, R6, R2
        JZ   mul_s
        ADD  R7, R7, R3
mul_s:  SHL  R3, 0x1
        SHR  R6, 0x1
        JZ   mul_d
        JMP  mul_l
mul_d:  RET

div:    PUSH R4
        LDM  R7, 0x0
        LDM  R2, 0x0
        LDM  R4, 0x20
div_l:  SHL  R2, 0x1
        SHL  R3, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R2
div_c:  SHL  R7, 0x1
        CMP  R2, R6
        JC   div_n
        SUB  R2, R2, R6
        INC  R7
div_n:  IADD R4, R4, -0x1
        JZ   div_e
        JMP  div_l
div_e:  POP  R4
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

