; ==========================================================================
; Program 351: Linear Search
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFFF  R2=0  R3=812  R4=0  R5=63  R6=1E  R7=12
;   SP=FFF  Flags(C N Z)=000  OUT(1): FFFFFFFF
;   instructions executed: 329
; ==========================================================================
; Linear Search
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x800
        LDM  R1, 0x0
        NOP
        NOP
        NOP
        LDM  R7, 0x12
        NOP
        NOP
        NOP
        INT  0
        LDM  R5, 0x63
        NOP
ls_l:   LDD  R6, 0x0(R3)
        CMP  R6, R5
        NOP
        NOP
        JZ   ls_f
        NOP
        INC  R3
        INC  R1
        NOP
        NOP
        NOP
        CMP  R1, R7
        JZ   ls_nf
        NOP
        NOP
        NOP
        JMP  ls_l
ls_nf:  LDM  R1, 0xFFFF
        NOP
ls_f:   OUT  R1
        STD  R1, 0xC00(R0)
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
0x0000001B
0x00000005
0x00000014
0x00000009
0x00000006
0x0000001A
0x0000000E
0x0000001D
0x00000000
0x00000022
0x0000000E
0x00000007
0x00000004
0x00000017
0x0000001C
0x00000008
0x00000004
0x0000001E
