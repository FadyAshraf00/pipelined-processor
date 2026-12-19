library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity reg_file is
    port (
        clk     : in  std_logic;
        rst     : in  std_logic;
        we      : in  std_logic;
        w_addr  : in  std_logic_vector(2 downto 0);
        w_data  : in  std_logic_vector(31 downto 0);
        r_addr1 : in  std_logic_vector(2 downto 0);
        r_addr2 : in  std_logic_vector(2 downto 0);
        r_data1 : out std_logic_vector(31 downto 0);
        r_data2 : out std_logic_vector(31 downto 0)
    );
end entity reg_file;

architecture rtl of reg_file is
    type reg_array_t is array (0 to 7) of std_logic_vector(31 downto 0);
    signal regs : reg_array_t := (others => (others => '0'));
begin
    -- Write on falling edge (middle of the WB cycle), so decode sees the
    -- new value in the same cycle (read below is combinational).
    process(clk, rst)
    begin
        if rst = '1' then
            regs <= (others => (others => '0'));
        elsif falling_edge(clk) then
            if we = '1' then
                regs(to_integer(unsigned(w_addr))) <= w_data;
            end if;
        end if;
    end process;

    -- Combinational read
    r_data1 <= regs(to_integer(unsigned(r_addr1)));
    r_data2 <= regs(to_integer(unsigned(r_addr2)));
end architecture rtl;