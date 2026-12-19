; ==========================================================================
; Program 463: Random stress 33
; Family: random   variant: -
; IN.PORT = 13AF90B6
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=D9B6B2F2  R2=0  R3=13AF90B6  R4=0  R5=FFFFF6DD  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(10): 0 0 900 0 0 D9B6B2F2 0 13AF90B6 0 FFFFF6DD
;   instructions executed: 151
; ==========================================================================
; Random stress 33
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xBC97
        LDM  R2, 0x301F
        LDM  R3, 0x2BCB
        LDM  R4, 0x2E86
        LDM  R5, 0xED6F
        IADD R5, R6, 0x1D
        LDM  R3, 0xFFC2
        LDD  R4, 0xA(R5)
        SWAP R5, R2
        SETC
        IADD R1, R6, 0xA
        STD  R1, 0xC(R1)
        PUSH R0
        SUB  R2, R4, R2
        POP  R2
        PUSH R2
        OUT  R2
        POP  R4
        ADD  R5, R5, R0
        STD  R0, 0x14(R6)
        STD  R1, 0x3B(R6)
        INC  R4
        CALL rs1
        STD  R3, 0x32(R6)
        JZ   rn1
        CMP  R5, R3
        SHR  R2, 0x1D
        SUB  R3, R6, R3
        NOT  R1
rn1:
        JZ   rn2
        STD  R1, 0xF(R6)
        OUT  R6
        OUT  R2
rn2:
        INT  0
        JMP  rn3
        LDD  R5, 0x14(R6)
        SHL  R5, 0x1E
        SHL  R1, 0x2
        CMP  R1, R6
rn3:
        ADD  R3, R7, R2
        STD  R6, 0x2D(R6)
        CALL rs2
        LDM  R3, 0x6C6D
        IADD R2, R6, 0x2D
        LDM  R4, 0x1E
        LDM  R1, 0xFFCC
        STD  R6, 0xF(R2)
        NOP
        AND  R5, R2, R3
        IADD R2, R6, 0x23
        LDM  R4, 0x12
        LDD  R5, 0xB(R2)
        PUSH R4
        POP  R4
        CMP  R0, R0
        JMP  rn4
        STD  R2, 0x1C(R6)
        CMP  R3, R7
        AND  R4, R4, R2
        NOP
rn4:
        JN   rn5
        OUT  R7
rn5:
        MOV  R1, R7
        SHL  R5, 0x2
        SHL  R4, 0x15
        IADD R5, R1, 0xD027
        SHR  R3, 0x14
        JN   rn6
        NOP
        IADD R4, R6, 0xF2ED
rn6:
        IADD R2, R3, 0xA5C7
        IADD R3, R6, 0x3
        LDM  R2, 0x52
        LDM  R1, 0x1F
        LDD  R3, 0x8(R3)
        IADD R3, R6, 0x2B
        LDD  R2, 0xB(R3)
        PUSH R3
        POP  R3
        IADD R4, R6, 0x22
        LDM  R3, 0x4A
        LDD  R2, 0xB(R4)
        LDD  R1, 0x21(R6)
        INT  0
        LDD  R5, 0x28(R6)
        JMP  rn7
        SHL  R3, 0x9
        MOV  R1, R2
        INC  R1
        ADD  R3, R3, R3
rn7:
        MOV  R2, R0
        JN   rn8
        SWAP R5, R4
rn8:
        PUSH R3
        SUB  R3, R0, R3
        NOT  R4
        POP  R3
        SUB  R4, R4, R3
        MOV  R4, R3
        INT  0
        IN   R3
        NOT  R5
        PUSH R0
        POP  R4
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        OUT  R7
        STD  R5, 0xC(R6)
        IADD R1, R6, 0x11
        LDM  R4, 0x3A
        LDD  R4, 0x1(R1)
        STD  R0, 0x2C(R6)
        ADD  R3, R3, R2
        RET
rs2:
        JN   rn9
        STD  R6, 0x1A(R6)
        STD  R1, 0x3D(R6)
rn9:
        SHL  R3, 0xE
        LDD  R1, 0x25(R6)
        AND  R5, R7, R4
        SHL  R5, 0x7
        NOP
        PUSH R7
        MOV  R2, R2
        STD  R2, 0x2B(R6)
        SETC
        POP  R5
        RET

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
.ORG 900
0xB739A535
0x9B605B3A
0xB8710D33
0x88FF88A6
0x5409EBF1
0xE4133581
0xD38ECF67
0xD40F90C6
0xC6053DE1
0xF6AC818E
0x0C11708A
0x41C5A32E
0x899B1301
0xA99214A5
0xF9982B59
0xD17F4360
0x9ABB15CD
0x7A63C2BE
0x952239F3
0x5AA4A315
0x3DDAE752
0xFA72B05C
0x113A56C1
0x4392E72D
0xECAF0BB7
0xCAC6378C
0x6670F9B2
0x681D0E2E
0x1382509A
0x1B1A846A
0x4664F572
0xEAD78CFF
0xFCCB3243
0xD9B6B2F2
0x0903384C
0x92A42844
0x325D39C1
0xADE2BA68
0x1BCEB607
0x05EA2BC3
0x1EE767D5
0xEFB67EC1
0xCBB93F25
0xCD3B42A9
0x0BBFA446
0x9A0AABBF
0xC7ADE72D
0xF75F45BA
0x632704D5
0xAE7DD0C3
0x7DE9E209
0x6E17F27E
0x36FE0109
0x04C1FF30
0x5650B7D4
0x43B34A5E
0xD68C4770
0x85FE8530
0x7E2E13EF
0xCC7ADB44
0x7D51F4C3
0x26253462
0x986E1644
0xF1C895A1
