; ==========================================================================
; Program 500: Random stress 70
; Family: random   variant: -
; IN.PORT = C82592B4
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=958  R2=2C  R3=197D677F  R4=58  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(8): F18AE2DB 900 900 958 2C 197D677F 58 0
;   instructions executed: 291
; ==========================================================================
; Random stress 70
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xCABF
        LDM  R2, 0x6862
        LDM  R3, 0x57CA
        LDM  R4, 0x5FC4
        LDM  R5, 0x5336
        SETC
        CALL rs1
        SHL  R3, 0x11
        NOT  R1
        AND  R4, R1, R7
        INC  R1
        LDD  R4, 0x0(R6)
        INC  R4
        LDD  R4, 0x15(R6)
        LDM  R7, 0x2
rn1:
        INT  0
        IADD R4, R6, 0x21
        STD  R2, 0x2(R4)
        AND  R4, R2, R1
        MOV  R1, R6
        IADD R7, R7, -0x1
        JZ   rn2
        JMP  rn1
rn2:
        STD  R1, 0x2A(R6)
        JC   rn3
        SUB  R5, R2, R7
        CMP  R4, R1
rn3:
        SWAP R2, R2
        CALL rs3
        CMP  R7, R5
        STD  R2, 0x20(R6)
        PUSH R6
        ADD  R5, R5, R4
        STD  R4, 0x2(R6)
        MOV  R2, R7
        POP  R2
        NOT  R2
        IADD R3, R6, 0xF
        LDM  R4, 0xFFAE
        LDM  R4, 0xFF9D
        STD  R1, 0xD(R3)
        IADD R3, R6, 0x10
        LDD  R2, 0x3(R3)
        INT  0
        MOV  R4, R4
        JMP  rn4
        SUB  R5, R3, R5
        SHL  R3, 0x1D
rn4:
        JMP  rn5
        ADD  R1, R0, R5
rn5:
        PUSH R7
        SETC
        POP  R5
        SUB  R3, R1, R4
        SETC
        IADD R1, R6, 0x1A
        LDD  R1, 0xE(R1)
        NOP
        PUSH R1
        SHL  R5, 0x8
        SWAP R3, R3
        POP  R1
        SUB  R3, R2, R3
        AND  R5, R4, R2
        JMP  rn6
        AND  R5, R5, R6
        SWAP R4, R2
rn6:
        INT  0
        PUSH R1
        OUT  R1
        POP  R4
        JZ   rn7
        SWAP R3, R3
        SUB  R1, R0, R1
rn7:
        JN   rn8
        LDD  R2, 0xC(R6)
rn8:
        LDD  R5, 0x23(R6)
        CALL rs3
        IADD R3, R6, 0x1F
        LDM  R2, 0x50
        STD  R7, 0xB(R3)
        SETC
        CALL rs2
        IN   R3
        CALL rs1
        CALL rs2
        SHL  R5, 0x12
        IADD R2, R6, 0x2D
        LDM  R5, 0xF
        LDM  R5, 0x26
        LDD  R4, 0xE(R2)
        JC   rn9
        STD  R2, 0x1E(R6)
        CMP  R5, R6
rn9:
        LDM  R7, 0x4
rn10:
        IADD R4, R6, 0x27
        LDM  R1, 0x5D
        LDD  R4, 0x7(R4)
        CALL rs3
        LDD  R2, 0x12(R6)
        ADD  R2, R2, R6
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        INC  R2
        IADD R3, R6, 0x7
        LDM  R2, 0x2
        LDM  R2, 0xFFD4
        LDD  R3, 0x3(R3)
        PUSH R3
        CMP  R3, R4
        POP  R2
        INC  R1
        ADD  R3, R3, R0
        SETC
        PUSH R6
        SUB  R5, R3, R5
        MOV  R4, R0
        POP  R5
        AND  R1, R0, R0
        SETC
        INT  1
        SUB  R5, R7, R5
        NOT  R2
        NOP
        SUB  R3, R2, R3
        LDM  R7, 0x2
rn12:
        LDD  R3, 0x16(R6)
        ADD  R4, R5, R1
        PUSH R0
        POP  R5
        PUSH R0
        POP  R1
        NOP
        NOP
        OUT  R6
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        IADD R1, R6, 0x1D
        LDM  R4, 0x58
        LDM  R2, 0x2C
        STD  R0, 0xF(R1)
        JN   rn14
        LDM  R1, 0x3EBB
        SUB  R5, R5, R5
rn14:
        ADD  R1, R6, R4
        SETC
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        MOV  R1, R7
        STD  R5, 0x13(R6)
        NOP
        LDD  R1, 0x25(R6)
        SWAP R3, R5
        RET
rs2:
        IADD R2, R6, 0x7
        LDM  R4, 0x4A
        LDD  R4, 0xE(R2)
        LDD  R4, 0x33(R6)
        RET
rs3:
        JMP  rn15
        IN   R1
        CMP  R0, R3
        LDD  R3, 0x3B(R6)
        STD  R2, 0x3(R6)
rn15:
        IADD R2, R6, 0xB
        LDD  R5, 0x3(R2)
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
0x73D6452D
0x93F0C097
0x57A911E2
0x5E07F6DF
0x9EE3487B
0xCE5B5D48
0x67B51897
0x29E8980F
0xF897889F
0x79E97179
0x8F2ADFE0
0x2A790A3F
0x11EA744D
0x4524BBE0
0x75B04949
0x5E2ABD21
0x9F0B576E
0x2B10D9A6
0xE622F0C4
0x220EEE6D
0xCB389BBC
0xA24FA8E4
0x197D677F
0xD6DC8CB7
0xADE67E1A
0xBACE1635
0x89C63430
0xE07391BB
0x29F0C762
0x39A9BEC8
0xDC7AA4E3
0xE82CB8D9
0x20F0E9B3
0xAF9D50BF
0x4E3685CA
0x5767B298
0x2B94DE1F
0x2439B12A
0x9D5A0601
0x7A4CA39A
0xF18AE2DB
0x6A72FF4F
0xC014A37B
0xB0890764
0xD30A76D8
0xB65A2D75
0xC1A27822
0x447C8508
0xB675ACBC
0xE804A472
0xCD30FE5F
0x6B142AE7
0xE13A843C
0xABF4186E
0xADC37C9A
0x7E592540
0xE3C50BCB
0x31421DF9
0xAA5C8185
0x3E4037D8
0x0B6568B1
0x854A04A1
0x3E4987C1
0xE4B90E5D
