; ==========================================================================
; Program 490: Random stress 60
; Family: random   variant: -
; IN.PORT = D8C83F7F
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3750FEE4  R2=FFFFFFA3  R3=39FF87CD  R4=92C  R5=6F5D  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): 7086 3750FEE4 3750FEE4 FFFFFFA3 39FF87CD 92C 6F5D
;   instructions executed: 782
; ==========================================================================
; Random stress 60
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x3B0D
        LDM  R2, 0xE0DF
        LDM  R3, 0xB8DC
        LDM  R4, 0xC1D2
        LDM  R5, 0x32AA
        ADD  R2, R1, R0
        SHR  R3, 0x15
        JC   rn1
        CMP  R7, R4
        SHL  R1, 0x1E
        NOT  R5
        OUT  R7
rn1:
        STD  R2, 0x14(R6)
        CALL rs1
        PUSH R0
        ADD  R1, R1, R6
        POP  R4
        PUSH R0
        MOV  R3, R6
        ADD  R5, R6, R5
        POP  R4
        STD  R5, 0x3C(R6)
        SUB  R2, R3, R2
        PUSH R4
        CMP  R5, R4
        MOV  R4, R7
        POP  R5
        INC  R4
        CALL rs1
        IADD R2, R6, 0x0
        LDM  R1, 0xFFB0
        LDD  R4, 0x8(R2)
        NOP
        IADD R2, R6, 0x6
        LDD  R2, 0x7(R2)
        IADD R2, R4, 0xF8B8
        LDM  R7, 0x5
rn2:
        INT  0
        PUSH R4
        STD  R3, 0x35(R6)
        POP  R1
        NOT  R4
        IADD R2, R5, 0x79D0
        PUSH R7
        INC  R5
        POP  R5
        IADD R4, R6, 0x29
        LDM  R5, 0xFFB4
        STD  R7, 0x5(R4)
        JZ   rn4
        AND  R5, R5, R5
        ADD  R5, R5, R7
        STD  R3, 0x33(R6)
rn4:
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        CMP  R4, R6
        JC   rn5
        SHR  R1, 0x16
        SUB  R3, R2, R6
        MOV  R1, R3
rn5:
        OUT  R1
        PUSH R3
        AND  R4, R2, R3
        POP  R4
        ADD  R2, R6, R7
        ADD  R5, R4, R1
        ADD  R3, R5, R1
        CALL rs1
        LDD  R5, 0xE(R6)
        SUB  R2, R7, R2
        SUB  R4, R0, R3
        LDD  R3, 0xD(R6)
        PUSH R0
        SUB  R3, R2, R3
        ADD  R2, R2, R3
        POP  R1
        CMP  R7, R5
        CALL rs1
        OUT  R1
        CALL rs1
        CALL rs1
        LDD  R2, 0x7(R6)
        IADD R3, R6, 0x3
        LDM  R4, 0xFF9F
        STD  R1, 0x6(R3)
        SHR  R4, 0x3
        INC  R5
        SUB  R5, R6, R5
        PUSH R3
        IN   R4
        LDM  R2, 0xFB36
        POP  R4
        IADD R2, R2, 0x7E5B
        NOP
        SWAP R2, R2
        INC  R2
        STD  R3, 0x7(R6)
        CALL rs1
        ADD  R2, R5, R3
        CALL rs1
        IADD R5, R6, 0x14
        LDM  R2, 0x1D
        LDD  R5, 0xA(R5)
        NOP
        SUB  R4, R5, R6
        SHR  R2, 0x9
        JN   rn6
        ADD  R5, R5, R5
rn6:
        PUSH R5
        ADD  R4, R7, R2
        IN   R1
        SHL  R1, 0x17
        POP  R5
        LDM  R4, 0x57BD
        PUSH R2
        POP  R3
        IN   R4
        PUSH R6
        POP  R4
        IADD R3, R6, 0x15
        LDM  R1, 0x1B
        STD  R7, 0x9(R3)
        LDM  R7, 0x2
rn7:
        CALL rs1
        PUSH R7
        SETC
        POP  R5
        SWAP R3, R5
        STD  R2, 0x22(R6)
        IADD R7, R7, -0x1
        JZ   rn8
        JMP  rn7
rn8:
        LDM  R7, 0x1
rn9:
        AND  R2, R3, R5
        PUSH R0
        AND  R4, R0, R3
        POP  R3
        CMP  R3, R3
        JZ   rn11
        ADD  R2, R2, R3
rn11:
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        SETC
        JN   rn12
        NOT  R3
        SHR  R3, 0x1D
        SHL  R1, 0xB
        NOP
rn12:
        MOV  R4, R7
        JZ   rn13
        ADD  R5, R6, R3
        LDD  R2, 0x11(R6)
        IN   R2
        NOT  R1
rn13:
        ADD  R4, R4, R4
        SHR  R1, 0xF
        IADD R3, R6, 0x7
        LDD  R3, 0x7(R3)
        LDM  R7, 0x3
rn14:
        JN   rn16
        MOV  R3, R4
        SHR  R2, 0x6
        MOV  R4, R7
rn16:
        IADD R1, R6, 0x2
        LDM  R5, 0x35
        LDD  R2, 0xF(R1)
        CALL rs1
        JN   rn17
        SWAP R3, R4
rn17:
        IADD R7, R7, -0x1
        JZ   rn15
        JMP  rn14
rn15:
        LDM  R5, 0xC688
        SHL  R4, 0x1
        SETC
        JN   rn18
        LDD  R3, 0x27(R6)
        LDD  R4, 0x0(R6)
rn18:
        PUSH R4
        POP  R4
        INC  R3
        IN   R2
        JC   rn19
        SHL  R1, 0x1D
        MOV  R3, R6
rn19:
        ADD  R3, R3, R0
        JN   rn20
        MOV  R5, R3
        INC  R3
        IADD R3, R7, 0x399B
        MOV  R3, R2
rn20:
        CMP  R7, R1
        SUB  R1, R6, R4
        ADD  R3, R3, R0
        CMP  R1, R5
        IADD R4, R6, 0xD762
        NOP
        LDM  R7, 0x6
rn21:
        JZ   rn23
        LDM  R2, 0xD19D
        SWAP R1, R3
        SHL  R4, 0x1B
        SWAP R2, R2
rn23:
        IADD R1, R6, 0x2
        LDM  R3, 0x55
        STD  R4, 0x6(R1)
        JC   rn24
        ADD  R4, R7, R5
rn24:
        SUB  R4, R0, R4
        IN   R3
        JZ   rn25
        IADD R2, R6, 0xF2A9
        LDD  R1, 0x10(R6)
        SUB  R1, R5, R1
rn25:
        IADD R7, R7, -0x1
        JZ   rn22
        JMP  rn21
rn22:
        JN   rn26
        STD  R4, 0x2F(R6)
rn26:
        INT  1
        PUSH R6
        ADD  R1, R1, R6
        POP  R2
        JN   rn27
        ADD  R2, R2, R7
        LDD  R3, 0x26(R6)
rn27:
        SETC
        SUB  R5, R3, R0
        AND  R3, R3, R4
        SWAP R3, R5
        ADD  R3, R3, R6
        SUB  R1, R1, R4
        CALL rs1
        CALL rs1
        INT  0
        LDD  R3, 0x11(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        AND  R1, R5, R2
        IADD R3, R6, 0x5
        LDM  R4, 0xFFCA
        LDM  R2, 0x55
        STD  R1, 0x4(R3)
        IADD R4, R6, 0x11
        LDM  R5, 0xFFB2
        LDM  R3, 0x38
        LDD  R2, 0x0(R4)
        IADD R4, R6, 0x2C
        LDM  R2, 0xFFA3
        STD  R1, 0x8(R4)
        JC   rn28
        IADD R5, R3, 0x6F25
        STD  R6, 0x3(R6)
rn28:
        LDD  R1, 0x3D(R6)
        NOT  R1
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
0x0030DDF7
0x98A32DF7
0xD9609E1D
0xC094AFC4
0x2CD17CD3
0x6779F51E
0x0C40AA84
0xB703F3AB
0x33D5F665
0x92BDECF8
0xA4444BD6
0x2E89B94B
0xD3A82BEB
0x88E3576D
0x36C73999
0xE8945AB3
0x0271E771
0x39FF87CD
0xEC35E227
0xBEFED2E3
0xB5D34128
0x09E7C0D8
0xB82207A4
0xCDCEF236
0x5DA626EC
0x24DA5C30
0xE7BE5192
0xA3A05546
0x9883DEAC
0x1373CF5A
0x87475078
0x2A9E3CA4
0xE3D4F142
0xB4F58067
0xF29482D3
0x4A76B87A
0xCD743A11
0x2C6D65D5
0xC2C59DD6
0xC6629657
0xFF907EDB
0x431454C3
0x63811900
0xFB3AB460
0x29C83A54
0x2377FD3F
0x8D0B7DE3
0xA3474864
0x039A3506
0x3E375DC6
0xB732513D
0xF5A458EB
0x66CEDCA7
0xCBEE6D95
0x9413923D
0xEDB34BF6
0x7D4758BB
0x7FD6491D
0x64B36180
0x7E471DB6
0xA7F25352
0xC8AF011B
0x6231C533
0x76C9FD7D
