; ==========================================================================
; Program 282: Linear Search
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=26  R3=63  R4=814  R5=0  R6=14  R7=FFFFFFFF
;   SP=FFF  Flags(C N Z)=000  OUT(1): FFFFFFFF
;   instructions executed: 458
; ==========================================================================
; Linear Search
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        LDM  R7, 0x0
        LDM  R6, 0x14
        LDM  R3, 0x63
ls_l:   LDD  R2, 0x0(R4)
        INT  1
        CMP  R2, R3
        JZ   ls_f
        INC  R4
        INC  R7
        CMP  R7, R6
        JZ   ls_nf
        JMP  ls_l
ls_nf:  LDM  R7, 0xFFFF
        INT  0
ls_f:   OUT  R7
        STD  R7, 0xC00(R0)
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
0x0000000C
0x00000026
0x00000006
0x00000011
0x0000000D
0x00000008
0x0000000C
0x00000021
0x00000004
0x00000021
0x00000009
0x00000020
0x00000004
0x00000005
0x00000013
0x00000010
0x00000012
0x0000001F
0x00000028
0x00000026
