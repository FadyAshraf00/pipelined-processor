; ==========================================================================
; Program 255: Hamming Distance
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=802  R2=D  R3=0  R4=0  R5=4994CEFE  R6=0  R7=55CC65A1
;   SP=FFF  Flags(C N Z)=100  OUT(1): D
;   instructions executed: 324
; ==========================================================================
; Hamming Distance
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R3, 0x1
        NOP
        NOP
hd_p:   LDD  R4, 0x0(R1)
        LDD  R7, 0x1(R1)
        AND  R2, R4, R7
        SHL  R2, 0x1
        NOP
        NOP
        ADD  R5, R4, R7
        NOP
        SUB  R4, R5, R2
        LDM  R2, 0x0
hd_l:   IADD R4, R4, 0x0
        NOP
        JZ   hd_o
        NOP
        NOP
        NOP
        SHR  R4, 0x1
        JC   hd_1
        JMP  hd_l
hd_1:   INC  R2
        JMP  hd_l
hd_o:   OUT  R2
        IADD R1, R1, 0x2
        IADD R3, R3, -0x1
        NOP
        JZ   hd_d
        JMP  hd_p
        NOP
        NOP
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
0xF3C8695D
0x55CC65A1
