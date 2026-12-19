; ==========================================================================
; Program 228: Prime Check
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=11  R2=10D  R3=1  R4=0  R5=0  R6=121  R7=1
;   SP=FFF  Flags(C N Z)=010  OUT(1): 1
;   instructions executed: 10377
; ==========================================================================
; Prime Check
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x10D
        LDM  R1, 0x2
        LDM  R7, 0x2
        NOP
        NOP
        NOP
        CMP  R2, R7
        NOP
        JC   ip_np
        NOP
ip_l:   MOV  R7, R1
        NOP
        NOP
        MOV  R4, R1
        CALL mul
        CMP  R2, R6
        NOP
        JC   ip_p
        MOV  R7, R2
        NOP
        NOP
        MOV  R4, R1
        NOP
        NOP
        CALL div
        IADD R3, R3, 0x0
        JZ   ip_np
        NOP
        NOP
        NOP
        INC  R1
        JMP  ip_l
        NOP
        NOP
ip_p:   LDM  R7, 0x1
        NOP
        NOP
        OUT  R7
        JMP  ip_e
ip_np:  LDM  R7, 0x0
        OUT  R7
        NOP
ip_e:
        HLT

mul:    LDM  R6, 0x0
mul_l:  LDM  R3, 0x1
        NOP
        AND  R3, R4, R3
        JZ   mul_s
        NOP
        ADD  R6, R6, R7
        NOP
        NOP
        NOP
mul_s:  SHL  R7, 0x1
        NOP
        SHR  R4, 0x1
        JZ   mul_d
        JMP  mul_l
        NOP
        NOP
        NOP
mul_d:  RET

div:    PUSH R5
        LDM  R6, 0x0
        LDM  R3, 0x0
        NOP
        NOP
        LDM  R5, 0x20
        NOP
        NOP
        NOP
div_l:  SHL  R3, 0x1
        SHL  R7, 0x1
        NOP
        NOP
        NOP
        JC   div_1
        NOP
        NOP
        NOP
        JMP  div_c
        NOP
        NOP
div_1:  INC  R3
        NOP
div_c:  SHL  R6, 0x1
        CMP  R3, R4
        JC   div_n
        SUB  R3, R3, R4
        INC  R6
        NOP
        NOP
        NOP
div_n:  IADD R5, R5, -0x1
        JZ   div_e
        NOP
        NOP
        NOP
        JMP  div_l
div_e:  POP  R5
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

