; ==========================================================================
; Program 254: Single Number (XOR)
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=805C8006  R4=C02ED543  R5=3011BFEC  R6=811  R7=B06E3FF2
;   SP=FFF  Flags(C N Z)=100  OUT(1): 3011BFEC
;   instructions executed: 294
; ==========================================================================
; Single Number (XOR)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        NOP
        NOP
        LDM  R1, 0x11
        LDM  R5, 0x0
        NOP
        NOP
sn_l:   LDD  R4, 0x0(R6)
        AND  R3, R5, R4
        SHL  R3, 0x1
        ADD  R7, R5, R4
        SUB  R5, R7, R3
        INC  R6
        NOP
        NOP
        NOP
        IADD R1, R1, -0x1
        NOP
        NOP
        JZ   sn_d
        NOP
        NOP
        NOP
        JMP  sn_l
        NOP
        NOP
        NOP
sn_d:   OUT  R5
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
0xEE4375E8
0x1DBBE215
0x5E41D796
0xEEC1E8DD
0xEEC1E8DD
0xAAC49469
0xEE4375E8
0x1DBBE215
0x3011BFEC
0xAAC49469
0xC02ED543
0x0198B658
0x0198B658
0x3B1384BB
0x3B1384BB
0x5E41D796
0xC02ED543
