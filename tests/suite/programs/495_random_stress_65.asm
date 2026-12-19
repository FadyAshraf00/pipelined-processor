; ==========================================================================
; Program 495: Random stress 65
; Family: random   variant: -
; IN.PORT = 6C58283A
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=900  R2=1201  R3=51F0353B  R4=7F3F  R5=FFFFFFF6  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): 3F097639 3 900 1201 51F0353B 7F3F FFFFFFF6
;   instructions executed: 602
; ==========================================================================
; Random stress 65
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x68B1
        LDM  R2, 0x3587
        LDM  R3, 0x82A9
        LDM  R4, 0x410D
        LDM  R5, 0xA6A
        SUB  R5, R6, R5
        INC  R2
        JN   rn1
        ADD  R4, R4, R2
        AND  R2, R6, R1
rn1:
        SWAP R5, R5
        NOT  R2
        CALL rs2
        PUSH R4
        CMP  R2, R0
        ADD  R4, R4, R7
        NOT  R3
        POP  R2
        ADD  R5, R0, R4
        AND  R2, R3, R5
        INT  0
        ADD  R3, R7, R5
        MOV  R4, R4
        IN   R5
        PUSH R2
        LDD  R4, 0x24(R6)
        MOV  R5, R3
        STD  R6, 0x20(R6)
        POP  R4
        SHR  R5, 0x15
        IADD R5, R6, 0x16
        LDD  R1, 0x0(R5)
        IADD R3, R6, 0x7
        LDM  R5, 0x2F
        LDM  R1, 0x44
        LDD  R3, 0x0(R3)
        INC  R2
        SWAP R1, R1
        NOP
        PUSH R5
        LDD  R1, 0x11(R6)
        POP  R4
        SUB  R4, R0, R4
        SUB  R1, R4, R1
        PUSH R1
        SHL  R1, 0x1D
        POP  R2
        JZ   rn2
        INC  R4
        SHR  R5, 0x3
        STD  R4, 0x8(R6)
rn2:
        SHL  R1, 0x19
        STD  R1, 0x2E(R6)
        CMP  R4, R7
        CALL rs1
        INT  0
        JC   rn3
        SHL  R4, 0x18
        AND  R3, R4, R0
rn3:
        MOV  R2, R0
        NOT  R2
        SHL  R5, 0x16
        OUT  R3
        JMP  rn4
        IN   R4
        LDM  R3, 0x5832
rn4:
        SUB  R4, R7, R4
        PUSH R2
        LDD  R3, 0x0(R6)
        LDD  R1, 0x34(R6)
        POP  R2
        JC   rn5
        CMP  R7, R3
        LDD  R4, 0x27(R6)
        CMP  R3, R5
        CMP  R7, R0
rn5:
        CMP  R2, R3
        INC  R4
        IADD R1, R6, 0x42EC
        LDM  R2, 0x8718
        AND  R1, R2, R7
        MOV  R3, R6
        STD  R2, 0x3F(R6)
        IADD R2, R6, 0x6
        LDM  R1, 0xFFF6
        LDD  R1, 0xB(R2)
        PUSH R0
        SUB  R4, R2, R0
        NOT  R5
        POP  R1
        LDM  R2, 0xC087
        CMP  R0, R4
        INC  R3
        CALL rs2
        INC  R1
        PUSH R2
        LDD  R1, 0x5(R6)
        NOT  R2
        POP  R1
        LDM  R3, 0xB411
        MOV  R4, R1
        PUSH R1
        ADD  R5, R5, R0
        NOT  R5
        STD  R6, 0x35(R6)
        POP  R5
        LDM  R7, 0x4
rn6:
        STD  R4, 0x20(R6)
        PUSH R5
        SHL  R3, 0x1D
        LDD  R3, 0x3A(R6)
        STD  R2, 0x1D(R6)
        POP  R2
        INT  0
        CALL rs1
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        CALL rs1
        SETC
        LDD  R4, 0xA(R6)
        SWAP R4, R2
        IADD R4, R6, 0x9
        LDD  R1, 0xF(R4)
        IADD R1, R6, 0x2A
        LDM  R2, 0x26
        LDM  R3, 0x32
        LDD  R2, 0x6(R1)
        LDM  R7, 0x6
rn8:
        IADD R1, R6, 0x9
        LDM  R5, 0x5A
        LDM  R5, 0x4E
        LDD  R1, 0x0(R1)
        NOT  R4
        JC   rn10
        STD  R3, 0x2(R6)
rn10:
        LDD  R3, 0x37(R6)
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        JC   rn11
        SHR  R3, 0x16
rn11:
        JZ   rn12
        SHR  R4, 0x10
        LDM  R2, 0xB5A6
rn12:
        ADD  R5, R5, R1
        SHR  R5, 0x17
        SHL  R3, 0x1D
        STD  R5, 0x11(R6)
        AND  R1, R7, R0
        CALL rs1
        INT  1
        CALL rs1
        AND  R1, R1, R3
        IADD R5, R6, 0x8
        LDM  R1, 0x55
        STD  R5, 0xA(R5)
        CALL rs1
        SETC
        CALL rs2
        OUT  R4
        CALL rs3
        SHR  R5, 0x15
        NOT  R3
        SWAP R3, R4
        PUSH R7
        INC  R2
        MOV  R4, R6
        IADD R2, R3, 0x74DF
        POP  R1
        LDD  R2, 0x25(R6)
        LDD  R5, 0x2F(R6)
        JN   rn13
        AND  R4, R7, R6
rn13:
        CMP  R0, R0
        NOP
        STD  R2, 0x3C(R6)
        JC   rn14
        SWAP R2, R5
rn14:
        SUB  R5, R3, R5
        AND  R2, R6, R2
        LDD  R3, 0x34(R6)
        CALL rs3
        ADD  R2, R6, R6
        SWAP R5, R3
        IADD R4, R0, 0x7F3E
        INC  R4
        LDD  R3, 0x25(R6)
        INC  R2
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        LDD  R1, 0xF(R6)
        INT  0
        IADD R1, R6, 0x28
        LDM  R5, 0xFFE5
        LDD  R4, 0x9(R1)
        NOP
        PUSH R4
        SHR  R5, 0x1E
        POP  R2
        AND  R3, R3, R3
        STD  R5, 0x1F(R6)
        RET
rs2:
        ADD  R1, R5, R7
        SWAP R4, R1
        RET
rs3:
        INT  0
        JZ   rn15
        STD  R5, 0x1A(R6)
rn15:
        IADD R1, R6, 0x21
        LDM  R3, 0xFFF5
        LDD  R1, 0x3(R1)
        STD  R6, 0x2(R6)
        JZ   rn16
        SETC
        MOV  R1, R6
        LDD  R5, 0x35(R6)
rn16:
        SETC
        INC  R3
        STD  R1, 0x5(R6)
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
0xA4D0BD9A
0x7AC1ADB5
0x51B4DF11
0x06A29567
0x6ADC25E3
0xE7D0A487
0xCD36F068
0x3F097639
0xCB7318AD
0x6DE9FF7A
0x4A536490
0xE257B6A3
0x56C32D09
0x53E69E2A
0x08CF7D69
0x3B941E45
0xAC8CAAD2
0x06D0091A
0x84582118
0x509FAAD4
0x69058844
0xFB124EAC
0xCD2EDF62
0x8D5725E0
0xB7063FB1
0x5B81226F
0x503A7D68
0xF892D16B
0x26C94ECB
0x757FFD28
0x90085E0C
0xFD777B44
0xC3C9062D
0x78B33A48
0xCECFAE6C
0x5A1391F6
0x1CE2A2C2
0x51F0353B
0xA5990CDD
0x9CC9728B
0xDA300718
0x3264C806
0xC51A2D72
0xC81B87CD
0x70BA56F3
0xB54F8250
0x5450794E
0x3C91F067
0x6A567A9A
0x172C9279
0xD18001C3
0xB7C19576
0xC877F8DE
0xD57F0AF8
0xEEF62B59
0x4CDE118C
0x3F704ABE
0x273A090F
0xAAC5A2F3
0x7F6C0E94
0x20A9831E
0x32A250D4
0x24C0BD76
0x2875B100
