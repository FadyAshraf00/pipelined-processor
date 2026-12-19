; ==========================================================================
; Program 459: Random stress 29
; Family: random   variant: -
; IN.PORT = 740FADF3
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=884B0FAB  R2=82EA4500  R3=FFFFF6FC  R4=5C0D  R5=913  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): 3FF 0 884B0FAB 82EA4500 FFFFF6FC 5C0D 913
;   instructions executed: 156
; ==========================================================================
; Random stress 29
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x86BA
        LDM  R2, 0x44FF
        LDM  R3, 0xACA9
        LDM  R4, 0x57D4
        LDM  R5, 0x4128
        SHR  R3, 0x16
        SUB  R1, R0, R1
        MOV  R5, R3
        IADD R4, R6, 0x18
        LDM  R5, 0x17
        LDM  R2, 0xFFE6
        LDD  R5, 0x5(R4)
        SWAP R3, R2
        PUSH R2
        LDD  R3, 0xA(R6)
        POP  R3
        JN   rn1
        SUB  R5, R5, R5
        NOP
        ADD  R1, R5, R0
rn1:
        OUT  R3
        CALL rs1
        SUB  R5, R4, R5
        LDD  R1, 0x22(R6)
        SHL  R4, 0x18
        LDM  R2, 0xA76
        CALL rs1
        CALL rs1
        CMP  R3, R7
        IADD R5, R6, 0x14
        LDM  R2, 0x35
        STD  R3, 0xA(R5)
        LDM  R1, 0xC941
        OUT  R7
        NOP
        PUSH R1
        SHL  R1, 0x16
        LDM  R1, 0x74D0
        POP  R4
        JZ   rn2
        MOV  R1, R5
        LDD  R4, 0x2D(R6)
        SHR  R3, 0x18
rn2:
        INC  R1
        NOP
        NOP
        NOP
        ADD  R5, R2, R4
        MOV  R5, R7
        IADD R3, R6, 0x5
        LDM  R5, 0x18
        STD  R5, 0x1(R3)
        IADD R3, R6, 0x1
        LDM  R1, 0x58
        LDD  R5, 0x5(R3)
        JMP  rn3
        SHR  R4, 0xB
        SHL  R1, 0x8
rn3:
        CALL rs1
        ADD  R1, R1, R1
        PUSH R5
        STD  R3, 0x18(R6)
        SETC
        POP  R5
        IADD R1, R4, 0xF458
        CMP  R3, R5
        CALL rs1
        ADD  R4, R4, R6
        MOV  R2, R7
        JZ   rn4
        LDD  R1, 0x1(R6)
rn4:
        IADD R3, R6, 0x19
        LDD  R3, 0x1(R3)
        IADD R3, R6, 0x12
        STD  R2, 0x4(R3)
        MOV  R5, R1
        IADD R3, R6, 0x1F
        LDD  R2, 0x9(R3)
        PUSH R1
        LDD  R3, 0x19(R6)
        IADD R5, R4, 0xA177
        POP  R5
        SUB  R4, R4, R5
        CALL rs1
        IN   R2
        IADD R5, R6, 0x13
        LDM  R2, 0xFFEB
        LDM  R4, 0x6
        LDD  R2, 0x9(R5)
        LDD  R1, 0x29(R6)
        IADD R4, R7, 0x5C0D
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        IADD R3, R6, 0x3
        STD  R3, 0x7(R3)
        NOT  R3
        IADD R1, R6, 0x2C
        STD  R2, 0xB(R1)
        JZ   rn5
        SETC
        SUB  R1, R6, R6
rn5:
        IN   R5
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
0x811A7107
0xBB346BA0
0x6D3FF740
0x39C1C58A
0xCB982B87
0x233009C9
0xFDC93ECF
0x5FDD4102
0xDD6DDC53
0x30435B50
0xB74B6A51
0xD46C65E1
0xB5A7CF08
0xFC1C2B47
0x2B6B3DCB
0xF2DF4060
0xDDDA6B5E
0xF98406AC
0x983F6F7C
0xA521AEC8
0x7EADF5B5
0x7C793F30
0x45D93A9F
0x0A5D2FC1
0xC36286D7
0x5084B029
0x0EF3821F
0xB50F5E05
0x82EA4500
0x729056C1
0xA432B383
0xAF56E36C
0x5EFE6371
0x4A28F707
0xC638226E
0x7BD00D75
0x3C582D7D
0xFB05896E
0x0B52B8A4
0xB6386E0A
0xB9D6CF53
0x884B0FAB
0xA44487E9
0xA46F87D8
0xC7C279AE
0x98124C63
0x0ECF3C96
0x8D835FC1
0xACAFFEFC
0x9A8AB432
0x9C9B71E4
0x119CA135
0x40043055
0x39EED6E9
0x06A2C548
0xD6C16CDC
0x3F28EEA1
0x5111274D
0xED3D26EA
0x21A7275B
0x4841D89C
0x10843F5D
0x18AF7676
0x51251373
