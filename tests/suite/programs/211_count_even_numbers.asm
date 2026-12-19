; ==========================================================================
; Program 211: Count Even Numbers
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=C2  R3=814  R4=0  R5=0  R6=7  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 7
;   instructions executed: 262
; ==========================================================================
; Count Even Numbers
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x800
        NOP
        NOP
        NOP
        LDM  R7, 0x14
        LDM  R6, 0x0
        NOP
        LDM  R1, 0x1
ce_l:   LDD  R2, 0x0(R3)
        AND  R5, R2, R1
        JZ   ce_e
        NOP
        NOP
        JMP  ce_n
        NOP
        NOP
        NOP
ce_e:   INC  R6
        NOP
ce_n:   INC  R3
        NOP
        NOP
        IADD R7, R7, -0x1
        NOP
        JZ   ce_d
        JMP  ce_l
        NOP
ce_d:   OUT  R6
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
0x000000A1
0xFFFFFF2F
0xFFFFFED7
0x00000053
0xFFFFFED7
0x000000A1
0x00000011
0x000000E8
0x00000001
0xFFFFFF97
0x000000D1
0x00000064
0xFFFFFFA7
0xFFFFFFDB
0xFFFFFFEE
0xFFFFFF85
0x00000016
0x00000062
0x000000D8
0x000000C2
