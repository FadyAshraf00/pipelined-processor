; ==========================================================================
; Program 442: Random stress 12
; Family: random   variant: -
; IN.PORT = 327E75B1
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=B4C  R2=FFFF8675  R3=BC2FB56C  R4=90B  R5=327E75B1  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(16): 90D FFFFFFEC 90D FFFFFFEC FFFFFFEC 900 2400 2400 2400 900 92E B4C FFFF8675 BC2FB56C 90B 327E75B1
;   instructions executed: 466
; ==========================================================================
; Random stress 12
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xEABD
        LDM  R2, 0xB2B3
        LDM  R3, 0xE76F
        LDM  R4, 0xE923
        LDM  R5, 0xF786
        SUB  R1, R6, R5
        JZ   rn1
        SUB  R2, R0, R2
        SHL  R4, 0x4
        SUB  R4, R1, R4
        IN   R4
rn1:
        NOP
        JC   rn2
        LDD  R1, 0x2C(R6)
rn2:
        IADD R5, R4, 0xA00B
        JC   rn3
        MOV  R3, R3
        SETC
        CMP  R4, R5
rn3:
        LDD  R2, 0x2A(R6)
        JN   rn4
        SWAP R5, R3
        SETC
rn4:
        IADD R5, R6, 0x16
        LDD  R1, 0xD(R5)
        AND  R1, R6, R6
        IN   R4
        LDM  R7, 0x2
rn5:
        IADD R5, R6, 0xD
        LDM  R2, 0x5C
        LDD  R1, 0x5(R5)
        CALL rs1
        STD  R0, 0x34(R6)
        IADD R1, R6, 0x17
        LDM  R2, 0xFFD3
        STD  R2, 0xE(R1)
        IADD R3, R6, 0x16
        LDM  R5, 0xFFEC
        LDM  R2, 0x31
        LDD  R3, 0xC(R3)
        PUSH R0
        SHR  R2, 0x18
        MOV  R3, R5
        POP  R3
        CALL rs1
        IADD R4, R6, 0x28
        LDD  R4, 0x0(R4)
        IADD R7, R7, -0x1
        JZ   rn6
        JMP  rn5
rn6:
        OUT  R5
        IADD R1, R3, 0xC5D
        JN   rn7
        SETC
        SETC
        NOP
        SETC
rn7:
        LDD  R2, 0x8(R6)
        JC   rn8
        NOP
        CMP  R1, R5
rn8:
        LDM  R7, 0x3
rn9:
        SHR  R5, 0xC
        JN   rn11
        IN   R1
        ADD  R5, R7, R2
        LDD  R4, 0x7(R6)
        LDM  R3, 0xA52C
rn11:
        JN   rn12
        LDD  R4, 0x21(R6)
rn12:
        SHR  R1, 0x1D
        ADD  R4, R4, R6
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        SETC
        SUB  R3, R6, R7
        SHR  R1, 0xF
        OUT  R6
        LDM  R7, 0x4
rn13:
        IADD R2, R6, 0x16
        LDD  R2, 0xB(R2)
        ADD  R4, R7, R7
        PUSH R3
        LDD  R3, 0x1(R6)
        STD  R1, 0x14(R6)
        POP  R3
        LDM  R1, 0xA5A5
        NOP
        IADD R7, R7, -0x1
        JZ   rn14
        JMP  rn13
rn14:
        PUSH R7
        SHL  R3, 0x2
        LDD  R4, 0x34(R6)
        POP  R2
        NOT  R1
        SHL  R2, 0x12
        PUSH R6
        AND  R4, R1, R5
        POP  R4
        IADD R5, R6, 0x29
        LDD  R4, 0xE(R5)
        LDD  R5, 0xC(R6)
        NOT  R4
        SWAP R3, R5
        CALL rs1
        IN   R1
        IADD R2, R2, 0x8C93
        LDD  R2, 0x15(R6)
        AND  R2, R4, R7
        CALL rs1
        JN   rn15
        STD  R4, 0x25(R6)
rn15:
        SHR  R1, 0x1D
        INT  1
        ADD  R2, R7, R4
        SHR  R4, 0xD
        STD  R2, 0x37(R6)
        CALL rs1
        LDD  R2, 0x2E(R6)
        SWAP R3, R1
        IADD R3, R6, 0x2E
        STD  R5, 0xA(R3)
        IN   R1
        LDM  R7, 0x5
rn16:
        STD  R7, 0x18(R6)
        SUB  R1, R2, R1
        SUB  R1, R2, R5
        SHL  R2, 0x6
        ADD  R4, R3, R7
        PUSH R6
        SETC
        POP  R4
        IADD R7, R7, -0x1
        JZ   rn17
        JMP  rn16
rn17:
        SETC
        SUB  R1, R4, R3
        STD  R7, 0x3D(R6)
        PUSH R3
        LDD  R5, 0x1F(R6)
        IN   R2
        OUT  R6
        POP  R1
        SHR  R1, 0x2
        SHR  R4, 0x1D
        STD  R2, 0x39(R6)
        JC   rn18
        ADD  R4, R4, R3
        IADD R2, R0, 0x5C29
        SUB  R4, R3, R4
rn18:
        NOP
        OUT  R3
        STD  R4, 0x28(R6)
        STD  R3, 0x31(R6)
        JZ   rn19
        SHR  R3, 0xE
        SWAP R4, R5
rn19:
        INC  R1
        PUSH R6
        MOV  R5, R3
        MOV  R5, R4
        MOV  R2, R6
        POP  R4
        IADD R2, R6, 0x1
        LDM  R4, 0xFFA7
        LDM  R4, 0xB
        LDD  R5, 0xC(R2)
        PUSH R6
        SWAP R3, R2
        ADD  R1, R1, R6
        POP  R5
        ADD  R2, R1, R0
        IADD R4, R6, 0xB
        LDM  R2, 0xFFEA
        STD  R1, 0x1(R4)
        LDM  R2, 0x8675
        SHL  R5, 0x17
        STD  R5, 0x15(R6)
        LDD  R3, 0x22(R6)
        IN   R5
        JN   rn20
        MOV  R4, R0
rn20:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INC  R2
        OUT  R5
        ADD  R3, R0, R2
        INC  R3
        JZ   rn21
        IN   R3
rn21:
        INT  1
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
0x6FC406F0
0xFD07EA56
0x638C8F4A
0x26393E86
0x723BF078
0xA5CF5003
0x31AC238D
0x0EF85101
0x79F04193
0x82114D99
0xFE0221EF
0x0B1CE230
0xC91E1B69
0x1500EA40
0xF82128EE
0xD9EB9D82
0x29113BC6
0x060D9952
0x51425C31
0xD375CBFD
0x77F3B590
0xFA62985F
0xA7DD3B3C
0xB884B0AF
0x50B11B73
0xF4B005C4
0x14B96CD8
0x20A8C37F
0x8AB20B7A
0x74F240C8
0x387CDB59
0x61E9EE18
0xBE52873C
0x04151DE6
0xBC2FB56C
0xB9906110
0xF68191B8
0x47029115
0x48E8FCB8
0x97AFE9D7
0xC280FD06
0x1759B929
0x257EC074
0x1A49AFEB
0x1A003828
0x54E80F6D
0xFB84C641
0xD47A8EC9
0x35A01DB3
0x189FA919
0xCE31E1CD
0x87C81480
0x28B53E9B
0xBEF5A0CC
0xBA0D8231
0x5F788B31
0x7953FEA7
0x49C7FEDE
0x680E1D31
0x58CE5E38
0x6E59D51D
0x91036DB7
0x4D453852
0x26EDD29F
