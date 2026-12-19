; ==========================================================================
; Program 484: Random stress 54
; Family: random   variant: -
; IN.PORT = 5A63E082
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=61  R2=90D  R3=FFFFF6FF  R4=2E926DC9  R5=4938D700  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(5): 61 90D FFFFF6FF 2E926DC9 4938D700
;   instructions executed: 506
; ==========================================================================
; Random stress 54
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x20C7
        LDM  R2, 0xDB12
        LDM  R3, 0x470C
        LDM  R4, 0x2554
        LDM  R5, 0xCB9D
        JN   rn1
        SHR  R5, 0x18
        MOV  R2, R5
rn1:
        CMP  R4, R4
        INT  1
        STD  R4, 0x3E(R6)
        PUSH R1
        POP  R3
        SUB  R4, R5, R4
        STD  R2, 0x1C(R6)
        CMP  R1, R4
        CMP  R0, R1
        PUSH R6
        LDM  R2, 0xFE7A
        POP  R1
        INT  0
        SHL  R3, 0xE
        SWAP R5, R4
        SHL  R1, 0x16
        JC   rn2
        STD  R2, 0x2C(R6)
rn2:
        NOT  R4
        JN   rn3
        OUT  R4
        INC  R4
        SETC
        STD  R2, 0x1C(R6)
rn3:
        NOP
        SUB  R4, R5, R4
        AND  R2, R5, R0
        SWAP R4, R3
        SUB  R1, R0, R7
        NOT  R2
        IADD R1, R6, 0x2A
        LDM  R2, 0xFFBA
        LDM  R4, 0xFFFC
        STD  R6, 0x0(R1)
        NOT  R1
        SUB  R4, R1, R3
        LDD  R2, 0x36(R6)
        IADD R1, R4, 0x638F
        PUSH R1
        IN   R3
        NOT  R2
        SUB  R3, R6, R3
        POP  R2
        AND  R1, R0, R5
        CMP  R0, R7
        IADD R1, R4, 0x25B3
        LDM  R7, 0x3
rn4:
        STD  R5, 0x28(R6)
        ADD  R4, R2, R4
        JZ   rn6
        MOV  R3, R0
        IN   R3
        ADD  R1, R1, R4
        AND  R4, R6, R2
rn6:
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        INC  R2
        LDM  R7, 0x2
rn7:
        JZ   rn9
        LDD  R1, 0x34(R6)
        AND  R2, R3, R0
        LDD  R5, 0x1E(R6)
        SHL  R1, 0x1
rn9:
        CALL rs1
        SETC
        IADD R3, R6, 0x2E
        LDM  R4, 0xFFD1
        LDD  R4, 0x7(R3)
        MOV  R5, R1
        JN   rn10
        LDD  R1, 0x30(R6)
rn10:
        PUSH R3
        POP  R4
        IADD R7, R7, -0x1
        JZ   rn8
        JMP  rn7
rn8:
        LDM  R7, 0x6
rn11:
        LDD  R3, 0x13(R6)
        SUB  R1, R5, R1
        JN   rn13
        SETC
rn13:
        JC   rn14
        INC  R5
        SETC
        INC  R5
rn14:
        SWAP R1, R4
        ADD  R1, R5, R3
        CMP  R6, R7
        IADD R3, R6, 0x26
        LDM  R5, 0xFFFD
        LDD  R2, 0xC(R3)
        IADD R7, R7, -0x1
        JZ   rn12
        JMP  rn11
rn12:
        PUSH R0
        STD  R5, 0x32(R6)
        SETC
        POP  R3
        NOP
        IADD R3, R6, 0x0
        LDM  R2, 0x36
        LDM  R1, 0x36
        STD  R0, 0x5(R3)
        STD  R5, 0x1B(R6)
        PUSH R2
        ADD  R1, R6, R3
        SUB  R1, R1, R1
        STD  R0, 0x16(R6)
        POP  R5
        CALL rs2
        STD  R4, 0x1B(R6)
        CMP  R6, R7
        CALL rs1
        CMP  R5, R2
        ADD  R2, R2, R1
        JN   rn15
        CMP  R4, R4
        STD  R1, 0x3C(R6)
        IN   R5
rn15:
        JZ   rn16
        SWAP R3, R3
        LDD  R1, 0x11(R6)
        ADD  R2, R3, R3
        STD  R2, 0x17(R6)
rn16:
        PUSH R1
        NOT  R5
        NOT  R1
        POP  R2
        IADD R4, R3, 0xF2F8
        STD  R2, 0x32(R6)
        IADD R2, R6, 0x1E
        STD  R5, 0x4(R2)
        NOT  R2
        SUB  R1, R2, R5
        PUSH R7
        SHR  R4, 0x7
        LDD  R3, 0xD(R6)
        POP  R5
        IADD R5, R6, 0x8
        LDD  R2, 0x5(R5)
        SETC
        SETC
        JMP  rn17
        IADD R4, R1, 0xE629
        LDM  R4, 0xAE88
rn17:
        AND  R4, R2, R1
        INT  0
        PUSH R5
        SUB  R2, R5, R6
        LDD  R1, 0x1A(R6)
        POP  R2
        ADD  R1, R1, R7
        IADD R2, R6, 0xB
        LDD  R2, 0x2(R2)
        INT  1
        LDD  R5, 0x39(R6)
        INT  1
        JC   rn18
        IADD R5, R3, 0x82C3
rn18:
        CMP  R2, R0
        PUSH R5
        POP  R1
        ADD  R2, R2, R3
        INC  R5
        AND  R1, R2, R6
        LDD  R3, 0x2A(R6)
        NOT  R5
        LDD  R1, 0x29(R6)
        JMP  rn19
        ADD  R5, R4, R6
        NOT  R4
        LDM  R4, 0x2FCE
rn19:
        PUSH R3
        POP  R1
        STD  R2, 0x10(R6)
        NOT  R1
        PUSH R0
        INC  R5
        POP  R1
        CALL rs2
        IADD R5, R6, 0x12
        LDM  R4, 0x22
        STD  R4, 0x0(R5)
        STD  R3, 0x19(R6)
        MOV  R1, R0
        JN   rn20
        IADD R5, R2, 0xFC1B
        SWAP R5, R2
        SWAP R2, R2
        SWAP R4, R2
rn20:
        NOT  R3
        JN   rn21
        LDM  R4, 0xF47C
        SHL  R4, 0x1F
        OUT  R3
        NOP
rn21:
        SHL  R5, 0x7
        SETC
        MOV  R1, R6
        STD  R1, 0x1E(R6)
        IADD R2, R6, 0xD
        LDM  R1, 0x61
        STD  R5, 0x8(R2)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        PUSH R5
        LDD  R2, 0x30(R6)
        POP  R1
        MOV  R3, R6
        JN   rn22
        NOT  R1
rn22:
        INT  0
        IADD R5, R6, 0xA
        LDM  R3, 0xFFBF
        LDM  R4, 0xFFF5
        STD  R2, 0x2(R5)
        INT  0
        ADD  R1, R2, R6
        JC   rn23
        AND  R3, R6, R6
        SHR  R5, 0x1A
rn23:
        RET
rs2:
        ADD  R1, R1, R4
        INT  0
        RET
rs3:
        PUSH R5
        SHL  R4, 0x17
        LDD  R4, 0x31(R6)
        LDD  R1, 0x22(R6)
        POP  R4
        ADD  R1, R1, R3
        PUSH R2
        IN   R4
        POP  R2
        PUSH R2
        OUT  R3
        POP  R1
        SHL  R2, 0x1B
        SWAP R3, R2
        SETC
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
0x0DD57ED4
0x0073C8F1
0xE0DAEA7C
0x1E20C546
0x949B139F
0x494A1C14
0x91BA9086
0x38BC9519
0x4641929D
0xC71DD052
0x0A3755A5
0x0248196D
0x732A18A3
0x974938D7
0x67CE84FA
0x8D0A6E93
0xA7EDD77E
0xD6615374
0x1068D611
0x2FBB938F
0x0FF03DC1
0x95B1E216
0x9DCB3200
0xA094498B
0x733747A5
0x8D602B40
0x3870AEA2
0x89DF758B
0xDE713E36
0x8EF56DB6
0xFBC69996
0x02E9756A
0xB9590EE4
0x8960F5F3
0x09C43041
0xC062840E
0x46FF9DDF
0x558E250A
0xFD226045
0xE5901542
0xAB3BCAF0
0x6923FA26
0xFC48C73A
0x2F6992E0
0x2D96D442
0x3CB0C7EA
0x0639CC50
0x61765471
0xAFFC0722
0xBCADF8CF
0x2689DB0E
0x40B7CC85
0x4A9057D9
0x2FDEB6D6
0x3447D238
0xA904305D
0xB8FA0F61
0xFA4039BE
0xBA11A47C
0x9C53667A
0x28CFA462
0x3ED24308
0xFDD007EE
0x6993A175
