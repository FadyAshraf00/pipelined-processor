; ==========================================================================
; Program 341: CF 266A Stones on the Table
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=0  R4=3  R5=806  R6=2  R7=2
;   SP=FFF  Flags(C N Z)=000  OUT(1): 3
;   instructions executed: 100
; ==========================================================================
; CF 266A Stones on the Table
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        LDM  R3, 0x6
        LDM  R4, 0x0
sto_l:  IADD R3, R3, 0x0
        JZ   sto_d
        LDD  R7, 0x0(R5)
        LDD  R6, 0x1(R5)
        CMP  R7, R6
        JZ   sto_c
        JMP  sto_n
sto_c:  INC  R4
        INT  0
sto_n:  INC  R5
        IADD R3, R3, -0x1
        JMP  sto_l
sto_d:  OUT  R4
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
0x00000003
0x00000002
0x00000002
0x00000001
0x00000002
0x00000002
0x00000002
