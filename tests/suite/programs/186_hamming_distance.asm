; ==========================================================================
; Program 186: Hamming Distance
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=BD1B122F  R2=80C  R3=8B2DDB8F  R4=0  R5=12  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(6): D E 11 10 10 12
;   instructions executed: 1125
; ==========================================================================
; Hamming Distance
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        LDM  R7, 0x6
hd_p:   LDD  R6, 0x0(R2)
        LDD  R1, 0x1(R2)
        AND  R5, R6, R1
        SHL  R5, 0x1
        ADD  R3, R6, R1
        SUB  R6, R3, R5
        LDM  R5, 0x0
hd_l:   IADD R6, R6, 0x0
        JZ   hd_o
        SHR  R6, 0x1
        JC   hd_1
        JMP  hd_l
hd_1:   INC  R5
        JMP  hd_l
hd_o:   OUT  R5
        IADD R2, R2, 0x2
        IADD R7, R7, -0x1
        JZ   hd_d
        JMP  hd_p
hd_d:
        HLT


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
0x5148FECF
0x85895FAD
0x66A3A7CA
0xED93A105
0xAF9AA727
0x3FE6905D
0x51EA9EF5
0x6A7D91B4
0xEAC828D9
0x0EFBE02B
0xCE12C960
0xBD1B122F
