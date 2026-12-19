; ==========================================================================
; Program 287: Selection Sort
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1CA  R2=1CA  R3=2  R4=80B  R5=80A  R6=80B  R7=80B
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 2623
; ==========================================================================
; Selection Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R4, 0x80B
ss_o:   CMP  R6, R4
        JZ   ss_d
        INT  0
        MOV  R5, R6
        MOV  R7, R6
        INT  1
ss_i:   INC  R7
        LDD  R1, 0x0(R7)
        INT  0
        LDD  R2, 0x0(R5)
        SUB  R3, R1, R2
        INT  1
        JN   ss_nm
        JMP  ss_ck
ss_nm:  MOV  R5, R7
ss_ck:  CMP  R7, R4
        JZ   ss_sw
        JMP  ss_i
ss_sw:  LDD  R1, 0x0(R6)
        LDD  R2, 0x0(R5)
        STD  R2, 0x0(R6)
        STD  R1, 0x0(R5)
        INC  R6
        JMP  ss_o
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
0xFFFFFE6B
0x00000144
0xFFFFFFDD
0xFFFFFE3E
0x000001CA
0xFFFFFED6
0xFFFFFEB8
0xFFFFFE66
0xFFFFFE8B
0xFFFFFE7F
0xFFFFFF96
0x000001CC
