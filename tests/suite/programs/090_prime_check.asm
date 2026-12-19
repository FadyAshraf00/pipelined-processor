; ==========================================================================
; Program 090: Prime Check
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=0  R3=4  R4=1  R5=0  R6=3  R7=2
;   SP=FFF  Flags(C N Z)=010  OUT(1): 1
;   instructions executed: 39
; ==========================================================================
; Prime Check
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x3
        NOP
        LDM  R7, 0x2
        LDM  R1, 0x2
        CMP  R6, R1
        NOP
        JC   ip_np
        NOP
ip_l:   MOV  R1, R7
        MOV  R2, R7
        CALL mul
        CMP  R6, R3
        JC   ip_p
        MOV  R1, R6
        MOV  R2, R7
        CALL div
        IADD R4, R4, 0x0
        JZ   ip_np
        INC  R7
        NOP
        JMP  ip_l
ip_p:   LDM  R1, 0x1
        OUT  R1
        NOP
        JMP  ip_e
ip_np:  LDM  R1, 0x0
        NOP
        OUT  R1
        NOP
ip_e:
        HLT

mul:    LDM  R3, 0x0
mul_l:  LDM  R4, 0x1
        AND  R4, R2, R4
        NOP
        JZ   mul_s
        ADD  R3, R3, R1
        NOP
mul_s:  SHL  R1, 0x1
        SHR  R2, 0x1
        NOP
        JZ   mul_d
        JMP  mul_l
        NOP
mul_d:  RET

div:    PUSH R5
        LDM  R3, 0x0
        LDM  R4, 0x0
        LDM  R5, 0x20
div_l:  SHL  R4, 0x1
        SHL  R1, 0x1
        NOP
        JC   div_1
        NOP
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

