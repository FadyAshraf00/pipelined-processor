; ==========================================================================
; Program 304: Reverse Integer / Palindrome Number
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3021  R2=1  R3=0  R4=3021  R5=1  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(2): 3021 1
;   instructions executed: 1808
; ==========================================================================
; Reverse Integer / Palindrome Number
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R7, 0x800(R0)
        LDM  R4, 0x0
rn_l:   IADD R7, R7, 0x0
        JZ   rn_d
        MOV  R1, R7
        LDM  R5, 0xA
        CALL div
        MOV  R1, R4
        SHL  R1, 0x3
        MOV  R5, R4
        INT  1
        SHL  R5, 0x1
        ADD  R4, R1, R5
        ADD  R4, R4, R2
        MOV  R7, R3
        JMP  rn_l
rn_d:   OUT  R4
        INT  0
        LDD  R1, 0x800(R0)
        CMP  R1, R4
        JZ   rn_p
        LDM  R5, 0x0
        JMP  rn_o
rn_p:   LDM  R5, 0x1
rn_o:   OUT  R5
        HLT

div:    PUSH R6
        LDM  R3, 0x0
        LDM  R2, 0x0
        LDM  R6, 0x20
div_l:  SHL  R2, 0x1
        SHL  R1, 0x1
        JC   div_1
        JMP  div_c
div_1:  INC  R2
div_c:  SHL  R3, 0x1
        CMP  R2, R5
        JC   div_n
        SUB  R2, R2, R5
        INC  R3
div_n:  IADD R6, R6, -0x1
        JZ   div_e
        JMP  div_l
div_e:  POP  R6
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
0x00003021
