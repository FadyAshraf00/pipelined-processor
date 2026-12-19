-- Testbench for the processor.
-- Generics (set from run.do with -g):
--   DYNAMIC   : build with dynamic branch prediction
--   IN_VALUE  : value driven on IN.PORT for the whole run
--   INT_CYCLE : raise INTR.IN for one cycle this many cycles after reset
--               (0 = no hardware interrupt)
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_processor is
    generic (
        DYNAMIC   : boolean := false;
        IN_VALUE  : integer := 0;
        INT_CYCLE : integer := 0
    );
end entity;

architecture sim of tb_processor is
    constant CLK_PERIOD : time := 10 ns;

    signal clk       : std_logic := '0';
    signal reset     : std_logic := '1';
    signal interrupt : std_logic := '0';
    signal in_port   : std_logic_vector(31 downto 0);
    signal out_port  : std_logic_vector(31 downto 0);
begin
    clk     <= not clk after CLK_PERIOD / 2;
    in_port <= std_logic_vector(to_signed(IN_VALUE, 32));

    dut : entity work.processor
        generic map (DYNAMIC_PREDICTION => DYNAMIC)
        port map (
            clk       => clk,
            reset     => reset,
            interrupt => interrupt,
            in_port   => in_port,
            out_port  => out_port
        );

    stimulus : process
    begin
        -- Hold reset for two rising edges, then release it just AFTER a
        -- rising edge (before the next falling edge, when memory is read).
        -- Releasing it between a falling and a rising edge loses the first
        -- instruction.
        reset <= '1';
        wait until rising_edge(clk);
        wait until rising_edge(clk);
        wait for 1 ns;
        reset <= '0';

        if INT_CYCLE > 0 then
            for i in 1 to INT_CYCLE loop
                wait until rising_edge(clk);
            end loop;
            wait for 1 ns;
            interrupt <= '1';
            wait until rising_edge(clk);
            wait for 1 ns;
            interrupt <= '0';
        end if;
        wait;
    end process;
end architecture;
