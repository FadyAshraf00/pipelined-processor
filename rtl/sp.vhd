library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sp is
    port
    (
        clk : in std_logic;
        sp_src : in std_logic_vector(1 downto 0);
        sp_out : out std_logic_vector(31 downto 0)
    );
end sp;

architecture rtl of sp is
    signal sp_reg : std_logic_vector(31 downto 0);
begin
process(clk)
    begin
        if rising_edge(clk) then
            case sp_src is
                when "00" => sp_reg <= sp_reg;
                when "01" => sp_reg <= std_logic_vector(unsigned(sp_reg) + 1);
                when "10" => sp_reg <= std_logic_vector(unsigned(sp_reg) - 1);
                when others => sp_reg <= std_logic_vector(to_unsigned(4095, 32));
            end case;
        end if;
    end process;

    sp_out <= sp_reg;
end architecture rtl;   
