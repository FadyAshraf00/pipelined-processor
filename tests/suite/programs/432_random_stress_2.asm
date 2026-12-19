; ==========================================================================
; Program 432: Random stress 2
; Family: random   variant: -
; IN.PORT = F20CF82C
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=911  R3=F20CF82C  R4=4D1C  R5=F20CF82C  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=101  OUT(20): 7D42 94EF2A4B 6 2B75 0 F20CD685 F20CD685 F20CD685 F20CD685 F20CD685 FFFFDE2F F20CD685 F20CD685 F20CD685 F20CD685 0 911 F20CF82C 4D1C F20CF82C
;   instructions executed: 550
; ==========================================================================
; Random stress 2
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x5C2A
        LDM  R2, 0xA1B5
        LDM  R3, 0x9AED
        LDM  R4, 0x1975
        LDM  R5, 0x7D42
        SUB  R1, R6, R1
        LDD  R3, 0x23(R6)
        INC  R3
        OUT  R5
        ADD  R2, R2, R0
        SHL  R1, 0x15
        CALL rs1
        JC   rn1
        SUB  R1, R3, R1
rn1:
        IADD R5, R6, 0x1
        LDM  R1, 0x56
        LDM  R2, 0x6
        LDD  R1, 0x2(R5)
        SHR  R5, 0x11
        INT  1
        PUSH R4
        SHL  R1, 0x5
        CMP  R0, R2
        POP  R3
        JN   rn2
        LDD  R1, 0xA(R6)
        IADD R5, R1, 0x487F
rn2:
        JN   rn3
        STD  R6, 0xE(R6)
rn3:
        SWAP R1, R5
        INT  0
        ADD  R1, R1, R4
        PUSH R2
        STD  R1, 0x35(R6)
        OUT  R2
        IN   R1
        POP  R5
        LDM  R5, 0xEC34
        JN   rn4
        LDD  R4, 0x5(R6)
        LDD  R1, 0x33(R6)
        STD  R0, 0x13(R6)
rn4:
        SHR  R2, 0xE
        JMP  rn5
        SETC
        CMP  R6, R1
        ADD  R5, R5, R4
        ADD  R3, R3, R4
rn5:
        INT  1
        ADD  R1, R1, R5
        JN   rn6
        SHL  R4, 0x1E
rn6:
        PUSH R4
        SETC
        POP  R5
        IADD R5, R6, 0x1B
        STD  R5, 0xA(R5)
        SHL  R5, 0x11
        AND  R2, R4, R6
        IADD R2, R6, 0x21
        LDM  R4, 0x3B
        LDD  R2, 0x4(R2)
        LDD  R5, 0x32(R6)
        SHR  R2, 0x8
        CALL rs1
        PUSH R0
        ADD  R4, R4, R5
        IN   R4
        OUT  R7
        POP  R2
        LDD  R2, 0x20(R6)
        IADD R1, R6, 0x20
        STD  R4, 0xE(R1)
        LDM  R7, 0x4
rn7:
        CALL rs1
        JZ   rn9
        NOT  R4
        LDM  R5, 0x1256
        SUB  R1, R1, R5
        STD  R5, 0x15(R6)
rn9:
        SHL  R5, 0x1
        IADD R7, R7, -0x1
        JZ   rn8
        JMP  rn7
rn8:
        SUB  R2, R5, R2
        MOV  R1, R5
        CALL rs1
        STD  R4, 0x14(R6)
        CALL rs2
        ADD  R5, R0, R3
        LDD  R2, 0x7(R6)
        PUSH R6
        LDD  R2, 0xB(R6)
        NOT  R5
        INC  R1
        POP  R1
        PUSH R0
        POP  R3
        SUB  R2, R6, R3
        AND  R1, R0, R7
        IADD R5, R6, 0x1
        LDM  R3, 0xFFD6
        LDD  R5, 0x4(R5)
        LDM  R7, 0x4
rn10:
        SWAP R4, R5
        PUSH R1
        AND  R1, R2, R5
        POP  R4
        JMP  rn12
        SWAP R4, R2
rn12:
        STD  R2, 0x1A(R6)
        LDD  R5, 0x3D(R6)
        CALL rs1
        STD  R1, 0x16(R6)
        STD  R2, 0x2A(R6)
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        IADD R1, R6, 0x19
        STD  R0, 0x1(R1)
        JN   rn13
        IADD R1, R2, 0xE59B
        CMP  R2, R5
        NOP
        STD  R2, 0x3C(R6)
rn13:
        CALL rs1
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        PUSH R0
        LDD  R1, 0x1F(R6)
        IADD R1, R3, 0xDE59
        NOT  R3
        POP  R4
        IADD R4, R6, 0x441C
        IADD R2, R6, 0x11
        LDM  R5, 0x17
        LDD  R5, 0xF(R2)
        JZ   rn14
        SETC
        OUT  R1
        IN   R5
        AND  R1, R0, R4
rn14:
        IN   R3
        INT  0
        RET
rs2:
        NOP
        AND  R5, R0, R4
        SHR  R5, 0x2
        SHR  R4, 0x3
        IADD R5, R6, 0x1D
        LDM  R4, 0x4D
        LDD  R3, 0xC(R5)
        JZ   rn15
        MOV  R2, R6
        INC  R3
        SUB  R5, R3, R3
        SHL  R5, 0x13
rn15:
        SHR  R5, 0x15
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
0x4DC95EE8
0xC184F434
0xAC13F340
0x1B1C11E2
0x127BCEC8
0x35465A3C
0x02CAE684
0xFC2368FF
0x68A6C4F0
0xFC5836B5
0x2F70A41F
0x8A6A983E
0xCD2270F7
0xFE6BE2CC
0xCCCE3E43
0xD718D011
0xF9C0175D
0xFD8F49F6
0xFA50429F
0x7D7A779D
0xD6108E80
0x2A181AB2
0x7A8A92DC
0x8C1C2AAC
0x771A062F
0x8DE6B33F
0x05992E41
0x418266E3
0x478B882C
0x69596C45
0x4DDEAE4C
0xC0A2D87A
0xD88B316E
0xB30ACB4B
0x1AFA0AE0
0x94EF4BF1
0x2E022FFC
0x7B89845F
0xE5A5FE72
0x25A0E064
0x22C0AC69
0x789B0DC5
0xD814B2E8
0x0035BF75
0xA60F106D
0x864AF003
0x12F49571
0xEFA21332
0x6CB0AE44
0xC33508FE
0x74280089
0x2810173D
0x89966D4E
0x6E74B221
0x711B0ECE
0x4124D6AC
0xCA6FCDFE
0x6867CD8A
0x70F1BFD8
0x0DD94B00
0x0E0DA699
0x620F1B0E
0x9EACEF6F
0x5A418926
