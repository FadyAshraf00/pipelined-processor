; ==========================================================================
; Program 356: Selection Sort
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=91  R2=809  R3=91  R4=80A  R5=80A  R6=91  R7=80A
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 1823
; ==========================================================================
; Selection Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        INT  0
        NOP
        NOP
        LDM  R5, 0x80A
ss_o:   CMP  R4, R5
        JZ   ss_d
        NOP
        NOP
        NOP
        MOV  R2, R4
        NOP
        NOP
        MOV  R7, R4
ss_i:   INC  R7
        LDD  R1, 0x0(R7)
        NOP
        NOP
        NOP
        LDD  R3, 0x0(R2)
        NOP
        SUB  R6, R1, R3
        NOP
        NOP
        JN   ss_nm
        JMP  ss_ck
ss_nm:  MOV  R2, R7
        NOP
        NOP
        NOP
ss_ck:  CMP  R7, R5
        NOP
        NOP
        NOP
        JZ   ss_sw
        NOP
        INT  0
        NOP
        JMP  ss_i
        NOP
        NOP
ss_sw:  LDD  R1, 0x0(R4)
        LDD  R3, 0x0(R2)
        STD  R3, 0x0(R4)
        STD  R1, 0x0(R2)
        NOP
        NOP
        NOP
        INC  R4
        JMP  ss_o
        NOP
        NOP
ss_d:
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
0x00000122
0xFFFFFF0D
0x0000002E
0xFFFFFF5E
0xFFFFFEF2
0xFFFFFEAF
0xFFFFFE94
0xFFFFFEFD
0xFFFFFE1C
0x00000091
0xFFFFFEF5
