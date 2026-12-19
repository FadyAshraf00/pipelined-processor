library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Alu is
    port (
        Src_1     : in  std_logic_vector(31 downto 0);
        Src_2     : in  std_logic_vector(31 downto 0);
        Sel       : in  std_logic_vector(2 downto 0);
        Outpot    : out std_logic_vector(31 downto 0);
        CCR_flags : out std_logic_vector(2 downto 0) 
    );
end entity Alu;

architecture Behavioral of Alu is
begin
    process(Src_1, Src_2, Sel)
        variable res       : std_logic_vector(31 downto 0);
        variable temp_33   : unsigned(32 downto 0);
        variable shift_amount : integer range 0 to 31;
        variable c_flag    : std_logic;
        variable n_flag    : std_logic;
        variable z_flag    : std_logic;
    begin
        
        res       := (others => '0');
        temp_33   := (others => '0');
        shift_amount := to_integer(unsigned(Src_2(4 downto 0)));
        c_flag    := '0';

        case Sel is
            -- MOV: output Src_1
            when "000" =>
                res := Src_1;

            -- ADD
            when "001" =>
                temp_33 := ('0' & unsigned(Src_1)) + ('0' & unsigned(Src_2));
                res     := std_logic_vector(temp_33(31 downto 0));
                c_flag  := temp_33(32);

            --NOT
            when "110" =>
                res := not Src_1;
            -- SUB
            when "010" =>
                temp_33 := ('0' & unsigned(Src_1)) - ('0' & unsigned(Src_2));
                res     := std_logic_vector(temp_33(31 downto 0));
                c_flag  := temp_33(32); 

            -- AND
            when "011" =>
                res := Src_1 and Src_2;

            -- SHL
            when "100" =>
                if unsigned(Src_2) = 0 then
                    res    := Src_1;
                    c_flag := '0';
                elsif unsigned(Src_2) < 32 then
                    temp_33 := shift_left('0' & unsigned(Src_1), shift_amount);
                    res     := std_logic_vector(temp_33(31 downto 0));
                    c_flag  := temp_33(32);
                elsif unsigned(Src_2) = 32 then
                    res    := (others => '0');
                    c_flag := Src_1(0);
                else
                    res    := (others => '0');
                    c_flag := '0';
                end if;

            -- SHR
            when "101" =>
                if unsigned(Src_2) = 0 then
                    res    := Src_1;
                    c_flag := '0';
                elsif unsigned(Src_2) < 32 then
                    temp_33 := shift_right(unsigned(Src_1) & '0', shift_amount);
                    res     := std_logic_vector(temp_33(32 downto 1));
                    c_flag  := temp_33(0);
                elsif unsigned(Src_2) = 32 then
                    res    := (others => '0');
                    c_flag := Src_1(31);
                else
                    res    := (others => '0');
                    c_flag := '0';
                end if;

            when others =>
                res    := (others => '0');
                c_flag := '0';
        end case;

        -- Flags
        if res = x"00000000" then
            z_flag := '1';
        else
            z_flag := '0';
        end if;

        n_flag := res(31);

        -- Drive outputs
        Outpot       <= res;
        CCR_flags(0) <= z_flag; 
        CCR_flags(1) <= n_flag; 
        CCR_flags(2) <= c_flag; 
    end process;
end architecture Behavioral;