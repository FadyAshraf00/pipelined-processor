-- Self-checking testbench for rtl/Alu.vhd
--
-- Sel : 000 MOV, 001 ADD, 010 SUB, 011 AND, 100 SHL, 101 SHR, 110 NOT, 111 unused
-- CCR : bit 0 = Z, bit 1 = N, bit 2 = C  (written below as "CNZ")
--
-- ModelSim:  vcom rtl/Alu.vhd tb/tb_Alu.vhd
--            vsim work.tb_Alu
--            run -all
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_Alu is
end entity tb_Alu;

architecture sim of tb_Alu is

    constant OP_MOV : std_logic_vector(2 downto 0) := "000";
    constant OP_ADD : std_logic_vector(2 downto 0) := "001";
    constant OP_SUB : std_logic_vector(2 downto 0) := "010";
    constant OP_AND : std_logic_vector(2 downto 0) := "011";
    constant OP_SHL : std_logic_vector(2 downto 0) := "100";
    constant OP_SHR : std_logic_vector(2 downto 0) := "101";
    constant OP_NOT : std_logic_vector(2 downto 0) := "110";

    signal Src_1     : std_logic_vector(31 downto 0) := (others => '0');
    signal Src_2     : std_logic_vector(31 downto 0) := (others => '0');
    signal Sel       : std_logic_vector(2 downto 0)  := OP_MOV;
    signal Outpot    : std_logic_vector(31 downto 0);
    signal CCR_flags : std_logic_vector(2 downto 0);

    -- Printable form of a vector (VHDL-93 has no to_hstring)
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

begin

    dut : entity work.Alu
        port map (
            Src_1     => Src_1,
            Src_2     => Src_2,
            Sel       => Sel,
            Outpot    => Outpot,
            CCR_flags => CCR_flags
        );

    stimulus : process
        variable tests  : natural := 0;
        variable errors : natural := 0;

        -- Apply one vector and compare result and flags
        procedure check(
            constant name  : in string;
            constant op    : in std_logic_vector(2 downto 0);
            constant a, b  : in std_logic_vector(31 downto 0);
            constant exp   : in std_logic_vector(31 downto 0);
            constant flags : in std_logic_vector(2 downto 0)) is
        begin
            Sel   <= op;
            Src_1 <= a;
            Src_2 <= b;
            wait for 10 ns;
            tests := tests + 1;
            if Outpot /= exp or CCR_flags /= flags then
                errors := errors + 1;
                report name & " FAILED: a=" & to_str(a) & " b=" & to_str(b) &
                       " | got " & to_str(Outpot) & " CNZ=" & to_str(CCR_flags) &
                       " | expected " & to_str(exp) & " CNZ=" & to_str(flags)
                    severity error;
            end if;
        end procedure;

        -- Same, with Z and N derived from the expected result
        procedure check_c(
            constant name : in string;
            constant op   : in std_logic_vector(2 downto 0);
            constant a, b : in std_logic_vector(31 downto 0);
            constant exp  : in std_logic_vector(31 downto 0);
            constant c    : in std_logic) is
            variable z : std_logic := '0';
        begin
            if exp = x"00000000" then
                z := '1';
            end if;
            check(name, op, a, b, exp, c & exp(31) & z);
        end procedure;

        -- Reference adder: bit-by-bit ripple carry, independent of numeric_std "+"
        procedure ripple_add(
            constant a, b : in  std_logic_vector(31 downto 0);
            constant cin  : in  std_logic;
            variable sum  : out std_logic_vector(31 downto 0);
            variable cout : out std_logic) is
            variable c : std_logic := cin;
        begin
            for i in 0 to 31 loop
                sum(i) := a(i) xor b(i) xor c;
                c := (a(i) and b(i)) or (c and (a(i) xor b(i)));
            end loop;
            cout := c;
        end procedure;

        type vec_array is array (natural range <>) of std_logic_vector(31 downto 0);
        constant PATTERNS : vec_array(0 to 5) := (
            x"00000000", x"FFFFFFFF", x"80000001",
            x"7FFFFFFE", x"A5A5A5A5", x"12345678");

        variable seed1, seed2 : positive := 301;
        variable a, b, exp    : std_logic_vector(31 downto 0);
        variable c            : std_logic;

        procedure random_word(variable w : out std_logic_vector(31 downto 0)) is
            variable r : real;
        begin
            for i in 0 to 31 loop
                uniform(seed1, seed2, r);
                if r < 0.5 then
                    w(i) := '0';
                else
                    w(i) := '1';
                end if;
            end loop;
        end procedure;
    begin

        ----------------------------------------------------------------
        -- 1) Directed corner cases                                 CNZ
        ----------------------------------------------------------------
        check("MOV value",       OP_MOV, x"12345678", x"FFFFFFFF", x"12345678", "000");
        check("MOV zero",        OP_MOV, x"00000000", x"FFFFFFFF", x"00000000", "001");
        check("MOV negative",    OP_MOV, x"80000000", x"00000000", x"80000000", "010");

        check("ADD simple",      OP_ADD, x"00000005", x"00000003", x"00000008", "000");
        check("ADD zero",        OP_ADD, x"00000000", x"00000000", x"00000000", "001");
        check("ADD wrap",        OP_ADD, x"FFFFFFFF", x"00000001", x"00000000", "101");
        check("ADD sign flip",   OP_ADD, x"7FFFFFFF", x"00000001", x"80000000", "010");
        check("ADD min+min",     OP_ADD, x"80000000", x"80000000", x"00000000", "101");
        check("ADD max+max",     OP_ADD, x"FFFFFFFF", x"FFFFFFFF", x"FFFFFFFE", "110");

        -- For SUB (and CMP) the carry flag is the borrow: 1 when a < b unsigned
        check("SUB simple",      OP_SUB, x"0000000A", x"00000003", x"00000007", "000");
        check("SUB equal",       OP_SUB, x"00000005", x"00000005", x"00000000", "001");
        check("SUB borrow",      OP_SUB, x"00000003", x"00000005", x"FFFFFFFE", "110");
        check("SUB 0-1",         OP_SUB, x"00000000", x"00000001", x"FFFFFFFF", "110");
        check("SUB min-1",       OP_SUB, x"80000000", x"00000001", x"7FFFFFFF", "000");
        check("SUB max-(-1)",    OP_SUB, x"7FFFFFFF", x"FFFFFFFF", x"80000000", "110");

        check("AND mask",        OP_AND, x"FF00FF00", x"0F0F0F0F", x"0F000F00", "000");
        check("AND zero",        OP_AND, x"AAAAAAAA", x"55555555", x"00000000", "001");
        check("AND negative",    OP_AND, x"F0000000", x"80000001", x"80000000", "010");

        check("SHL by 0",        OP_SHL, x"A5A5A5A5", x"00000000", x"A5A5A5A5", "010");
        check("SHL by 4",        OP_SHL, x"00000001", x"00000004", x"00000010", "000");
        check("SHL carry out",   OP_SHL, x"80000001", x"00000001", x"00000002", "100");
        check("SHL into sign",   OP_SHL, x"40000000", x"00000001", x"80000000", "010");
        check("SHL by 31",       OP_SHL, x"00000003", x"0000001F", x"80000000", "110");
        check("SHL by 32",       OP_SHL, x"00000001", x"00000020", x"00000000", "101");
        check("SHL by 33",       OP_SHL, x"FFFFFFFF", x"00000021", x"00000000", "001");
        check("SHL by 65536",    OP_SHL, x"FFFFFFFF", x"00010000", x"00000000", "001");

        check("SHR by 0",        OP_SHR, x"80000001", x"00000000", x"80000001", "010");
        check("SHR by 4",        OP_SHR, x"00000080", x"00000004", x"00000008", "000");
        check("SHR carry out",   OP_SHR, x"00000003", x"00000001", x"00000001", "100");
        check("SHR logical",     OP_SHR, x"80000000", x"0000001F", x"00000001", "000");
        check("SHR by 31",       OP_SHR, x"C0000000", x"0000001F", x"00000001", "100");
        check("SHR by 32",       OP_SHR, x"80000000", x"00000020", x"00000000", "101");
        check("SHR by 33",       OP_SHR, x"FFFFFFFF", x"00000021", x"00000000", "001");
        check("SHR by max",      OP_SHR, x"FFFFFFFF", x"FFFFFFFF", x"00000000", "001");

        -- NOT uses Src_1 only
        check("NOT value",       OP_NOT, x"12345678", x"FFFFFFFF", x"EDCBA987", "010");
        check("NOT zero",        OP_NOT, x"00000000", x"00000000", x"FFFFFFFF", "010");
        check("NOT all ones",    OP_NOT, x"FFFFFFFF", x"12345678", x"00000000", "001");
        check("NOT negative",    OP_NOT, x"80000000", x"00000000", x"7FFFFFFF", "000");

        check("unused 111",      "111",  x"FFFFFFFF", x"FFFFFFFF", x"00000000", "001");

        ----------------------------------------------------------------
        -- 2) Every shift amount from 0 to 40 on several patterns
        ----------------------------------------------------------------
        for p in PATTERNS'range loop
            a := PATTERNS(p);
            for n in 0 to 40 loop
                b := std_logic_vector(to_unsigned(n, 32));

                -- shift left
                exp := (others => '0');
                for i in 0 to 31 loop
                    if i >= n then
                        exp(i) := a(i - n);
                    end if;
                end loop;
                c := '0';
                if n >= 1 and n <= 32 then
                    c := a(32 - n);
                end if;
                check_c("SHL sweep", OP_SHL, a, b, exp, c);

                -- shift right
                exp := (others => '0');
                for i in 0 to 31 loop
                    if i + n <= 31 then
                        exp(i) := a(i + n);
                    end if;
                end loop;
                c := '0';
                if n >= 1 and n <= 32 then
                    c := a(n - 1);
                end if;
                check_c("SHR sweep", OP_SHR, a, b, exp, c);
            end loop;
        end loop;

        ----------------------------------------------------------------
        -- 3) Random operands for MOV / ADD / SUB / AND / NOT
        ----------------------------------------------------------------
        for k in 1 to 1000 loop
            random_word(a);
            random_word(b);

            check_c("MOV random", OP_MOV, a, b, a, '0');

            ripple_add(a, b, '0', exp, c);
            check_c("ADD random", OP_ADD, a, b, exp, c);

            -- a - b = a + not b + 1, borrow = not carry
            ripple_add(a, not b, '1', exp, c);
            check_c("SUB random", OP_SUB, a, b, exp, not c);

            check_c("AND random", OP_AND, a, b, a and b, '0');
            check_c("NOT random", OP_NOT, a, b, not a, '0');
        end loop;

        ----------------------------------------------------------------
        -- Summary
        ----------------------------------------------------------------
        if errors = 0 then
            report "ALU TEST PASSED: " & integer'image(tests) & " vectors" severity note;
        else
            report "ALU TEST FAILED: " & integer'image(errors) & " of " &
                   integer'image(tests) & " vectors" severity error;
        end if;
        wait;
    end process;

end architecture sim;
