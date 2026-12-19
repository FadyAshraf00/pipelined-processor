; ==========================================================================
; Program 242: Move Zeroes
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=814  R2=814  R3=0  R4=814  R5=0  R6=FFFFFFF0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 465
; ==========================================================================
; Move Zeroes
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x800
        LDM  R5, 0x14
mz_l:   LDD  R6, 0x0(R1)
        NOP
        NOP
        NOP
        IADD R6, R6, 0x0
        NOP
        JZ   mz_z
        NOP
        NOP
        NOP
        STD  R6, 0x0(R2)
        NOP
        NOP
        NOP
        INC  R2
mz_z:   INC  R1
        IADD R5, R5, -0x1
        NOP
        NOP
        JZ   mz_f
        NOP
        JMP  mz_l
mz_f:   LDM  R4, 0x814
mz_fl:  CMP  R2, R4
        NOP
        NOP
        JZ   mz_d
        STD  R0, 0x0(R2)
        NOP
        NOP
        NOP
        INC  R2
        JMP  mz_fl
        NOP
        NOP
        NOP
mz_d:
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
0x00000000
0x00000000
0x00000000
0xFFFFFFEC
0xFFFFFFB5
0x00000000
0x0000003F
0x00000000
0x00000000
0x00000000
0x00000000
0xFFFFFFC0
0xFFFFFFEC
0x00000010
0xFFFFFFE7
0x00000000
0xFFFFFFC2
0xFFFFFFF4
0x00000049
0xFFFFFFF0
