-- Testbench for the regression suite (driven by run_suite.py).
--   hw_at  : cycle after reset at which INTR.IN is pulsed for one cycle
--            (0 = none); set per run with "force -deposit"
--   in_val : IN.PORT value; set per run with "force -deposit"
--   outlog : every value written to OUT.PORT, in order; outcnt = how many
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_suite is
    generic (DYN : boolean := false);
end entity;

architecture sim of tb_suite is
    signal clk      : std_logic := '0';
    signal reset    : std_logic := '1';
    signal intr     : std_logic := '0';
    signal in_val   : std_logic_vector(31 downto 0) := (others => '0');
    signal hw_at    : integer := 0;
    signal out_port : std_logic_vector(31 downto 0);

    type log_t is array (0 to 255) of std_logic_vector(31 downto 0);
    signal outlog : log_t := (others => (others => '0'));
    signal outcnt : integer := 0;
begin
    clk <= not clk after 5 ns;

    dut : entity work.processor
        generic map (DYNAMIC_PREDICTION => DYN)
        port map (clk => clk, reset => reset, interrupt => intr,
                  in_port => in_val, out_port => out_port);

    stim : process
    begin
        reset <= '1';
        wait until rising_edge(clk);
        wait until rising_edge(clk);
        wait for 1 ns;
        reset <= '0';
        if hw_at > 0 then
            for i in 1 to hw_at loop
                wait until rising_edge(clk);
            end loop;
            wait for 1 ns;
            intr <= '1';
            wait until rising_edge(clk);
            wait for 1 ns;
            intr <= '0';
        end if;
        wait;
    end process;

    -- Record each OUT: the value written into OUT.PORT on this edge
    outlogger : process (clk)
        alias out_en  is << signal .tb_suite.dut.w_output_en : std_logic >>;
        alias wb_data is << signal .tb_suite.dut.wb_data : std_logic_vector(31 downto 0) >>;
    begin
        if rising_edge(clk) then
            if reset = '0' and out_en = '1' and outcnt < 256 then
                outlog(outcnt) <= wb_data;
                outcnt <= outcnt + 1;
            end if;
        end if;
    end process;
end architecture;
