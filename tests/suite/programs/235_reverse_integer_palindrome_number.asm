; ==========================================================================
; Program 235: Reverse Integer / Palindrome Number
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=1  R3=7  R4=7  R5=0  R6=7  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(2): 7 1
;   instructions executed: 506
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
        LDM  R6, 0x0
        NOP
        NOP
rn_l:   IADD R7, R7, 0x0
        JZ   rn_d
        MOV  R3, R7
        LDM  R2, 0xA
        NOP
        NOP
        NOP
        CALL div
        NOP
        NOP
        MOV  R3, R6
        SHL  R3, 0x3
        NOP
        NOP
        MOV  R2, R6
        NOP
        NOP
        SHL  R2, 0x1
        ADD  R6, R3, R2
        NOP
        ADD  R6, R6, R4
        NOP
        MOV  R7, R5
        NOP
        NOP
        NOP
        JMP  rn_l
rn_d:   OUT  R6
        NOP
        LDD  R3, 0x800(R0)
        NOP
        NOP
        CMP  R3, R6
        JZ   rn_p
        NOP
        NOP
        NOP
        LDM  R2, 0x0
        NOP
        JMP  rn_o
        NOP
rn_p:   LDM  R2, 0x1
rn_o:   OUT  R2
        HLT

div:    PUSH R1
        LDM  R5, 0x0
        NOP
        NOP
        NOP
        LDM  R4, 0x0
        LDM  R1, 0x20
div_l:  SHL  R4, 0x1
        SHL  R3, 0x1
        JC   div_1
        JMP  div_c
        NOP
        NOP
div_1:  INC  R4
        NOP
        NOP
        NOP
div_c:  SHL  R5, 0x1
        NOP
        CMP  R4, R2
        JC   div_n
        NOP
        SUB  R4, R4, R2
        INC  R5
div_n:  IADD R1, R1, -0x1
        NOP
        JZ   div_e
        NOP
        NOP
        JMP  div_l
div_e:  POP  R1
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
