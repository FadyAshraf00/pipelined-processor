-- Self-checking testbench for rtl_backup_original/forwarding_unit.vhd
--
-- Pipeline: IF | DEC | EX1 | EX2 | MEM | WB   (ALU in EX1, memory read in MEM)
-- The instruction in EX1 consumes operands; the producers ahead of it are, from
-- youngest to oldest, in EX2, MEM and WB.
--
-- Selector encodings (taken from the RTL):
--   Rsrc1_selector : 000 register file, 001 MEM, 010 IN port, 011 WB, 100 EX2
--   Rsrc2_selector : 01  register file, 00  MEM, 10 WB,       11 EX2
--
-- Expected behaviour checked here (reference model `ref_model` below):
--   * The youngest producer wins: EX2 > MEM > WB.
--   * R0 is an ordinary register: a write to R0 is forwarded and a load into
--     R0 stalls like any other register.
--   * An IN instruction in EX1 (in_signal = '1') always takes the IN port on
--     Rsrc1, whatever its Rsrc1 field happens to match.
--   * Load-use: stall while a load (mem_to_reg) in EX1 or EX2 writes a register
--     the DEC instruction reads.
--   * Swap_Cycle2 = '1' (SWAP's second cycle): no stall, no Rsrc2 forwarding,
--     in_signal ignored; Rsrc1 is forwarded from MEM, else WB (never EX2).
--
-- ModelSim:  vcom rtl_backup_original/forwarding_unit.vhd tb/tb_forwarding_unit.vhd
--            vsim work.tb_forwarding_unit
--            run -all
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_forwarding_unit is
end entity tb_forwarding_unit;

architecture sim of tb_forwarding_unit is

    -- Rsrc1 selector values
    constant S1_REG : std_logic_vector(2 downto 0) := "000";
    constant S1_MEM : std_logic_vector(2 downto 0) := "001";
    constant S1_IN  : std_logic_vector(2 downto 0) := "010";
    constant S1_WB  : std_logic_vector(2 downto 0) := "011";
    constant S1_EX2 : std_logic_vector(2 downto 0) := "100";
    -- Rsrc2 selector values
    constant S2_REG : std_logic_vector(1 downto 0) := "01";
    constant S2_MEM : std_logic_vector(1 downto 0) := "00";
    constant S2_WB  : std_logic_vector(1 downto 0) := "10";
    constant S2_EX2 : std_logic_vector(1 downto 0) := "11";

    constant R0 : std_logic_vector(2 downto 0) := "000";
    constant R1 : std_logic_vector(2 downto 0) := "001";
    constant R2 : std_logic_vector(2 downto 0) := "010";
    constant R3 : std_logic_vector(2 downto 0) := "011";
    constant R4 : std_logic_vector(2 downto 0) := "100";
    constant R5 : std_logic_vector(2 downto 0) := "101";
    constant R6 : std_logic_vector(2 downto 0) := "110";
    constant R7 : std_logic_vector(2 downto 0) := "111";

    signal EX1_Rsrc1      : std_logic_vector(2 downto 0) := (others => '0');
    signal DEC_Rsrc1      : std_logic_vector(2 downto 0) := (others => '0');
    signal EX1_Rsrc2      : std_logic_vector(2 downto 0) := (others => '0');
    signal DEC_Rsrc2      : std_logic_vector(2 downto 0) := (others => '0');
    signal Rdst_addr_EX1  : std_logic_vector(2 downto 0) := (others => '0');
    signal Rdst_addr_EX2  : std_logic_vector(2 downto 0) := (others => '0');
    signal Rdst_addr_MEM  : std_logic_vector(2 downto 0) := (others => '0');
    signal Rdst_addr_WB   : std_logic_vector(2 downto 0) := (others => '0');
    signal mem_to_reg_EX1 : std_logic := '0';
    signal mem_to_reg_EX2 : std_logic := '0';
    signal EX2_write_reg  : std_logic := '0';
    signal MEM_write_reg  : std_logic := '0';
    signal WB_write_reg   : std_logic := '0';
    signal Swap_Cycle2    : std_logic := '0';
    signal in_signal      : std_logic := '0';

    signal Rsrc1_selector  : std_logic_vector(2 downto 0);
    signal Rsrc2_selector  : std_logic_vector(1 downto 0);
    signal Hazard_detected : std_logic;

    -- Printable form of a vector (VHDL-93 has no to_string)
    function to_str(v : std_logic_vector) return string is
        variable s : string(1 to v'length);
        variable k : positive := 1;
    begin
        for i in v'range loop
            s(k) := std_logic'image(v(i))(2);
            k := k + 1;
        end loop;
        return s;
    end function;

    function to_str(b : std_logic) return string is
    begin
        return std_logic'image(b)(2 to 2);
    end function;

    function to_slv3(n : natural) return std_logic_vector is
    begin
        return std_logic_vector(to_unsigned(n, 3));
    end function;

begin

    dut : entity work.forwarding_unit
        port map (
            EX1_Rsrc1       => EX1_Rsrc1,
            DEC_Rsrc1       => DEC_Rsrc1,
            EX1_Rsrc2       => EX1_Rsrc2,
            DEC_Rsrc2       => DEC_Rsrc2,
            Rdst_addr_EX1   => Rdst_addr_EX1,
            Rdst_addr_EX2   => Rdst_addr_EX2,
            Rdst_addr_MEM   => Rdst_addr_MEM,
            Rdst_addr_WB    => Rdst_addr_WB,
            mem_to_reg_EX1  => mem_to_reg_EX1,
            mem_to_reg_EX2  => mem_to_reg_EX2,
            EX2_write_reg   => EX2_write_reg,
            MEM_write_reg   => MEM_write_reg,
            WB_write_reg    => WB_write_reg,
            Swap_Cycle2     => Swap_Cycle2,
            in_signal       => in_signal,
            Rsrc1_selector  => Rsrc1_selector,
            Rsrc2_selector  => Rsrc2_selector,
            Hazard_detected => Hazard_detected
        );

    stimulus : process
        variable tests  : natural := 0;
        variable errors : natural := 0;

        -- Reference model of the intended behaviour (see header)
        procedure ref_model(
            variable s1 : out std_logic_vector(2 downto 0);
            variable s2 : out std_logic_vector(1 downto 0);
            variable hz : out std_logic) is
        begin
            if Swap_Cycle2 = '1' then
                -- SWAP's 2nd cycle: no stall, no Rsrc2 forwarding, IN ignored;
                -- Rsrc1 takes MEM, then WB (EX2 is never forwarded)
                s2 := S2_REG;
                hz := '0';
                if MEM_write_reg = '1' and Rdst_addr_MEM = EX1_Rsrc1 then
                    s1 := S1_MEM;
                elsif WB_write_reg = '1' and Rdst_addr_WB = EX1_Rsrc1 then
                    s1 := S1_WB;
                else
                    s1 := S1_REG;
                end if;
                return;
            end if;

            if (mem_to_reg_EX1 = '1' and
                (DEC_Rsrc1 = Rdst_addr_EX1 or DEC_Rsrc2 = Rdst_addr_EX1)) or
               (mem_to_reg_EX2 = '1' and
                (DEC_Rsrc1 = Rdst_addr_EX2 or DEC_Rsrc2 = Rdst_addr_EX2)) then
                hz := '1';
            else
                hz := '0';
            end if;

            if in_signal = '1' then
                s1 := S1_IN;
            elsif EX2_write_reg = '1' and Rdst_addr_EX2 = EX1_Rsrc1 then
                s1 := S1_EX2;
            elsif MEM_write_reg = '1' and Rdst_addr_MEM = EX1_Rsrc1 then
                s1 := S1_MEM;
            elsif WB_write_reg = '1' and Rdst_addr_WB = EX1_Rsrc1 then
                s1 := S1_WB;
            else
                s1 := S1_REG;
            end if;

            if EX2_write_reg = '1' and Rdst_addr_EX2 = EX1_Rsrc2 then
                s2 := S2_EX2;
            elsif MEM_write_reg = '1' and Rdst_addr_MEM = EX1_Rsrc2 then
                s2 := S2_MEM;
            elsif WB_write_reg = '1' and Rdst_addr_WB = EX1_Rsrc2 then
                s2 := S2_WB;
            else
                s2 := S2_REG;
            end if;
        end procedure;

        -- Quiet pipeline: nothing writes, all addresses different
        procedure idle is
        begin
            EX1_Rsrc1      <= R1;
            EX1_Rsrc2      <= R2;
            DEC_Rsrc1      <= R3;
            DEC_Rsrc2      <= R4;
            Rdst_addr_EX1  <= R5;
            Rdst_addr_EX2  <= R6;
            Rdst_addr_MEM  <= R7;
            Rdst_addr_WB   <= R0;
            mem_to_reg_EX1 <= '0';
            mem_to_reg_EX2 <= '0';
            EX2_write_reg  <= '0';
            MEM_write_reg  <= '0';
            WB_write_reg   <= '0';
            Swap_Cycle2    <= '0';
            in_signal      <= '0';
        end procedure;

        -- Settle the current inputs and compare with the given expectation
        procedure check(
            name   : string;
            exp_s1 : std_logic_vector(2 downto 0);
            exp_s2 : std_logic_vector(1 downto 0);
            exp_hz : std_logic) is
            variable m1 : std_logic_vector(2 downto 0);
            variable m2 : std_logic_vector(1 downto 0);
            variable mh : std_logic;
        begin
            wait for 10 ns;
            tests := tests + 1;

            -- Keep the directed expectations and the reference model in step
            ref_model(m1, m2, mh);
            assert m1 = exp_s1 and m2 = exp_s2 and mh = exp_hz
                report "TB INTERNAL: directed expectation disagrees with ref_model in '" & name & "'"
                severity failure;

            if Rsrc1_selector /= exp_s1 or Rsrc2_selector /= exp_s2 or Hazard_detected /= exp_hz then
                errors := errors + 1;
                report "FAIL " & name &
                       " | Rsrc1_sel exp " & to_str(exp_s1) & " got " & to_str(Rsrc1_selector) &
                       " | Rsrc2_sel exp " & to_str(exp_s2) & " got " & to_str(Rsrc2_selector) &
                       " | Hazard exp "    & to_str(exp_hz) & " got " & to_str(Hazard_detected)
                    severity error;
            else
                report "pass " & name severity note;
            end if;
        end procedure;

        -- Random test state
        variable seed1    : positive := 12345;
        variable seed2    : positive := 67890;
        variable r        : real;
        variable e1       : std_logic_vector(2 downto 0);
        variable e2       : std_logic_vector(1 downto 0);
        variable eh       : std_logic;
        variable rnd_errs : natural := 0;
        variable err_s1   : natural := 0;
        variable err_s2   : natural := 0;
        variable err_hz   : natural := 0;
        constant RND_N    : natural := 20000;

        impure function rand_reg return std_logic_vector is
        begin
            uniform(seed1, seed2, r);
            return to_slv3(integer(trunc(r * 8.0)) mod 8);
        end function;

        -- 1 with probability p
        impure function rand_bit(p : real) return std_logic is
        begin
            uniform(seed1, seed2, r);
            if r < p then
                return '1';
            else
                return '0';
            end if;
        end function;

    begin
        report "==== forwarding_unit: directed tests ====" severity note;

        ---------------------------------------------------------------- basics
        idle;
        check("idle: no forwarding, no hazard", S1_REG, S2_REG, '0');

        idle; EX2_write_reg <= '0'; Rdst_addr_EX2 <= R1;
              MEM_write_reg <= '0'; Rdst_addr_MEM <= R1;
              WB_write_reg  <= '0'; Rdst_addr_WB  <= R2;
        check("address match but no write enable", S1_REG, S2_REG, '0');

        ------------------------------------------------------- single sources
        idle; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R1;
        check("Rsrc1 <- EX2", S1_EX2, S2_REG, '0');

        idle; MEM_write_reg <= '1'; Rdst_addr_MEM <= R1;
        check("Rsrc1 <- MEM", S1_MEM, S2_REG, '0');

        idle; WB_write_reg <= '1'; Rdst_addr_WB <= R1;
        check("Rsrc1 <- WB", S1_WB, S2_REG, '0');

        idle; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R2;
        check("Rsrc2 <- EX2", S1_REG, S2_EX2, '0');

        idle; MEM_write_reg <= '1'; Rdst_addr_MEM <= R2;
        check("Rsrc2 <- MEM", S1_REG, S2_MEM, '0');

        idle; WB_write_reg <= '1'; Rdst_addr_WB <= R2;
        check("Rsrc2 <- WB", S1_REG, S2_WB, '0');

        ----------------------------------------------------- both operands
        idle; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R1;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R2;
        check("Rsrc1 <- EX2, Rsrc2 <- WB", S1_EX2, S2_WB, '0');

        idle; EX1_Rsrc1 <= R4; EX1_Rsrc2 <= R4;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R4;
        check("same register on both operands <- MEM", S1_MEM, S2_MEM, '0');

        -------------------------------------------------- priority (youngest)
        idle; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R1;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R1;
        check("priority Rsrc1: EX2 over MEM", S1_EX2, S2_REG, '0');

        idle; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R1;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R1;
        check("priority Rsrc1: EX2 over WB", S1_EX2, S2_REG, '0');

        idle; MEM_write_reg <= '1'; Rdst_addr_MEM <= R1;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R1;
        check("priority Rsrc1: MEM over WB", S1_MEM, S2_REG, '0');

        idle; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R1;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R1;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R1;
        check("priority Rsrc1: EX2 over MEM and WB", S1_EX2, S2_REG, '0');

        idle; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R2;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R2;
        check("priority Rsrc2: EX2 over MEM", S1_REG, S2_EX2, '0');

        idle; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R2;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R2;
        check("priority Rsrc2: EX2 over WB", S1_REG, S2_EX2, '0');

        idle; MEM_write_reg <= '1'; Rdst_addr_MEM <= R2;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R2;
        check("priority Rsrc2: MEM over WB", S1_REG, S2_MEM, '0');

        ---------------------------------------------------------------- R0
        idle; EX1_Rsrc1 <= R0; Rdst_addr_WB <= R7;
              EX2_write_reg <= '1'; Rdst_addr_EX2 <= R0;
        check("R0: EX2 write to R0 forwarded (Rsrc1)", S1_EX2, S2_REG, '0');

        idle; EX1_Rsrc2 <= R0; Rdst_addr_WB <= R7;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R0;
        check("R0: MEM write to R0 forwarded (Rsrc2)", S1_REG, S2_MEM, '0');

        idle; EX1_Rsrc1 <= R0; Rdst_addr_WB <= R0; WB_write_reg <= '1';
        check("R0: WB write to R0 forwarded (Rsrc1)", S1_WB, S2_REG, '0');

        idle; EX1_Rsrc1 <= R0; EX1_Rsrc2 <= R0;
              EX2_write_reg <= '1'; Rdst_addr_EX2 <= R0;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R0;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R0;
        check("R0: every stage writes R0, youngest (EX2) forwarded", S1_EX2, S2_EX2, '0');

        idle; EX1_Rsrc1 <= R0; in_signal <= '1';
              EX2_write_reg <= '1'; Rdst_addr_EX2 <= R0;
        check("R0: IN with Rsrc1 field R0 still takes IN port", S1_IN, S2_REG, '0');

        ------------------------------------------------------- IN instruction
        idle; in_signal <= '1';
        check("IN: Rsrc1 <- IN port", S1_IN, S2_REG, '0');

        idle; in_signal <= '1';
              EX2_write_reg <= '1'; Rdst_addr_EX2 <= R1;
        check("IN beats EX2 match on Rsrc1", S1_IN, S2_REG, '0');

        idle; in_signal <= '1';
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R1;
        check("IN beats MEM match on Rsrc1", S1_IN, S2_REG, '0');

        idle; in_signal <= '1';
              WB_write_reg <= '1'; Rdst_addr_WB <= R1;
        check("IN beats WB match on Rsrc1", S1_IN, S2_REG, '0');

        idle; in_signal <= '1';
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R2;
        check("IN does not affect Rsrc2 forwarding", S1_IN, S2_MEM, '0');

        -------------------------------------------------------- load-use
        idle; mem_to_reg_EX1 <= '1'; Rdst_addr_EX1 <= R3;
        check("load in EX1 -> DEC Rsrc1: stall", S1_REG, S2_REG, '1');

        idle; mem_to_reg_EX1 <= '1'; Rdst_addr_EX1 <= R4;
        check("load in EX1 -> DEC Rsrc2: stall", S1_REG, S2_REG, '1');

        idle; mem_to_reg_EX2 <= '1'; Rdst_addr_EX2 <= R3;
        check("load in EX2 -> DEC Rsrc1: stall", S1_REG, S2_REG, '1');

        idle; mem_to_reg_EX2 <= '1'; Rdst_addr_EX2 <= R4;
        check("load in EX2 -> DEC Rsrc2: stall", S1_REG, S2_REG, '1');

        idle; mem_to_reg_EX1 <= '1'; mem_to_reg_EX2 <= '1';
        check("loads in EX1/EX2 to other regs: no stall", S1_REG, S2_REG, '0');

        idle; mem_to_reg_EX1 <= '0'; Rdst_addr_EX1 <= R3;
              mem_to_reg_EX2 <= '0'; Rdst_addr_EX2 <= R4;
        check("non-load producers in EX1/EX2: no stall", S1_REG, S2_REG, '0');

        idle; DEC_Rsrc1 <= R0; Rdst_addr_WB <= R7;
              mem_to_reg_EX1 <= '1'; Rdst_addr_EX1 <= R0;
        check("R0: load to R0 in EX1 -> stall", S1_REG, S2_REG, '1');

        idle; DEC_Rsrc2 <= R0; Rdst_addr_WB <= R7;
              mem_to_reg_EX2 <= '1'; Rdst_addr_EX2 <= R0;
        check("R0: load to R0 in EX2 -> stall", S1_REG, S2_REG, '1');

        idle; mem_to_reg_EX2 <= '1'; EX2_write_reg <= '1'; Rdst_addr_EX2 <= R3;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R1;
        check("stall and forwarding together", S1_MEM, S2_REG, '1');

        -------------------------------------------------------- SWAP cycle 2
        idle; Swap_Cycle2 <= '1';
              EX2_write_reg <= '1'; Rdst_addr_EX2 <= R1;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R2;
              mem_to_reg_EX1 <= '1'; Rdst_addr_EX1 <= R3;
        check("Swap_Cycle2: no EX2 forwarding, no stall", S1_REG, S2_REG, '0');

        idle; Swap_Cycle2 <= '1'; in_signal <= '1';
        check("Swap_Cycle2 overrides in_signal", S1_REG, S2_REG, '0');

        idle; Swap_Cycle2 <= '1';
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R1;
        check("Swap_Cycle2: Rsrc1 <- MEM", S1_MEM, S2_REG, '0');

        idle; Swap_Cycle2 <= '1'; Rdst_addr_MEM <= R7;
              WB_write_reg <= '1'; Rdst_addr_WB <= R1;
        check("Swap_Cycle2: Rsrc1 <- WB", S1_WB, S2_REG, '0');

        idle; Swap_Cycle2 <= '1';
              EX2_write_reg <= '1'; Rdst_addr_EX2 <= R1;
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R1;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R1;
        check("Swap_Cycle2: Rsrc1 MEM over WB, EX2 skipped", S1_MEM, S2_REG, '0');

        idle; Swap_Cycle2 <= '1';
              MEM_write_reg <= '1'; Rdst_addr_MEM <= R2;
              WB_write_reg  <= '1'; Rdst_addr_WB  <= R2;
        check("Swap_Cycle2: no Rsrc2 forwarding", S1_REG, S2_REG, '0');

        ---------------------------------------------------- random vs model
        report "==== forwarding_unit: " & integer'image(RND_N) &
               " random vectors against reference model ====" severity note;
        for i in 1 to RND_N loop
            EX1_Rsrc1      <= rand_reg;
            EX1_Rsrc2      <= rand_reg;
            DEC_Rsrc1      <= rand_reg;
            DEC_Rsrc2      <= rand_reg;
            Rdst_addr_EX1  <= rand_reg;
            Rdst_addr_EX2  <= rand_reg;
            Rdst_addr_MEM  <= rand_reg;
            Rdst_addr_WB   <= rand_reg;
            mem_to_reg_EX1 <= rand_bit(0.3);
            mem_to_reg_EX2 <= rand_bit(0.3);
            EX2_write_reg  <= rand_bit(0.6);
            MEM_write_reg  <= rand_bit(0.6);
            WB_write_reg   <= rand_bit(0.6);
            Swap_Cycle2    <= rand_bit(0.1);
            in_signal      <= rand_bit(0.15);
            wait for 10 ns;
            tests := tests + 1;

            ref_model(e1, e2, eh);
            if Rsrc1_selector /= e1 then err_s1 := err_s1 + 1; end if;
            if Rsrc2_selector /= e2 then err_s2 := err_s2 + 1; end if;
            if Hazard_detected /= eh then err_hz := err_hz + 1; end if;

            if Rsrc1_selector /= e1 or Rsrc2_selector /= e2 or Hazard_detected /= eh then
                rnd_errs := rnd_errs + 1;
                errors   := errors + 1;
                if rnd_errs <= 10 then
                    report "FAIL random #" & integer'image(i) &
                           " EX1_Rsrc1=" & to_str(EX1_Rsrc1) & " EX1_Rsrc2=" & to_str(EX1_Rsrc2) &
                           " DEC_Rsrc1=" & to_str(DEC_Rsrc1) & " DEC_Rsrc2=" & to_str(DEC_Rsrc2) &
                           " Rd EX1/EX2/MEM/WB=" & to_str(Rdst_addr_EX1) & "/" & to_str(Rdst_addr_EX2) &
                           "/" & to_str(Rdst_addr_MEM) & "/" & to_str(Rdst_addr_WB) &
                           " m2r EX1/EX2=" & to_str(mem_to_reg_EX1) & to_str(mem_to_reg_EX2) &
                           " wr EX2/MEM/WB=" & to_str(EX2_write_reg) & to_str(MEM_write_reg) & to_str(WB_write_reg) &
                           " swap2=" & to_str(Swap_Cycle2) & " in=" & to_str(in_signal) &
                           " | exp " & to_str(e1) & "/" & to_str(e2) & "/" & to_str(eh) &
                           " got " & to_str(Rsrc1_selector) & "/" & to_str(Rsrc2_selector) &
                           "/" & to_str(Hazard_detected)
                        severity error;
                end if;
            end if;
        end loop;
        report "random mismatches: " & integer'image(rnd_errs) & " of " & integer'image(RND_N) &
               " (Rsrc1_sel " & integer'image(err_s1) & ", Rsrc2_sel " & integer'image(err_s2) &
               ", Hazard " & integer'image(err_hz) & ")" severity note;

        ------------------------------------------------------------- summary
        if errors = 0 then
            report "==== forwarding_unit: ALL " & integer'image(tests) & " CHECKS PASSED ====" severity note;
        else
            report "==== forwarding_unit: " & integer'image(errors) & " of " & integer'image(tests) &
                   " CHECKS FAILED ====" severity error;
        end if;
        wait;
    end process;

end architecture sim;
