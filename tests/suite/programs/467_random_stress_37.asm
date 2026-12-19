; ==========================================================================
; Program 467: Random stress 37
; Family: random   variant: -
; IN.PORT = ECD0F704
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=90C  R2=FAB50FED  R3=55464D22  R4=3A07  R5=FCE02D97  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(11): 82F28323 24 900 0 0 EF269344 90C FAB50FED 55464D22 3A07 FCE02D97
;   instructions executed: 419
; ==========================================================================
; Random stress 37
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x76CA
        LDM  R2, 0xF02E
        LDM  R3, 0x4CA8
        LDM  R4, 0x65B
        LDM  R5, 0x2EC2
        JN   rn1
        IN   R5
        SHL  R4, 0x5
        IN   R3
rn1:
        MOV  R5, R0
        PUSH R3
        POP  R3
        INC  R2
        INT  1
        JZ   rn2
        INC  R1
        IN   R3
        IADD R3, R5, 0xF295
        NOP
rn2:
        INT  0
        IADD R4, R6, 0x29
        LDD  R3, 0x0(R4)
        SUB  R2, R0, R2
        CALL rs1
        AND  R3, R7, R6
        SUB  R2, R2, R0
        SETC
        JN   rn3
        ADD  R2, R1, R5
        LDD  R1, 0x0(R6)
        NOT  R1
        SUB  R2, R0, R1
rn3:
        SUB  R3, R4, R0
        JMP  rn4
        SHR  R5, 0x5
        MOV  R1, R1
        OUT  R1
rn4:
        LDM  R1, 0xD7A8
        PUSH R0
        POP  R5
        JN   rn5
        IN   R4
        LDD  R4, 0x2B(R6)
        CMP  R6, R4
        NOT  R4
rn5:
        CALL rs1
        LDM  R5, 0x18B
        NOP
        JN   rn6
        LDD  R1, 0x38(R6)
        SUB  R1, R2, R5
rn6:
        PUSH R2
        AND  R3, R1, R5
        STD  R5, 0x28(R6)
        ADD  R2, R1, R1
        POP  R2
        CALL rs1
        LDD  R1, 0xF(R6)
        CMP  R1, R0
        JN   rn7
        SETC
        NOT  R1
        SUB  R2, R6, R2
rn7:
        IN   R5
        IADD R5, R6, 0x11
        STD  R5, 0x6(R5)
        CALL rs1
        PUSH R1
        SHL  R3, 0x13
        LDD  R1, 0x31(R6)
        SUB  R3, R7, R0
        POP  R1
        CMP  R2, R1
        LDD  R3, 0x3D(R6)
        IADD R4, R6, 0x1E
        STD  R0, 0xF(R4)
        IN   R4
        SWAP R3, R3
        PUSH R2
        NOT  R3
        IN   R2
        NOP
        POP  R2
        LDD  R3, 0x30(R6)
        JZ   rn8
        ADD  R4, R6, R2
rn8:
        NOT  R4
        STD  R5, 0x2E(R6)
        NOP
        NOT  R5
        SETC
        JC   rn9
        LDD  R5, 0x3D(R6)
        STD  R4, 0x24(R6)
        SUB  R3, R2, R3
rn9:
        CALL rs1
        ADD  R1, R1, R2
        CALL rs1
        SETC
        PUSH R5
        STD  R2, 0x3B(R6)
        OUT  R3
        POP  R4
        IADD R3, R6, 0x0
        LDM  R4, 0x24
        LDM  R2, 0x14
        LDD  R5, 0x3(R3)
        JC   rn10
        OUT  R4
        SUB  R1, R4, R1
rn10:
        NOP
        CMP  R2, R4
        CALL rs1
        LDM  R7, 0x2
rn11:
        INC  R1
        IN   R1
        IADD R4, R6, 0x2
        LDM  R1, 0x44
        STD  R2, 0x1(R4)
        SHR  R5, 0x3
        SETC
        NOP
        IN   R4
        IADD R7, R7, -0x1
        JZ   rn12
        JMP  rn11
rn12:
        IADD R1, R6, 0xB
        LDM  R3, 0x3F
        STD  R1, 0xA(R1)
        JN   rn13
        STD  R4, 0x13(R6)
        LDM  R5, 0xEC8
        INC  R3
rn13:
        LDD  R4, 0x2D(R6)
        SHL  R4, 0x3
        IADD R5, R6, 0x2C
        LDD  R2, 0x3(R5)
        SHL  R2, 0x1A
        JC   rn14
        ADD  R5, R5, R5
rn14:
        LDM  R7, 0x4
rn15:
        IADD R2, R6, 0xE
        LDM  R1, 0x2E
        LDD  R4, 0x9(R2)
        CALL rs1
        LDD  R1, 0x34(R6)
        SETC
        IADD R1, R2, 0x2EE2
        AND  R1, R0, R0
        NOT  R1
        IADD R7, R7, -0x1
        JZ   rn16
        JMP  rn15
rn16:
        OUT  R6
        STD  R6, 0x1B(R6)
        LDM  R7, 0x1
rn17:
        MOV  R4, R3
        JZ   rn19
        LDD  R5, 0x8(R6)
        LDD  R4, 0x2A(R6)
        STD  R1, 0x1E(R6)
rn19:
        JN   rn20
        OUT  R0
        ADD  R2, R1, R4
        SHR  R2, 0x15
rn20:
        AND  R3, R5, R4
        PUSH R4
        SUB  R3, R2, R6
        NOP
        LDD  R2, 0x12(R6)
        POP  R5
        CMP  R5, R4
        IADD R7, R7, -0x1
        JZ   rn18
        JMP  rn17
rn18:
        OUT  R7
        IN   R5
        PUSH R4
        INC  R2
        POP  R5
        IADD R4, R6, 0x11
        LDD  R1, 0x8(R4)
        LDD  R1, 0x26(R6)
        SHR  R1, 0x1C
        LDD  R2, 0x21(R6)
        AND  R2, R4, R3
        SHR  R1, 0x16
        JC   rn21
        ADD  R5, R5, R0
        ADD  R2, R4, R2
        STD  R2, 0x6(R6)
rn21:
        IADD R1, R1, 0xBA3A
        SWAP R3, R4
        PUSH R7
        NOP
        SUB  R4, R7, R0
        POP  R2
        SHL  R2, 0x16
        MOV  R1, R3
        SUB  R2, R5, R2
        PUSH R0
        SETC
        NOP
        POP  R4
        LDM  R7, 0x2
rn22:
        PUSH R5
        POP  R4
        NOP
        AND  R2, R2, R2
        STD  R3, 0x34(R6)
        INC  R5
        AND  R4, R5, R4
        LDM  R1, 0x6B65
        IADD R7, R7, -0x1
        JZ   rn23
        JMP  rn22
rn23:
        PUSH R5
        IN   R5
        POP  R2
        LDM  R7, 0x6
rn24:
        LDM  R3, 0xC9D9
        CMP  R1, R6
        LDD  R5, 0x27(R6)
        LDD  R3, 0x8(R6)
        IADD R7, R7, -0x1
        JZ   rn25
        JMP  rn24
rn25:
        ADD  R5, R4, R4
        PUSH R1
        POP  R3
        OUT  R5
        CALL rs1
        CALL rs1
        IADD R1, R6, 0xC
        STD  R5, 0x6(R1)
        LDD  R5, 0x3C(R6)
        JMP  rn26
        NOP
rn26:
        SUB  R3, R0, R0
        LDD  R4, 0x3D(R6)
        SUB  R5, R1, R4
        IADD R3, R6, 0x3
        LDD  R1, 0xE(R3)
        JZ   rn27
        LDD  R3, 0x25(R6)
        CMP  R4, R7
        LDD  R2, 0xF(R6)
        IN   R4
rn27:
        SWAP R1, R1
        SWAP R3, R1
        JC   rn28
        LDM  R4, 0x3A07
        SETC
        NOP
        ADD  R5, R4, R5
rn28:
        LDM  R1, 0x8636
        NOP
        ADD  R1, R5, R0
        IADD R1, R6, 0xC
        LDD  R2, 0x0(R1)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        ADD  R4, R4, R4
        PUSH R6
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
0x9DD368BB
0x0C47900C
0x2FDA8668
0x2D41CF1D
0x7DA6497A
0x46BDBA48
0x30F63156
0x63B7ECD9
0x9D48337C
0x6C3B9E84
0x39CE9781
0x6DE504C8
0xFAB50FED
0x288E585A
0xC7AABF95
0x8B36B55A
0xF48A66AD
0x55464D22
0x2BBBD5ED
0xD5EFEA34
0x5B614B40
0x293F48B8
0x81209724
0x82B35F33
0x770D331D
0xCC95884E
0x2E595A24
0x8CB38D91
0xCA491B29
0x8EF1B8D7
0x99BFEA49
0x530BC8DB
0xED917F49
0x604BECC9
0x9D3CF217
0x4AA10680
0xE86C1261
0x492784D4
0x07D0D275
0x7EDCE16B
0xFC9AA253
0x916EE058
0xF79349A1
0xA5F99EF6
0x066345E6
0x0DDA942A
0x3DBC5406
0x4982A0AC
0x82F28323
0x9085CF0D
0x3D291328
0xB7B98C92
0xF6219B5D
0xF0392E0C
0xBC17ADA2
0x4FC327CD
0xCA90871F
0x40149365
0x1219C0AE
0xAE9A3F8E
0xE5858ACD
0x0320157C
0x25A470AA
0x7C2CC402
