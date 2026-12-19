library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity control_unit is
    Port (
        opcode : in STD_LOGIC_VECTOR(4 downto 0);
        interrupt_cycle : in STD_LOGIC;
        
        -- Control Signals
        HLT             : out STD_LOGIC;
        RTI             : out STD_LOGIC;
        RET             : out STD_LOGIC;
        INT             : out STD_LOGIC;
        CALL            : out STD_LOGIC;
        sp_ctrl         : out STD_LOGIC_VECTOR(1 downto 0);
        addr_select     : out STD_LOGIC_VECTOR(2 downto 0);
        wr_select       : out STD_LOGIC_VECTOR(1 downto 0);
        mem_wr_en       : out STD_LOGIC;
        reg_wr_en       : out STD_LOGIC;
        swap            : out STD_LOGIC;
        ccr_en          : out STD_LOGIC_VECTOR(2 downto 0);
        jmp_type        : out STD_LOGIC_VECTOR(1 downto 0);
        is_jmp          : out STD_LOGIC;
        wb_sel          : out STD_LOGIC_VECTOR(1 downto 0);
        output_en       : out STD_LOGIC;
        inc             : out STD_LOGIC;
        use_imm         : out STD_LOGIC;
        mem_read        : out STD_LOGIC;
        in_en           : out STD_LOGIC;
        CCR_src         : out STD_LOGIC
    );
end control_unit;

architecture cu of control_unit is
begin
    HLT             <= '1' when (opcode = "11111") else '0';
    RTI             <= '1' when (opcode = "10111") else '0';
    RET             <= '1' when (opcode = "10101") else '0';
    INT             <= '1' when (opcode = "10110") else '0';
    CALL            <= '1' when (opcode = "10100") else '0';
    sp_ctrl         <= "01" when (opcode = "11101" or opcode = "10101" or opcode = "10111") else
                    "10" when (opcode = "11110" or opcode = "10100" or (opcode = "10110" and interrupt_cycle = '0')) else
                    "00";
    addr_select     <= "000" when (opcode = "00010" or opcode = "00011") else
                   "010" when (opcode = "10110" and interrupt_cycle = '1') else
                   "101" when (opcode = "11110" or opcode = "11101" or opcode = "10100" or opcode = "10101" or opcode = "10111" or (opcode = "10110" and interrupt_cycle = '0')) else
                   "001";
    wr_select       <= "00" when (opcode = "10100") else
                    "11" when (opcode = "10110" and interrupt_cycle = '0') else
                    "10";
    mem_wr_en       <= '1' when (opcode = "11110" or opcode = "00011" or opcode = "10100" or (opcode = "10110" and interrupt_cycle = '0')) else
                    '0';
    reg_wr_en       <= '1' when (opcode = "11000" or opcode = "11001" or opcode = "11100" or opcode = "01100" or opcode = "01101" or opcode = "01000" or opcode = "01001" or opcode = "01010" or opcode = "00001" or opcode = "00101" or opcode = "00100" or opcode = "11101" or opcode = "00110" or opcode = "00010") else '0';
    swap            <= '1' when (opcode = "01101") else '0';

    -- Bit order: ccr_en(2) = C, ccr_en(1) = N, ccr_en(0) = Z
    ccr_en <= "100" when (opcode = "00111") else                                       -- SETC (C only)
              "011" when (opcode = "11000" or opcode = "01010") else                   -- NOT, AND (Z, N only)
              "111" when (opcode = "11001" or opcode = "01000" or opcode = "01001" or  -- INC, ADD, SUB
                      opcode = "00001" or opcode = "01110" or opcode = "00100" or      -- IADD, CMP, SHL
                      opcode = "00101" or opcode = "10111") else                       -- SHR, RTI (Z, N, C)
              "000";
    jmp_type <= "00" when (opcode = "10011") else
                "01" when (opcode = "10010") else
                "10" when (opcode = "10001") else
                "11";
    is_jmp          <= '1' when (opcode = "10011" or opcode = "10010" or opcode = "10001" or opcode = "10000") else '0';
    wb_sel          <= "00" when (opcode = "11101" or opcode = "00010") else
                    "01" when (opcode = "00110") else
                    "10";
    output_en       <= '1' when (opcode = "11010") else '0';
    inc             <= '1' when (opcode = "11001") else '0';
    use_imm         <= '1' when (opcode = "00010" or opcode = "00011"  or opcode = "00001" or opcode = "00101" or opcode = "00100" or opcode = "00110" or opcode = "10000" or opcode = "10001" or opcode = "10010" or opcode = "10011" or opcode = "10100") else '0';
    mem_read        <= '1' when (opcode = "11101" or opcode = "00010" or opcode = "10101" or (opcode = "10110" and interrupt_cycle = '1') or opcode = "10111") else '0';
    in_en           <= '1' when (opcode = "11100") else '0';
    CCR_src         <= '1' when (opcode = "10111") else '0';
end cu;