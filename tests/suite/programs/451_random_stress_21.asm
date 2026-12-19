; ==========================================================================
; Program 451: Random stress 21
; Family: random   variant: -
; IN.PORT = 10A99389
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=EFD03A1E  R2=EFD03A1E  R3=FFFC70B8  R4=2  R5=FFFC70B8  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(18): 10A99389 6 5 4 3 2 1 FFFFFFB4 EFD03A1E EFD03A1E EFD03A1E EFD03A1E EFD03A1E EFD03A1E EFD03A1E FFFC70B8 2 FFFC70B8
;   instructions executed: 403
; ==========================================================================
; Random stress 21
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x9A0A
        LDM  R2, 0xE32D
        LDM  R3, 0xEAF7
        LDM  R4, 0x1328
        LDM  R5, 0xCD6E
        NOP
        JC   rn1
        NOP
        SHL  R2, 0x11
rn1:
        LDM  R7, 0x1
rn2:
        CALL rs1
        STD  R4, 0x0(R6)
        SWAP R1, R1
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        PUSH R2
        AND  R2, R1, R0
        STD  R5, 0x10(R6)
        POP  R2
        CALL rs2
        JC   rn4
        LDM  R5, 0x82ED
rn4:
        IADD R3, R6, 0x2F
        LDM  R1, 0xFFB6
        STD  R5, 0xA(R3)
        SETC
        IADD R5, R6, 0x2D
        STD  R6, 0xB(R5)
        LDD  R2, 0x14(R6)
        NOP
        LDD  R2, 0xB(R6)
        IN   R2
        IADD R4, R6, 0x29
        LDM  R2, 0xFFDF
        LDM  R2, 0xFFD4
        LDD  R4, 0x8(R4)
        SUB  R1, R2, R1
        IN   R2
        LDM  R1, 0xDF9F
        STD  R3, 0x1E(R6)
        JN   rn5
        AND  R5, R6, R6
        LDD  R1, 0x2F(R6)
        STD  R2, 0x21(R6)
        SWAP R1, R5
rn5:
        PUSH R4
        POP  R1
        IADD R5, R6, 0x10
        LDM  R4, 0xFFA7
        LDD  R5, 0x4(R5)
        IN   R4
        LDM  R1, 0x1CA
        JC   rn6
        NOT  R3
rn6:
        IADD R1, R6, 0x2F
        LDM  R3, 0x32
        LDD  R3, 0x7(R1)
        CALL rs1
        JZ   rn7
        SUB  R5, R0, R2
        OUT  R3
        INC  R5
        SUB  R1, R1, R1
rn7:
        NOP
        SUB  R4, R5, R0
        SUB  R3, R3, R3
        STD  R7, 0x28(R6)
        SUB  R3, R0, R3
        LDM  R7, 0x6
rn8:
        LDD  R2, 0x24(R6)
        OUT  R7
        INT  1
        IADD R1, R2, 0x1923
        LDD  R1, 0x33(R6)
        PUSH R4
        IN   R2
        SHR  R5, 0x9
        ADD  R2, R1, R5
        POP  R1
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        SUB  R5, R3, R5
        LDM  R5, 0x7ED7
        IADD R3, R6, 0x2B
        LDM  R4, 0x3C
        LDM  R2, 0xFFB4
        STD  R1, 0xA(R3)
        ADD  R4, R4, R2
        CALL rs3
        NOT  R3
        NOT  R5
        PUSH R2
        IADD R4, R5, 0xCEF
        POP  R1
        SUB  R3, R3, R2
        IADD R3, R6, 0xB
        LDM  R1, 0xFFD9
        LDM  R2, 0xFFCC
        LDD  R2, 0xB(R3)
        STD  R5, 0x3(R6)
        LDM  R7, 0x5
rn10:
        CALL rs3
        SWAP R5, R1
        LDM  R3, 0xE338
        JZ   rn12
        IADD R3, R5, 0xBCBE
        IN   R3
        STD  R2, 0x1A(R6)
rn12:
        JC   rn13
        SETC
rn13:
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        JZ   rn14
        SUB  R1, R1, R1
        SHL  R5, 0x3
        STD  R5, 0x3D(R6)
        SUB  R5, R2, R6
rn14:
        SWAP R5, R5
        JC   rn15
        LDD  R5, 0x3D(R6)
        SHR  R4, 0x1F
        ADD  R1, R1, R2
        INC  R4
rn15:
        SETC
        NOP
        MOV  R3, R5
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INC  R3
        PUSH R4
        AND  R1, R2, R3
        LDD  R4, 0x37(R6)
        POP  R3
        RET
rs2:
        ADD  R4, R6, R7
        INT  0
        RET
rs3:
        JN   rn16
        MOV  R5, R4
rn16:
        NOP
        PUSH R1
        STD  R0, 0x31(R6)
        OUT  R2
        POP  R1
        PUSH R4
        POP  R4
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
0xAF557C29
0x219DEDCF
0x5E928CBA
0x7638ECD8
0x717F39DC
0x1D2C7DC1
0xEF1E63BF
0xA87FB243
0x90F5EEF3
0x2BD2EB31
0x05BD0359
0x50C92738
0xAB19E619
0xE09F0B2B
0x49465A0A
0xB85FBE0F
0xF77864D2
0xC5B2B474
0xAF05312E
0x033B1D62
0x64E7D964
0xD60B1F37
0xEFD03A1E
0x7199657F
0x67654C6A
0xE976347A
0xCB44D064
0x3676C557
0x3F78C357
0xE2D0356C
0x016484C1
0x8D000FED
0x8E8232F1
0xE59639C6
0x9B601AC5
0xC314E886
0xC9BFDAF5
0x9F4D371C
0x22C00A50
0x6A0164C0
0x198EBEF3
0x29B85325
0x5DDF11A1
0x7D168B80
0xD1EE36C2
0x7F725207
0x3C240F1B
0xC0C80E22
0x382626F7
0x6BCF4D38
0x9064CB62
0x78232F6A
0xD1896F54
0xDD3335FB
0x72EEAC27
0x806A359C
0x6326D18E
0x62BE697F
0x1C8D874D
0xA96F7CE6
0x7697CCCE
0x20BE0064
0xA8D41CED
0x0DB5C7B0
