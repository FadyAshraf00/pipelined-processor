library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity forwarding_unit is
    Port (
        -- Source addresses
        EX1_Rsrc1 : in std_logic_vector(2 downto 0);
        DEC_Rsrc1 : in std_logic_vector(2 downto 0);
        EX1_Rsrc2 : in std_logic_vector(2 downto 0);
        DEC_Rsrc2 : in std_logic_vector(2 downto 0);
        -- Destination addresses
        Rdst_addr_EX1 : in std_logic_vector(2 downto 0);
        Rdst_addr_EX2 : in std_logic_vector(2 downto 0);
        Rdst_addr_MEM : in std_logic_vector(2 downto 0);
        Rdst_addr_WB  : in std_logic_vector(2 downto 0);
        -- Control signals
        mem_to_reg_EX1 : in std_logic;
        mem_to_reg_EX2 : in std_logic;
        EX2_write_reg  : in std_logic;
        MEM_write_reg  : in std_logic;
        WB_write_reg   : in std_logic;
        Swap_Cycle2    : in std_logic;
        in_signal      : in std_logic;
        -- Forwarding signals
        Rsrc1_selector  : out std_logic_vector(2 downto 0);
        Rsrc2_selector  : out std_logic_vector(1 downto 0);
        Hazard_detected : out std_logic
    );
end forwarding_unit;

architecture fu of forwarding_unit is
begin
    process(EX1_Rsrc1, DEC_Rsrc1, EX1_Rsrc2, DEC_Rsrc2,
            Rdst_addr_EX1, Rdst_addr_EX2, Rdst_addr_MEM, Rdst_addr_WB,
            mem_to_reg_EX1, mem_to_reg_EX2, EX2_write_reg, MEM_write_reg,
            WB_write_reg, Swap_Cycle2, in_signal)
    begin
        if (Swap_Cycle2 = '0') then
            -- Hazard detection
            if ((((DEC_Rsrc1 = Rdst_addr_EX1) or (DEC_Rsrc2 = Rdst_addr_EX1)) and (mem_to_reg_EX1 = '1')) or
                (((DEC_Rsrc1 = Rdst_addr_EX2) or (DEC_Rsrc2 = Rdst_addr_EX2)) and (mem_to_reg_EX2 = '1'))) then
                Hazard_detected <= '1';
            else
                Hazard_detected <= '0';
            end if;

            -- Rsrc1 forwarding selector
            if (in_signal = '1') then
                Rsrc1_selector <= "010";
            elsif ((EX2_write_reg = '1') and (Rdst_addr_EX2 = EX1_Rsrc1)) then
                Rsrc1_selector <= "100";
            elsif ((MEM_write_reg = '1') and (Rdst_addr_MEM = EX1_Rsrc1)) then
                Rsrc1_selector <= "001";
            elsif ((WB_write_reg = '1') and (Rdst_addr_WB = EX1_Rsrc1)) then
                Rsrc1_selector <= "011";
            else
                Rsrc1_selector <= "000";
            end if;

            -- Rsrc2 forwarding selector
            if ((EX2_write_reg = '1') and (Rdst_addr_EX2 = EX1_Rsrc2)) then
                Rsrc2_selector <= "11";
            elsif ((MEM_write_reg = '1') and (Rdst_addr_MEM = EX1_Rsrc2)) then
                Rsrc2_selector <= "00";
            elsif ((WB_write_reg = '1') and (Rdst_addr_WB = EX1_Rsrc2)) then
                Rsrc2_selector <= "10";
            else
                Rsrc2_selector <= "01";
            end if;
        else
            Rsrc2_selector  <= "01";
            Hazard_detected <='0';
            if ((MEM_write_reg = '1') and (Rdst_addr_MEM = EX1_Rsrc1)) then
                Rsrc1_selector <= "001";
            elsif ((WB_write_reg = '1') and (Rdst_addr_WB = EX1_Rsrc1)) then
                Rsrc1_selector <= "011";
            else
                Rsrc1_selector <= "000";
            end if;
        end if;
    end process;
end fu;