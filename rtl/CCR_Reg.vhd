library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity CCR_Reg is
    port (
        clk   : in std_logic;
        reset : in std_logic;
        CCR_en : in STD_LOGIC_VECTOR(2 downto 0);
        CCR_src : in std_logic;
        Alu_flags : in STD_LOGIC_VECTOR(2 downto 0);
        Reserved_flags : in STD_LOGIC_VECTOR(2 downto 0);
        CCR_flags : out STD_LOGIC_VECTOR(2 downto 0)
        
    );
end entity;

architecture Behavioural of CCR_Reg is

begin

    process (clk, reset)
    begin
        if reset = '1' then
            CCR_flags <= (others => '0');
        elsif rising_edge(clk) then

            if CCR_en(0) = '1' or CCR_en(1) = '1' or CCR_en(2) = '1' then 
                if CCR_src = '1' then  
                    CCR_flags <= Reserved_flags;
                end if;
            end if;

            if CCR_en(0) = '1' then
                if CCR_src = '0' then
                    CCR_flags(0) <= Alu_flags(0);
                end if;
            end if;

            if CCR_en(1) = '1' then
                if CCR_src = '0' then
                    CCR_flags(1) <= Alu_flags(1);
                end if;
            end if;

            if CCR_en(2) = '1' then
                if CCR_src = '0' then
                    CCR_flags(2) <= Alu_flags(2);
                end if;
            end if;

        end if;
    end process;

end architecture;
