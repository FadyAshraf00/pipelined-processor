; ==========================================================================
; Program 324: Hamming Distance
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=538AB1C8  R3=0  R4=80E  R5=12  R6=56EE183A  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(7): 14 10 10 13 10 13 12
;   instructions executed: 1490
; ==========================================================================
; Hamming Distance
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        LDM  R1, 0x7
hd_p:   LDD  R7, 0x0(R4)
        LDD  R2, 0x1(R4)
        AND  R5, R7, R2
        INT  1
        SHL  R5, 0x1
        ADD  R6, R7, R2
        SUB  R7, R6, R5
        INT  1
        LDM  R5, 0x0
hd_l:   IADD R7, R7, 0x0
        JZ   hd_o
        SHR  R7, 0x1
        JC   hd_1
        JMP  hd_l
hd_1:   INC  R5
        JMP  hd_l
hd_o:   OUT  R5
        IADD R4, R4, 0x2
        IADD R1, R1, -0x1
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
0x0F872031
0xF2BC8545
0x84C828FE
0x8D1DC5DD
0x2C0D3D92
0x67D1A7A0
0x4DC0FD7D
0x8277D83A
0x9E68F902
0xA8FCDFDF
0x9C269682
0xAA1E73FD
0x03636672
0x538AB1C8
