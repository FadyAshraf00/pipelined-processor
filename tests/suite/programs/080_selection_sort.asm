; ==========================================================================
; Program 080: Selection Sort
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80D  R2=80C  R3=80D  R4=1B5  R5=1B5  R6=24  R7=80D
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 1066
; ==========================================================================
; Selection Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R7, 0x80D
ss_o:   CMP  R1, R7
        JZ   ss_d
        MOV  R2, R1
        MOV  R3, R1
        NOP
ss_i:   INC  R3
        LDD  R4, 0x0(R3)
        LDD  R5, 0x0(R2)
        SUB  R6, R4, R5
        JN   ss_nm
        NOP
        JMP  ss_ck
ss_nm:  MOV  R2, R3
ss_ck:  CMP  R3, R7
        JZ   ss_sw
        JMP  ss_i
ss_sw:  LDD  R4, 0x0(R1)
        NOP
        LDD  R5, 0x0(R2)
        STD  R5, 0x0(R1)
        NOP
        STD  R4, 0x0(R2)
        NOP
        INC  R1
        JMP  ss_o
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
0xFFFFFF09
0xFFFFFEFE
0xFFFFFF10
0x00000088
0xFFFFFE18
0xFFFFFF4B
0xFFFFFF91
0xFFFFFE2A
0xFFFFFF5A
0x000001D9
0xFFFFFF54
0xFFFFFEF4
0x000001B5
0x00000136
