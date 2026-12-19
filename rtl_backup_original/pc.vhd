library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity pc is
port(
    clk    : in  std_logic;
    pc_src : in  std_logic_vector(2 downto 0);
    mem_data : in  std_logic_vector(31 downto 0);
    branch_addr : in  std_logic_vector(31 downto 0);
    uncond_addr: in std_logic_vector(14 downto 0);
    pc_out : out std_logic_vector(31 downto 0)
);
end pc;

architecture rtl of pc is
    signal pc_reg : std_logic_vector(31 downto 0);
begin
    pc_out <= pc_reg;
    process(clk) begin
    if(rising_edge(clk)) then
    case(pc_src) is
        when "000" => pc_reg <= std_logic_vector(unsigned(pc_reg) + 1);
        when "001" => pc_reg <= branch_addr;
        when "010" => pc_reg <=  "00000000000000000" & uncond_addr ;
        when "011" => pc_reg <= mem_data;
        when others =>pc_reg <= pc_reg;

    end case;
    end if;
    end process;
end rtl;