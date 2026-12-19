; ==========================================================================
; Program 493: Random stress 63
; Family: random   variant: -
; IN.PORT = C34B9732
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=7D8A882E  R2=900  R3=63251B22  R4=107FF  R5=7D8A882E  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(13): 0 0 0 900 0 900 0 0 7D8A882E 900 63251B22 107FF 7D8A882E
;   instructions executed: 305
; ==========================================================================
; Random stress 63
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x302
        LDM  R2, 0xB145
        LDM  R3, 0xFD18
        LDM  R4, 0x1048
        LDM  R5, 0x794C
        JZ   rn1
        NOP
        LDD  R3, 0x3(R6)
rn1:
        SUB  R3, R7, R3
        AND  R2, R6, R5
        PUSH R2
        POP  R4
        CMP  R7, R7
        STD  R4, 0x2F(R6)
        PUSH R7
        SETC
        SUB  R5, R3, R0
        POP  R2
        CALL rs1
        LDD  R5, 0x2D(R6)
        JC   rn2
        ADD  R4, R6, R7
rn2:
        CALL rs1
        IADD R4, R6, 0x23
        LDM  R1, 0xFF9D
        LDD  R5, 0x8(R4)
        PUSH R6
        NOP
        LDD  R3, 0xE(R6)
        POP  R3
        STD  R1, 0x25(R6)
        JC   rn3
        SHR  R1, 0x7
rn3:
        CALL rs1
        SETC
        JC   rn4
        ADD  R5, R4, R1
rn4:
        INC  R4
        SUB  R5, R2, R1
        LDM  R2, 0x493E
        SUB  R4, R6, R4
        IADD R1, R6, 0x30
        LDD  R5, 0x1(R1)
        PUSH R2
        POP  R1
        PUSH R3
        IN   R1
        POP  R5
        ADD  R3, R3, R0
        PUSH R6
        POP  R2
        NOP
        PUSH R5
        SUB  R5, R5, R5
        ADD  R3, R2, R2
        OUT  R6
        POP  R5
        NOT  R5
        IADD R4, R6, 0x23
        LDM  R5, 0xFFE7
        LDM  R3, 0x31
        STD  R3, 0xB(R4)
        CALL rs1
        PUSH R7
        STD  R2, 0x2B(R6)
        IADD R4, R0, 0x7A2A
        OUT  R6
        POP  R1
        IN   R1
        JZ   rn5
        MOV  R3, R5
rn5:
        CALL rs1
        SETC
        IN   R4
        LDM  R7, 0x4
rn6:
        IADD R1, R6, 0x18
        LDD  R4, 0xF(R1)
        PUSH R6
        NOT  R4
        POP  R1
        IADD R2, R6, 0x1D
        LDD  R1, 0x2(R2)
        INT  0
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        IN   R1
        SUB  R3, R7, R3
        LDD  R1, 0x1(R6)
        IADD R1, R6, 0x19
        LDM  R5, 0xFFE7
        LDM  R4, 0xFFDF
        STD  R1, 0x0(R1)
        LDM  R3, 0x18A5
        CALL rs1
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        JC   rn8
        SHL  R3, 0x7
        SHL  R4, 0xB
        CMP  R6, R3
rn8:
        NOT  R4
        JZ   rn9
        ADD  R2, R2, R7
        STD  R3, 0x3(R6)
        ADD  R1, R1, R1
rn9:
        LDD  R5, 0x3D(R6)
        INC  R5
        JZ   rn10
        LDD  R3, 0x36(R6)
        SHL  R2, 0x17
        SUB  R2, R6, R0
rn10:
        PUSH R5
        POP  R1
        PUSH R4
        STD  R1, 0xC(R6)
        OUT  R0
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
0xDA87AB4B
0xAC1F1FB8
0x14F019F9
0xF655186E
0x3B132DF6
0x2E691642
0x4BB08967
0x0D8DB972
0xB7BD0289
0x3E8F496A
0x36E5212B
0xF1D720DB
0x4B3B2173
0x496150B3
0xE79A6D80
0x7E932EA6
0x2F7CF78B
0x24CEA655
0x87484361
0xF4A7BB7F
0x44E19F0F
0xA9B0D3F7
0xC34F2FC5
0x64E5B51C
0x16203065
0xBD6A5AC5
0x5F808E37
0x96F662E7
0xAD59D419
0xE71CDBB5
0x4CDF07A0
0x5E6BFDE2
0x93B2C630
0x722C686C
0xA73935F7
0x6BF1683D
0x315B9AE3
0xB5CF2C37
0xD06C7A46
0xA924FCEB
0x47A24E36
0xF31D30DF
0xFB92DF3F
0x567A1263
0x4977B0A4
0x3B47DFF3
0xE541D2FA
0xA920F67C
0xDF699D64
0x1A80E19D
0xB49C38EF
0x4B6AB2DF
0xD5D23153
0x00147817
0x63251B22
0xBCFE159B
0x8771C343
0xFB712123
0x14BA4935
0x207157D5
0x32A3F764
0x7D8A882D
0x12EF4AFE
0x9B45BC2A
