; ==========================================================================
; Program 466: Random stress 36
; Family: random   variant: -
; IN.PORT = 4E9C814B
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=30A3  R4=0  R5=4562  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(14): 220EC255 0 FFFFBA9D FFFFBDAA FFFFC6AA FFFFC6AA FFFFC6AA FFFFC6AA 0 0 0 30A3 0 4562
;   instructions executed: 660
; ==========================================================================
; Random stress 36
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xDAAF
        LDM  R2, 0x9983
        LDM  R3, 0xC622
        LDM  R4, 0x296
        LDM  R5, 0xA8B4
        IADD R5, R1, 0xDAD7
        JZ   rn1
        LDD  R4, 0x1(R6)
        SHL  R4, 0xE
rn1:
        JC   rn2
        LDM  R4, 0xBBE3
        SETC
        SHL  R4, 0xF
rn2:
        JC   rn3
        SUB  R4, R2, R4
        IN   R2
        SETC
        OUT  R1
rn3:
        LDD  R5, 0x22(R6)
        AND  R1, R1, R0
        AND  R1, R6, R4
        SETC
        LDM  R5, 0x7F5B
        SUB  R3, R0, R5
        SUB  R1, R4, R7
        INT  1
        IN   R5
        JN   rn4
        SWAP R2, R5
        AND  R5, R5, R6
        NOP
rn4:
        IADD R2, R6, 0x16
        STD  R2, 0xC(R2)
        CMP  R4, R4
        LDM  R7, 0x6
rn5:
        STD  R5, 0x29(R6)
        JZ   rn7
        CMP  R1, R7
rn7:
        SWAP R4, R5
        LDD  R3, 0x24(R6)
        JN   rn8
        SHR  R5, 0x12
        STD  R2, 0x22(R6)
rn8:
        IADD R7, R7, -0x1
        JZ   rn6
        JMP  rn5
rn6:
        INT  1
        IADD R4, R6, 0x1A
        LDM  R5, 0x13
        STD  R5, 0x5(R4)
        CALL rs1
        IADD R2, R6, 0x18
        STD  R5, 0x1(R2)
        JZ   rn9
        NOT  R1
        SWAP R5, R5
        SETC
rn9:
        SWAP R5, R3
        LDM  R7, 0x4
rn10:
        PUSH R5
        ADD  R3, R3, R6
        LDD  R3, 0x3E(R6)
        POP  R5
        CALL rs1
        NOP
        SUB  R4, R1, R4
        JC   rn12
        STD  R1, 0x31(R6)
        CMP  R5, R1
        SHR  R5, 0x1
        LDD  R1, 0x28(R6)
rn12:
        ADD  R5, R7, R3
        NOT  R2
        ADD  R3, R0, R2
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        JN   rn13
        OUT  R4
rn13:
        SETC
        NOP
        IADD R4, R1, 0x10B1
        IN   R5
        INT  1
        SHR  R3, 0x1D
        INC  R2
        SHR  R4, 0xA
        ADD  R4, R4, R0
        JZ   rn14
        CMP  R0, R5
        OUT  R0
rn14:
        LDM  R7, 0x2
rn15:
        NOP
        IADD R3, R6, 0x13
        STD  R3, 0x0(R3)
        LDD  R3, 0x15(R6)
        CALL rs1
        SWAP R3, R3
        JMP  rn17
        NOT  R3
        SUB  R1, R1, R1
        SHR  R1, 0x6
rn17:
        AND  R1, R1, R7
        PUSH R1
        POP  R2
        IADD R7, R7, -0x1
        JZ   rn16
        JMP  rn15
rn16:
        PUSH R0
        POP  R1
        LDM  R7, 0x5
rn18:
        CALL rs1
        IADD R1, R6, 0x12
        LDM  R3, 0xFFF2
        STD  R6, 0x1(R1)
        JN   rn20
        SHR  R5, 0x16
        INC  R4
        ADD  R3, R2, R2
rn20:
        LDM  R1, 0x80E8
        JC   rn21
        SHR  R2, 0x1A
        CMP  R1, R2
rn21:
        NOP
        IADD R7, R7, -0x1
        JZ   rn19
        JMP  rn18
rn19:
        ADD  R4, R3, R4
        IN   R2
        ADD  R3, R3, R0
        LDD  R1, 0x24(R6)
        IADD R4, R6, 0x2
        LDD  R5, 0xD(R4)
        SUB  R5, R1, R5
        LDD  R1, 0x19(R6)
        PUSH R1
        SHR  R3, 0x2
        STD  R2, 0x3A(R6)
        POP  R3
        STD  R1, 0xB(R6)
        IADD R4, R6, 0x14
        STD  R0, 0xD(R4)
        SUB  R3, R6, R1
        PUSH R6
        POP  R5
        STD  R1, 0x19(R6)
        JMP  rn22
        ADD  R5, R7, R1
        INC  R2
rn22:
        CALL rs1
        INT  1
        IADD R5, R6, 0x28
        LDD  R4, 0x5(R5)
        SWAP R5, R4
        SETC
        SWAP R3, R1
        NOT  R5
        CALL rs1
        JZ   rn23
        OUT  R2
        LDD  R5, 0x24(R6)
        IN   R2
        INC  R5
rn23:
        OUT  R4
        STD  R3, 0x21(R6)
        NOT  R2
        PUSH R2
        NOP
        POP  R2
        ADD  R1, R1, R5
        JZ   rn24
        NOP
        SWAP R3, R2
        CMP  R5, R3
rn24:
        IADD R5, R2, 0xFA40
        JN   rn25
        SHR  R1, 0x1E
        SUB  R5, R6, R5
rn25:
        JN   rn26
        ADD  R3, R6, R4
        AND  R4, R6, R1
        AND  R2, R5, R0
        SETC
rn26:
        LDM  R7, 0x4
rn27:
        PUSH R6
        STD  R1, 0x21(R6)
        LDD  R2, 0x2B(R6)
        POP  R1
        MOV  R4, R3
        STD  R4, 0x1(R6)
        OUT  R3
        IADD R4, R6, 0x2D
        STD  R5, 0x7(R4)
        IADD R7, R7, -0x1
        JZ   rn28
        JMP  rn27
rn28:
        JC   rn29
        IADD R4, R4, 0xD389
rn29:
        PUSH R1
        POP  R5
        INC  R4
        IADD R2, R3, 0x1697
        SETC
        OUT  R7
        INC  R4
        IADD R5, R2, 0x243
        CALL rs1
        IADD R5, R6, 0x1
        STD  R7, 0x5(R5)
        MOV  R2, R4
        CALL rs1
        SUB  R4, R6, R5
        ADD  R2, R5, R0
        JMP  rn30
        LDD  R2, 0x31(R6)
rn30:
        INC  R3
        NOT  R3
        SUB  R2, R6, R4
        MOV  R1, R0
        IADD R3, R6, 0x1B
        LDD  R3, 0x1(R3)
        SHR  R4, 0x2
        CALL rs1
        NOP
        PUSH R3
        MOV  R4, R3
        POP  R2
        IADD R3, R4, 0x30A3
        CMP  R6, R2
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        MOV  R2, R3
        NOT  R2
        IADD R3, R1, 0x4BB8
        NOT  R3
        JC   rn31
        LDD  R4, 0x3C(R6)
rn31:
        AND  R3, R0, R3
        JC   rn32
        NOT  R5
        LDM  R4, 0xBDAA
        LDM  R5, 0x4562
rn32:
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
0xAE4E95C7
0x947AE822
0x71512032
0xBE5AEF79
0x5C04FA8F
0xC4B2C04F
0x79DD4B02
0x9E1F6032
0xBA20C5C8
0x15368ADF
0xAD43F677
0x4BAE09EE
0x2C35EF3B
0x12993491
0xA58C621E
0x3D9A8D0C
0x6E91358A
0xEC980215
0x1C9C3CB5
0x5C2EF0E4
0x3EDE27E5
0x78BC7E38
0x5B53975E
0xA6A942E1
0x6CB8E5A3
0xB8CC0785
0x43E6A91B
0x7580A920
0xF2B2AEAA
0xD8902076
0x08E71841
0x1DEB3AEB
0x7F337C58
0x43FF573E
0xDF770CE5
0x71DCE8C9
0xA6F174F1
0x5BB42BDA
0x88E041E1
0x42244CA6
0xDDD2160C
0x140872F5
0x14F6F584
0xCB59B602
0x3587AE77
0x2AF88FA0
0x5F0D68CB
0xA0745D21
0x9EE31B71
0x6C1D54C5
0x37FE4392
0xFD474A46
0x19282138
0xA8AD9AE7
0x954942B5
0x8A0F11A2
0x01E9F002
0x55B43E30
0x7CAB0A9C
0x1C8FF6B7
0x7720594B
0xE0162E89
0x1A820A3A
0x5162BC22
