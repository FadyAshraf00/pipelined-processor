library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity IF_ID is
    port (
        clk : in std_logic;
        flush : in std_logic;
        stall : in std_logic;
        pc_in : in std_logic_vector(31 downto 0);
        pc_out : out std_logic_vector(31 downto 0);
        instruction_in : in std_logic_vector(31 downto 0);
        instruction_out : out std_logic_vector(31 downto 0)
    );
end entity IF_ID;

architecture rtl of IF_ID is

begin
    process(clk)
    begin
        if rising_edge(clk) then
            if flush = '1' then
                pc_out <= (others => '0');
                instruction_out <= (others => '0');
            elsif stall = '0' then
                pc_out <= pc_in;
                instruction_out <= instruction_in;
            end if;
        end if;
    end process;
end architecture rtl;