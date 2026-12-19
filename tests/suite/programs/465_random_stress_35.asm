; ==========================================================================
; Program 465: Random stress 35
; Family: random   variant: -
; IN.PORT = C154F58C
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5261F229  R2=2AB7  R3=CA12  R4=0  R5=40000000  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(14): 3FD9E913 FFFFEB97 0 900 91D FFFFF36B 0 91E 0 5261F229 2AB7 CA12 0 40000000
;   instructions executed: 362
; ==========================================================================
; Random stress 35
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x692E
        LDM  R2, 0x681F
        LDM  R3, 0x232F
        LDM  R4, 0x6318
        LDM  R5, 0x1BEB
        JZ   rn1
        SWAP R3, R4
        INC  R3
        SWAP R1, R3
        SETC
rn1:
        LDM  R3, 0xD70E
        SUB  R3, R6, R5
        SETC
        PUSH R2
        LDM  R5, 0x44F0
        POP  R4
        ADD  R3, R3, R7
        JZ   rn2
        INC  R3
rn2:
        PUSH R3
        INC  R5
        LDM  R4, 0x5B2D
        LDM  R1, 0xF97
        POP  R4
        IADD R1, R6, 0xA
        LDM  R2, 0xFFB7
        LDD  R2, 0x2(R1)
        IADD R2, R6, 0x26
        LDM  R4, 0xFFF9
        LDD  R2, 0x2(R2)
        NOP
        INC  R4
        CALL rs2
        JZ   rn3
        STD  R1, 0x3A(R6)
        ADD  R4, R6, R4
rn3:
        SHR  R5, 0x1E
        SWAP R5, R1
        IADD R2, R7, 0xEB97
        PUSH R5
        INC  R4
        POP  R4
        SUB  R1, R1, R1
        CALL rs2
        IN   R4
        SHL  R5, 0xE
        SUB  R4, R5, R4
        PUSH R1
        SHR  R4, 0xB
        POP  R2
        PUSH R2
        ADD  R5, R5, R2
        POP  R5
        JMP  rn4
        SHL  R2, 0x2
rn4:
        JC   rn5
        CMP  R6, R3
        NOP
rn5:
        INT  1
        LDM  R3, 0xF9F2
        SWAP R1, R3
        CALL rs2
        OUT  R6
        IADD R2, R6, 0x4
        LDM  R3, 0x47
        LDD  R3, 0xD(R2)
        LDD  R5, 0xE(R6)
        ADD  R1, R1, R3
        IN   R2
        IADD R4, R6, 0x29
        LDM  R2, 0xFFC4
        LDM  R2, 0xFFBB
        LDD  R2, 0x0(R4)
        PUSH R2
        POP  R2
        CALL rs3
        SWAP R1, R5
        STD  R1, 0x17(R6)
        PUSH R7
        STD  R4, 0x9(R6)
        LDM  R5, 0xDA38
        POP  R5
        NOT  R1
        ADD  R4, R7, R5
        IN   R2
        JC   rn6
        SETC
        STD  R2, 0xF(R6)
rn6:
        CALL rs1
        JC   rn7
        STD  R4, 0x33(R6)
rn7:
        IADD R5, R7, 0xC94
        IADD R1, R6, 0x15
        LDM  R4, 0xFFD8
        STD  R7, 0xA(R1)
        PUSH R6
        MOV  R3, R0
        POP  R4
        PUSH R7
        SWAP R2, R2
        STD  R1, 0x9(R6)
        NOT  R5
        POP  R3
        OUT  R5
        PUSH R0
        LDD  R3, 0xC(R6)
        IADD R4, R2, 0x58FD
        OUT  R7
        POP  R4
        NOP
        INC  R2
        NOT  R4
        AND  R5, R7, R5
        SETC
        CALL rs2
        ADD  R5, R5, R1
        PUSH R4
        STD  R2, 0x2B(R6)
        POP  R4
        SETC
        AND  R2, R6, R0
        OUT  R2
        STD  R1, 0x1F(R6)
        JMP  rn8
        STD  R5, 0x1F(R6)
        MOV  R2, R4
rn8:
        NOP
        IADD R2, R6, 0x25
        LDM  R5, 0x58
        LDM  R3, 0xFFC0
        STD  R4, 0x9(R2)
        ADD  R4, R5, R5
        STD  R7, 0x28(R6)
        PUSH R3
        POP  R2
        SWAP R2, R5
        CALL rs3
        IADD R5, R6, 0xD27F
        NOT  R4
        NOT  R5
        PUSH R4
        IADD R1, R2, 0x88D3
        SHL  R5, 0x1C
        POP  R5
        LDD  R1, 0x26(R6)
        AND  R4, R2, R2
        LDM  R7, 0x3
rn9:
        INT  0
        PUSH R1
        SUB  R3, R5, R3
        POP  R4
        STD  R3, 0x1E(R6)
        SUB  R3, R3, R6
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        LDM  R7, 0x1
rn11:
        SWAP R4, R3
        IADD R4, R6, 0x17
        STD  R5, 0x6(R4)
        LDM  R1, 0x74C7
        ADD  R4, R4, R6
        IADD R7, R7, -0x1
        JZ   rn12
        JMP  rn11
rn12:
        IADD R5, R5, 0xAC7F
        CALL rs3
        SUB  R5, R0, R5
        ADD  R3, R3, R1
        PUSH R7
        SWAP R3, R5
        POP  R4
        JMP  rn13
        SHR  R5, 0xA
        OUT  R5
        SHR  R2, 0xC
        NOT  R4
rn13:
        STD  R5, 0x1E(R6)
        STD  R3, 0x29(R6)
        NOT  R4
        SHL  R5, 0x1E
        SUB  R2, R7, R2
        LDD  R1, 0x4(R6)
        INT  1
        MOV  R4, R7
        ADD  R3, R3, R3
        IADD R2, R7, 0x2AB7
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        IADD R2, R6, 0x1D
        LDM  R1, 0x55
        LDD  R4, 0xA(R2)
        INT  1
        OUT  R2
        JZ   rn14
        ADD  R1, R2, R0
        SHL  R1, 0x7
        IADD R4, R1, 0x94EA
        STD  R2, 0x2A(R6)
rn14:
        RET
rs2:
        STD  R1, 0x26(R6)
        PUSH R5
        MOV  R5, R7
        CMP  R5, R2
        POP  R4
        MOV  R4, R6
        PUSH R3
        STD  R0, 0x3B(R6)
        AND  R5, R2, R2
        POP  R4
        JC   rn15
        LDM  R2, 0x7F1
        SWAP R2, R3
        LDD  R1, 0x1F(R6)
rn15:
        OUT  R5
        NOT  R3
        RET
rs3:
        ADD  R2, R2, R3
        LDM  R5, 0xC5BA
        ADD  R3, R3, R1
        ADD  R3, R3, R5
        IADD R5, R4, 0x88E0
        IN   R4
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
0x92E9794C
0x18DC5761
0x8A56054D
0xEEFFA267
0x5261F229
0xB4698978
0xD8BD8D7D
0x214706F2
0x450A78F3
0xE9EA3B15
0x95F9CF20
0x3ABDA9D4
0x3F117BEA
0xE0696B70
0x0CC82D1C
0xD6B57A44
0x961D0027
0x53A718C1
0x87EAA6A8
0x90426B62
0x0ACBDDDC
0x3931803A
0xDB84FFD8
0xA01859CF
0xA18A515A
0x82EDB3D8
0x374BD8FB
0xF331D73B
0xB6EC1515
0x260A32D7
0xDB85A029
0xCDEFC33C
0x2FDE5488
0xAD202087
0x17FA8385
0xABD41364
0xD1DEB28B
0xDABA5FC5
0x1E8302FC
0x7D2E13B7
0x3FD9E913
0x1F40368F
0xF8EEA090
0x540F5F3F
0x44AA2C98
0x2701DE17
0x20B1508A
0xF998715B
0xF02B92CF
0x44EB9967
0x604C0DE6
0x2194BDEF
0x1BDCA700
0xD4F5CEAC
0x5115673F
0x643B46B4
0x23033E80
0x1524F9BD
0x945C430B
0x428B05D9
0x5F670540
0xDE157380
0x7CBB1DC2
0xFD87834A
