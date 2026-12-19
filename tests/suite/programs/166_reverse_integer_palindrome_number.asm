; ==========================================================================
; Program 166: Reverse Integer / Palindrome Number
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=7  R2=0  R3=0  R4=7  R5=7  R6=1  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(2): 7 1
;   instructions executed: 349
; ==========================================================================
; Reverse Integer / Palindrome Number
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R3, 0x800(R0)
        LDM  R1, 0x0
rn_l:   IADD R3, R3, 0x0
        JZ   rn_d
        MOV  R5, R3
        LDM  R6, 0xA
        CALL div
        MOV  R5, R1
        SHL  R5, 0x3
        MOV  R6, R1
        SHL  R6, 0x1
        ADD  R1, R5, R6
        ADD  R1, R1, R4
        MOV  R3, R2
        JMP  rn_l
rn_d:   OUT  R1
        LDD  R5, 0x800(R0)
        CMP  R5, R1
        JZ   rn_p
        LDM  R6, 0x0
        JMP  rn_o
rn_p:   LDM  R6, 0x1
rn_o:   OUT  R6
        HLT

div:    PUSH R7
        LDM  R2, 0x0
        LDM  R4, 0x0
        LDM  R7, 0x20
div_l:  SHL  R4, 0x1
        SHL  R5, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R4
div_c:  SHL  R2, 0x1
        CMP  R4, R6
        JC   div_n
        SUB  R4, R4, R6
        INC  R2
div_n:  IADD R7, R7, -0x1
        JZ   div_e
        JMP  div_l
div_e:  POP  R7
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
0x00000007
