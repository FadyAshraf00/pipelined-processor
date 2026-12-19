; ==========================================================================
; Program 482: Random stress 52
; Family: random   variant: -
; IN.PORT = FA34B67A
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFB2  R2=FFFFA15D  R3=922  R4=5CB5FA8  R5=FFFFFFD8  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(23): 1F813733 1219 1F813733 1F813733 1F813733 1F813733 1F813733 1F813733 1F813733 0 0 23 FFFFA179 0 23 23 23 23 FFFFFFB2 FFFFA15D 922 5CB5FA8 FFFFFFD8
;   instructions executed: 1077
; ==========================================================================
; Random stress 52
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xBF55
        LDM  R2, 0xE235
        LDM  R3, 0xF57C
        LDM  R4, 0x9870
        LDM  R5, 0x85AB
        LDD  R5, 0x3B(R6)
        ADD  R1, R1, R6
        SHL  R5, 0x14
        AND  R4, R3, R5
        CALL rs1
        PUSH R6
        POP  R5
        ADD  R3, R3, R2
        LDM  R7, 0x6
rn1:
        JC   rn3
        LDD  R1, 0x24(R6)
        LDM  R1, 0xE360
        LDM  R2, 0x1ADF
        INC  R5
rn3:
        IADD R3, R6, 0x19
        LDM  R2, 0xFFD6
        LDD  R1, 0x9(R3)
        SWAP R2, R3
        STD  R3, 0x3D(R6)
        IADD R7, R7, -0x1
        JZ   rn2
        JMP  rn1
rn2:
        JZ   rn4
        LDD  R1, 0x3B(R6)
        LDD  R4, 0x2C(R6)
        SUB  R1, R1, R1
rn4:
        SETC
        AND  R4, R1, R6
        IADD R4, R5, 0xA6C2
        ADD  R2, R2, R6
        IADD R1, R6, 0xC
        LDM  R5, 0xFFA9
        STD  R6, 0xD(R1)
        PUSH R3
        OUT  R2
        POP  R4
        IADD R4, R1, 0xBF50
        JMP  rn5
        CMP  R4, R3
rn5:
        INC  R2
        AND  R2, R1, R2
        SWAP R5, R1
        ADD  R4, R4, R7
        PUSH R7
        MOV  R5, R4
        ADD  R1, R1, R4
        POP  R4
        INT  0
        IADD R5, R6, 0x27
        STD  R1, 0x5(R5)
        CALL rs2
        SETC
        NOT  R1
        PUSH R6
        STD  R7, 0x3C(R6)
        LDD  R3, 0x2A(R6)
        POP  R4
        SUB  R3, R4, R3
        SWAP R2, R1
        INT  0
        AND  R4, R2, R3
        IADD R3, R6, 0x1C
        LDM  R2, 0xFFF6
        LDM  R1, 0x2D
        LDD  R3, 0x9(R3)
        STD  R5, 0x9(R6)
        JC   rn6
        MOV  R5, R0
rn6:
        CMP  R0, R3
        JN   rn7
        AND  R3, R0, R3
rn7:
        CALL rs1
        LDD  R1, 0x27(R6)
        LDM  R7, 0x6
rn8:
        CALL rs1
        SHR  R5, 0x1A
        INC  R5
        INC  R2
        INC  R1
        INT  0
        LDD  R2, 0x31(R6)
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        SHR  R2, 0x12
        SHL  R5, 0x1B
        STD  R5, 0x29(R6)
        MOV  R2, R2
        IADD R5, R6, 0x13
        LDM  R3, 0x34
        LDD  R4, 0x3(R5)
        LDM  R4, 0xEC71
        SHL  R5, 0x4
        ADD  R1, R1, R0
        LDM  R2, 0xA287
        IADD R3, R6, 0xA
        LDD  R4, 0xF(R3)
        SHR  R5, 0xF
        MOV  R3, R5
        SHL  R2, 0x1B
        JC   rn10
        SETC
        SETC
rn10:
        NOP
        PUSH R6
        SUB  R2, R5, R7
        POP  R1
        CALL rs2
        CALL rs2
        INC  R1
        LDD  R4, 0x2B(R6)
        IADD R3, R6, 0x10
        LDM  R2, 0x23
        STD  R3, 0x6(R3)
        STD  R2, 0x8(R6)
        SHL  R4, 0xF
        LDD  R4, 0x11(R6)
        IADD R5, R6, 0x14
        STD  R5, 0xC(R5)
        PUSH R4
        LDM  R1, 0x8C13
        ADD  R3, R3, R3
        ADD  R1, R0, R0
        POP  R5
        AND  R3, R4, R1
        JN   rn11
        STD  R1, 0x38(R6)
        LDD  R3, 0x39(R6)
        NOT  R5
rn11:
        JZ   rn12
        SHL  R2, 0x19
        NOP
        MOV  R4, R7
        ADD  R5, R6, R0
rn12:
        PUSH R4
        LDM  R4, 0x36CC
        OUT  R7
        SWAP R4, R1
        POP  R5
        SHR  R2, 0x4
        LDD  R2, 0xC(R6)
        SUB  R1, R6, R1
        CMP  R4, R2
        LDD  R2, 0xF(R6)
        STD  R1, 0x1A(R6)
        IADD R1, R0, 0x9E9C
        JC   rn13
        OUT  R7
        SHL  R5, 0x16
rn13:
        ADD  R3, R7, R7
        CALL rs1
        PUSH R2
        SHR  R4, 0x3
        POP  R4
        OUT  R5
        MOV  R4, R4
        INT  1
        PUSH R2
        POP  R2
        LDM  R7, 0x6
rn14:
        PUSH R5
        POP  R2
        JN   rn16
        IN   R3
        SHR  R2, 0x15
        SWAP R2, R2
        SWAP R3, R3
rn16:
        ADD  R3, R5, R1
        IADD R7, R7, -0x1
        JZ   rn15
        JMP  rn14
rn15:
        OUT  R7
        NOT  R2
        INC  R2
        PUSH R3
        IN   R2
        POP  R3
        ADD  R4, R4, R1
        CALL rs1
        CALL rs1
        LDM  R7, 0x2
rn17:
        CALL rs1
        JC   rn19
        SHL  R2, 0x1
        IN   R1
        SUB  R1, R2, R0
rn19:
        CALL rs2
        STD  R3, 0x2F(R6)
        IADD R7, R7, -0x1
        JZ   rn18
        JMP  rn17
rn18:
        SUB  R3, R3, R7
        JN   rn20
        INC  R4
        AND  R4, R0, R6
        SUB  R1, R3, R6
rn20:
        PUSH R1
        LDM  R1, 0x9BAB
        POP  R5
        LDM  R7, 0x2
rn21:
        SWAP R1, R1
        IADD R3, R6, 0x11
        LDM  R2, 0x3C
        STD  R4, 0x5(R3)
        SHL  R1, 0x18
        SUB  R3, R3, R3
        IADD R7, R7, -0x1
        JZ   rn22
        JMP  rn21
rn22:
        NOT  R4
        LDD  R3, 0x24(R6)
        AND  R2, R7, R6
        CALL rs2
        SWAP R5, R5
        LDM  R5, 0xA15D
        PUSH R5
        POP  R1
        IADD R4, R6, 0x2D
        LDM  R2, 0x56
        LDD  R4, 0x7(R4)
        AND  R4, R5, R3
        LDM  R7, 0x3
rn23:
        LDM  R2, 0xBC63
        SUB  R4, R0, R4
        LDD  R2, 0x22(R6)
        MOV  R2, R3
        AND  R2, R0, R5
        IADD R7, R7, -0x1
        JZ   rn24
        JMP  rn23
rn24:
        STD  R7, 0x39(R6)
        ADD  R2, R2, R1
        LDM  R7, 0x2
rn25:
        NOP
        SHL  R5, 0x1F
        ADD  R5, R5, R7
        STD  R2, 0x2B(R6)
        STD  R4, 0x3A(R6)
        IADD R3, R6, 0x22
        LDM  R1, 0xFFB2
        LDD  R3, 0x8(R3)
        LDD  R5, 0x3E(R6)
        CMP  R5, R5
        IADD R7, R7, -0x1
        JZ   rn26
        JMP  rn25
rn26:
        IADD R3, R6, 0x22
        LDM  R5, 0xFFD8
        STD  R6, 0x3(R3)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        JZ   rn27
        LDM  R1, 0x840C
rn27:
        PUSH R4
        IADD R2, R5, 0x3CD6
        SUB  R4, R6, R4
        POP  R4
        IADD R4, R6, 0x0
        LDD  R1, 0x4(R4)
        INT  0
        IADD R2, R6, 0x26
        LDM  R4, 0x1B
        LDD  R1, 0xF(R2)
        JC   rn28
        LDD  R2, 0x8(R6)
        ADD  R4, R4, R2
        STD  R4, 0x3(R6)
        ADD  R3, R3, R0
rn28:
        LDM  R5, 0xA179
        PUSH R5
        OUT  R2
        SWAP R3, R3
        POP  R2
        RET
rs2:
        IADD R5, R4, 0x1D4C
        INT  1
        ADD  R4, R1, R2
        IN   R3
        STD  R6, 0x1F(R6)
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
0xDE834EEC
0x7F3CE04F
0x6D207C0D
0x7E7382B1
0x3573DA82
0xD0A3F6C4
0xCB4B2A3F
0x8B518DD2
0x1F813733
0x4335DD7D
0x168416CB
0x93CB630D
0x5F22734B
0x31827565
0x38EC85A7
0x8C18C7E7
0x8901A279
0xE9417726
0xD5E4C06E
0xDBCABE66
0xD22EE326
0xA2A08593
0x92682436
0xF63CDF5A
0xCE20B162
0x11A8AC48
0x3B675240
0x4AF11DB2
0x263BA140
0x74DD3BAD
0xE70F63D2
0xF8C28168
0x87F3A8E9
0xCD60E55B
0x487B3CEE
0x30E2022A
0xBC68F335
0xD329AAE4
0xF53C2C2F
0x0DF5DFD5
0x28B547D8
0x29E3EF1F
0x9D2859F7
0x17285714
0xC9FB5FA6
0x3673FE24
0x9D10EE48
0x2D608938
0xB26CF844
0xC05D17E8
0xD0C5C9EA
0x46F7A188
0x7C4B1771
0x1F5F2F41
0xA8055165
0x293482DE
0x7167D46B
0x12F59E42
0x9D1ECD00
0x36548BCD
0xFDB669FA
0xC3A073ED
0xD0B61D5B
0x6E4A8A19
