; ==========================================================================
; Program 449: Random stress 19
; Family: random   variant: -
; IN.PORT = B1C5B1C2
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFF8  R2=12  R3=B1C5B1C2  R4=0  R5=91D  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(5): FFFFFFF8 12 B1C5B1C2 0 91D
;   instructions executed: 743
; ==========================================================================
; Random stress 19
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x442D
        LDM  R2, 0xD30D
        LDM  R3, 0xC911
        LDM  R4, 0xBD96
        LDM  R5, 0xDF00
        SHR  R3, 0x2
        PUSH R3
        POP  R1
        IADD R5, R6, 0x2B
        LDM  R3, 0xFFA7
        STD  R5, 0xE(R5)
        CALL rs3
        JZ   rn1
        MOV  R5, R3
        AND  R1, R0, R4
        CMP  R0, R0
        NOP
rn1:
        MOV  R2, R4
        SUB  R1, R3, R0
        PUSH R3
        MOV  R3, R4
        POP  R2
        IADD R3, R6, 0x1C
        LDM  R5, 0x2A
        LDM  R4, 0x40
        LDD  R2, 0x1(R3)
        STD  R2, 0xC(R6)
        JN   rn2
        LDM  R3, 0xD9E0
        LDM  R3, 0xC745
        SETC
rn2:
        LDD  R2, 0x2A(R6)
        ADD  R4, R1, R4
        LDM  R7, 0x4
rn3:
        SHR  R3, 0x12
        SUB  R5, R4, R5
        IADD R3, R6, 0x2F
        LDM  R1, 0x20
        LDD  R1, 0x3(R3)
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        INT  1
        JZ   rn5
        SHL  R1, 0x10
rn5:
        IADD R2, R1, 0x8BD2
        LDD  R3, 0x32(R6)
        LDM  R7, 0x6
rn6:
        NOT  R3
        INT  1
        CALL rs1
        NOP
        ADD  R5, R5, R6
        INC  R2
        CALL rs2
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        SHL  R1, 0x1B
        LDD  R4, 0x23(R6)
        SUB  R2, R3, R2
        SUB  R3, R0, R3
        ADD  R3, R3, R2
        IADD R5, R6, 0x2D
        STD  R5, 0xC(R5)
        PUSH R5
        LDD  R4, 0x25(R6)
        POP  R3
        CALL rs1
        PUSH R5
        POP  R5
        JZ   rn8
        NOP
        CMP  R7, R7
        LDM  R2, 0x733B
rn8:
        INT  1
        STD  R4, 0x32(R6)
        LDM  R1, 0xD3BB
        NOT  R1
        IADD R4, R6, 0x1C
        LDM  R5, 0xFFDD
        LDD  R3, 0x3(R4)
        NOT  R1
        MOV  R3, R0
        SHR  R5, 0x5
        JZ   rn9
        STD  R3, 0x8(R6)
        SETC
        AND  R2, R2, R7
        SHR  R3, 0x19
rn9:
        PUSH R6
        POP  R5
        JC   rn10
        CMP  R1, R2
rn10:
        LDM  R1, 0xBB5A
        INC  R2
        INT  1
        CALL rs3
        JC   rn11
        NOT  R3
        LDM  R1, 0xA0A8
        IN   R2
        LDD  R4, 0x1(R6)
rn11:
        JN   rn12
        LDD  R3, 0x3A(R6)
rn12:
        SUB  R4, R6, R4
        STD  R1, 0x1D(R6)
        IN   R2
        INT  1
        PUSH R5
        IN   R5
        POP  R3
        STD  R3, 0x12(R6)
        IN   R2
        CMP  R1, R1
        INT  0
        ADD  R2, R5, R1
        ADD  R5, R5, R5
        SHR  R4, 0xC
        NOP
        IADD R5, R6, 0xD
        LDM  R4, 0x8
        LDD  R4, 0x2(R5)
        CALL rs3
        SHR  R4, 0x17
        JC   rn13
        LDD  R2, 0x35(R6)
rn13:
        IADD R2, R6, 0x22
        STD  R0, 0xE(R2)
        IADD R4, R3, 0xAE90
        NOP
        INT  0
        SUB  R3, R3, R3
        SHL  R3, 0x15
        SHL  R5, 0xF
        LDD  R3, 0x0(R6)
        PUSH R4
        IN   R2
        NOT  R1
        POP  R3
        INC  R1
        PUSH R3
        LDM  R5, 0xC1F6
        POP  R4
        IADD R5, R6, 0x19
        LDM  R1, 0xFFF1
        LDM  R2, 0xFFDF
        STD  R6, 0x3(R5)
        JZ   rn14
        SUB  R2, R0, R7
        LDD  R1, 0x13(R6)
        SETC
rn14:
        STD  R5, 0x15(R6)
        JC   rn15
        STD  R5, 0x3A(R6)
        SHL  R2, 0x12
rn15:
        JC   rn16
        CMP  R0, R4
        STD  R7, 0xE(R6)
rn16:
        IADD R5, R6, 0xE
        LDM  R1, 0x2D
        LDD  R3, 0xF(R5)
        IN   R5
        CALL rs2
        SHL  R2, 0x1D
        IADD R2, R6, 0x2C
        STD  R4, 0x3(R2)
        AND  R1, R6, R5
        JN   rn17
        LDD  R3, 0x2B(R6)
        LDM  R2, 0xE04D
rn17:
        STD  R5, 0x1C(R6)
        SUB  R4, R4, R4
        ADD  R3, R3, R3
        STD  R0, 0x3E(R6)
        JN   rn18
        NOT  R1
        SWAP R4, R3
        ADD  R5, R5, R2
        STD  R5, 0x19(R6)
rn18:
        INT  0
        IN   R3
        PUSH R3
        LDD  R2, 0x38(R6)
        SUB  R4, R4, R4
        INC  R1
        POP  R2
        STD  R2, 0x3A(R6)
        SHL  R2, 0x18
        INT  1
        ADD  R1, R1, R5
        JC   rn19
        AND  R4, R1, R2
rn19:
        IADD R5, R6, 0x1D
        LDM  R2, 0x12
        LDM  R1, 0xFFF8
        STD  R0, 0x0(R5)
        ADD  R5, R0, R5
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SETC
        LDD  R2, 0x29(R6)
        INT  0
        NOT  R2
        JZ   rn20
        ADD  R1, R1, R5
        SWAP R4, R4
rn20:
        STD  R4, 0x8(R6)
        RET
rs2:
        IADD R4, R2, 0x5796
        IADD R3, R6, 0x4
        LDD  R3, 0xE(R3)
        JN   rn21
        INC  R4
        NOT  R3
rn21:
        IADD R3, R6, 0x2B
        STD  R6, 0xB(R3)
        RET
rs3:
        JZ   rn22
        SUB  R5, R6, R5
        IN   R5
        SHR  R3, 0x2
rn22:
        CMP  R6, R5
        INT  0
        JZ   rn23
        LDM  R3, 0xD668
        LDD  R1, 0x2D(R6)
rn23:
        LDD  R1, 0x33(R6)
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
0x83CB107A
0xD60CA121
0x75223FD9
0x6D6187A3
0x14275479
0x40117F70
0x1D77487D
0x2F37E9AC
0xC1944107
0x3ABD4A3B
0x99944981
0x10098838
0x9CAFCE8E
0xCED2B2D0
0xE5FE2AFF
0xEBC2186D
0x21C2E9FE
0x994AFE2F
0x42AD05AA
0x49BEB009
0x6F25A1A9
0x74611ACB
0xF007A8A8
0x55F62E0C
0xD3604A5A
0x7D04AC1F
0xCA34E8FC
0x30EEF036
0x8AE69487
0x962D825D
0x43E2EF7C
0xC3BBA7D7
0x484AE1D9
0xC34BAC0A
0xAFCBE8D5
0x8815910A
0x347D2A77
0x99379590
0x049B71CE
0x69975F40
0x74FAE9BF
0x5A88D278
0x35C7061A
0x01186EC6
0xDE33574A
0xDD8081C2
0xC0A9FFD3
0xF3DDF386
0x4956116A
0x957C49D0
0xE5529741
0x21F39562
0x7C4D900A
0x7F0E996E
0x54D86199
0x6FA4D323
0x47A7E9D4
0x4AEFF3BF
0xFD6A8B66
0x69EDF4C4
0x7AE867D4
0x3785863F
0xE0968B2E
0xAA3AF38C
