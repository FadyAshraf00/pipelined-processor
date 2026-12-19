; ==========================================================================
; Program 457: Random stress 27
; Family: random   variant: -
; IN.PORT = 3696B60A
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=240000  R2=80F40ABA  R3=0  R4=900  R5=900  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(8): 78176563 0 0 240000 80F40ABA 0 900 900
;   instructions executed: 303
; ==========================================================================
; Random stress 27
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x8539
        LDM  R2, 0xEB19
        LDM  R3, 0x41E7
        LDM  R4, 0xDF6D
        LDM  R5, 0xDBC7
        IADD R4, R6, 0x12
        LDM  R5, 0x3B
        STD  R2, 0xC(R4)
        CALL rs2
        JMP  rn1
        ADD  R2, R2, R1
rn1:
        INC  R4
        CALL rs2
        ADD  R4, R2, R6
        SUB  R2, R6, R2
        ADD  R5, R3, R7
        JZ   rn2
        SETC
        STD  R1, 0x16(R6)
        SWAP R4, R3
        STD  R2, 0x1F(R6)
rn2:
        SHR  R3, 0x18
        IN   R1
        PUSH R7
        SWAP R3, R3
        POP  R1
        AND  R5, R5, R2
        CALL rs2
        SHL  R5, 0x1A
        LDM  R7, 0x2
rn3:
        ADD  R4, R3, R1
        SETC
        STD  R4, 0xE(R6)
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        IADD R3, R6, 0x1C
        LDM  R5, 0xA
        LDM  R1, 0x39
        STD  R6, 0xD(R3)
        PUSH R1
        POP  R5
        LDM  R5, 0xF02A
        IADD R5, R6, 0xA
        LDM  R3, 0xFFFC
        LDM  R1, 0xFFD6
        LDD  R1, 0x5(R5)
        JZ   rn5
        IADD R1, R5, 0x47B9
        SWAP R3, R3
rn5:
        SHL  R4, 0x1
        LDD  R1, 0x20(R6)
        JZ   rn6
        IN   R1
        SWAP R2, R5
        SHR  R1, 0xD
rn6:
        STD  R2, 0x33(R6)
        NOT  R1
        JN   rn7
        ADD  R5, R0, R2
rn7:
        LDD  R2, 0x2D(R6)
        SHL  R5, 0x19
        LDM  R1, 0x293C
        STD  R2, 0x35(R6)
        PUSH R2
        POP  R3
        SHL  R5, 0x7
        IADD R5, R6, 0x23
        STD  R6, 0xD(R5)
        LDD  R4, 0xD(R6)
        JN   rn8
        MOV  R1, R5
        LDD  R4, 0x8(R6)
        OUT  R3
rn8:
        NOT  R5
        PUSH R3
        POP  R5
        NOP
        PUSH R0
        STD  R2, 0x28(R6)
        ADD  R2, R2, R7
        POP  R1
        SWAP R4, R1
        ADD  R2, R2, R4
        SUB  R1, R1, R1
        CMP  R5, R1
        JN   rn9
        MOV  R2, R1
        SHL  R5, 0x17
        NOP
rn9:
        SUB  R3, R2, R4
        SUB  R1, R3, R1
        OUT  R3
        CALL rs2
        CALL rs2
        JMP  rn10
        STD  R1, 0x8(R6)
rn10:
        INT  1
        ADD  R4, R4, R2
        PUSH R2
        SETC
        INC  R1
        CMP  R0, R5
        POP  R2
        SHR  R2, 0x1C
        OUT  R2
        SETC
        LDM  R7, 0x1
rn11:
        SETC
        PUSH R7
        ADD  R1, R7, R3
        SHR  R1, 0x14
        POP  R3
        SWAP R4, R2
        IADD R7, R7, -0x1
        JZ   rn12
        JMP  rn11
rn12:
        JMP  rn13
        SUB  R1, R1, R3
        OUT  R4
rn13:
        PUSH R0
        SETC
        SWAP R3, R1
        POP  R1
        PUSH R3
        SUB  R2, R7, R7
        INC  R1
        POP  R3
        SETC
        JN   rn14
        NOT  R2
        CMP  R6, R2
rn14:
        SWAP R4, R3
        JMP  rn15
        SWAP R5, R5
        AND  R5, R0, R3
rn15:
        IN   R2
        LDM  R7, 0x2
rn16:
        ADD  R1, R1, R5
        JZ   rn18
        CMP  R7, R7
        SUB  R4, R1, R4
        LDD  R2, 0x3(R6)
        ADD  R4, R2, R5
rn18:
        IADD R4, R6, 0x11
        STD  R7, 0x4(R4)
        IADD R7, R7, -0x1
        JZ   rn17
        JMP  rn16
rn17:
        ADD  R1, R6, R7
        LDD  R3, 0x34(R6)
        NOT  R3
        SETC
        ADD  R4, R7, R4
        INT  0
        LDD  R2, 0x7(R6)
        STD  R2, 0x18(R6)
        JN   rn19
        SHR  R1, 0x5
        SHR  R1, 0x1A
rn19:
        SETC
        JN   rn20
        AND  R1, R6, R4
rn20:
        LDM  R7, 0x2
rn21:
        LDD  R4, 0x6(R6)
        SWAP R4, R4
        PUSH R2
        POP  R5
        IADD R7, R7, -0x1
        JZ   rn22
        JMP  rn21
rn22:
        PUSH R1
        POP  R3
        SUB  R5, R1, R2
        ADD  R4, R4, R2
        STD  R5, 0x13(R6)
        NOP
        INC  R3
        CMP  R4, R3
        JN   rn23
        SETC
        SHR  R2, 0x7
rn23:
        NOT  R3
        SHL  R1, 0xA
        ADD  R4, R3, R1
        MOV  R5, R7
        ADD  R5, R5, R6
        JC   rn24
        ADD  R2, R2, R3
        SUB  R4, R6, R0
        AND  R3, R7, R1
        STD  R1, 0xB(R6)
rn24:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INT  0
        IN   R1
        CMP  R4, R0
        RET
rs2:
        LDD  R4, 0x17(R6)
        INC  R5
        IADD R1, R6, 0x1A
        LDM  R4, 0xFFC0
        LDM  R4, 0xFFB6
        STD  R1, 0xD(R1)
        IADD R4, R6, 0x25
        LDD  R5, 0x1(R4)
        IADD R3, R6, 0x5
        STD  R7, 0xD(R3)
        AND  R2, R7, R0
        AND  R3, R2, R2
        LDD  R3, 0x16(R6)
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
0x1BC16CA1
0x1C4DD574
0x2CA42D4E
0x1C42EB55
0xBF632FE1
0xE517DA92
0x2812FF86
0x80F413BC
0xDD65F5F1
0x9207FEEC
0x19299A5D
0xFED569F9
0xF8028CA1
0x9D002463
0x9CA6A816
0x8026E3AF
0xE64EF580
0xD0757B0F
0x68CA661B
0x56E23533
0x364FB146
0xEC33EE7D
0x436F38FB
0x8ABD1AC1
0x835CB83B
0xA2DC1207
0xF28EDBBB
0x3F58F633
0x5B762973
0x358B8F84
0x8D88F78C
0x18262607
0xC72DE28D
0xBC7574FA
0x8A08CEAF
0x46B32E95
0x27D81E7B
0x0B7E9677
0xFDA4ABC0
0xB2C363D6
0x89F2ACEE
0x41BCAB1F
0x58C00816
0xC92208DC
0x3E9ED60C
0x78176563
0xAD88E918
0xFA4C60F0
0xBE1155E6
0x9B15F4DF
0x747DB490
0x1CA1A1D3
0xE0D2D107
0x409A3869
0xBFB20FDF
0x89CEB5BE
0x514F8AE8
0xDAA3EB07
0x5161AFB2
0x759E8451
0x2960DBC4
0x48CA7980
0x78ABA86D
0x3B621668
