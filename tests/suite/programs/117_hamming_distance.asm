; ==========================================================================
; Program 117: Hamming Distance
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=E6283D0E  R3=E  R4=7B09E35C  R5=0  R6=808  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(4): 10 C F E
;   instructions executed: 792
; ==========================================================================
; Hamming Distance
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        NOP
        LDM  R7, 0x4
hd_p:   LDD  R1, 0x0(R6)
        LDD  R2, 0x1(R6)
        AND  R3, R1, R2
        SHL  R3, 0x1
        ADD  R4, R1, R2
        SUB  R1, R4, R3
        NOP
        LDM  R3, 0x0
hd_l:   IADD R1, R1, 0x0
        JZ   hd_o
        SHR  R1, 0x1
        JC   hd_1
        JMP  hd_l
hd_1:   INC  R3
        NOP
        JMP  hd_l
hd_o:   OUT  R3
        IADD R6, R6, 0x2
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
0x890630C1
0x5445A94D
0x8A811982
0xABB84B43
0xDEBA85F2
0xEB08A7CC
0x94E1A64E
0xE6283D0E
