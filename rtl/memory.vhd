library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity memory is
    port (
        clk    : in  std_logic;
        we     : in  std_logic;
        addr   : in  std_logic_vector(11 downto 0);
        w_data : in  std_logic_vector(31 downto 0);
        r_data : out std_logic_vector(31 downto 0)
    );
end entity memory;

architecture rtl of memory is
    type ram_t is array (0 to 4095) of std_logic_vector(31 downto 0);
    signal ram : ram_t := (others => (others => '0'));

    attribute ramstyle : string;
    attribute ramstyle of ram : signal is "M10K";
begin
    -- Write port on rising edge
    process(clk)
    begin
        if rising_edge(clk) then
            if we = '1' then
                ram(to_integer(unsigned(addr))) <= w_data;
            end if;
        end if;
    end process;

    -- Read port on falling edge
    process(clk)
    begin
        if falling_edge(clk) then
            r_data <= ram(to_integer(unsigned(addr)));
        end if;
    end process;
end architecture rtl;