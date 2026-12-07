library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_add_sub is
end entity tb_add_sub;

architecture rtl of tb_add_sub is

    constant n : natural := 8;
    constant m : natural := 10;
    
    signal R_shift : signed(m-1 downto 0);
    signal D_MSB   : unsigned(1 downto 0);
    signal Z_shift : unsigned(m-1 downto 0);
    signal R0      : std_logic; 
    
    signal R_new   : signed(m-1 downto 0);
    signal R1      : std_logic;

begin

    UUT: entity work.add_sub
     generic map(
        n => n,
        m => m
    )
     port map(
        R_shift => R_shift,
        D_MSB => D_MSB,
        Z_shift => Z_shift,
        R0 => R0,
        R_new => R_new,
        R1 => R1
    );

    process 
    begin

        R_shift <= "0000101000";    -- 40
        D_MSB   <= "01";            -- 1
        Z_shift <= "0000010101";    -- 21
        R0      <= '1';             -- soustraction
        wait for 10 ns;             -- R_new = 20 

        R_shift <= "0000101000";    -- 40
        D_MSB   <= "01";
        Z_shift <= "0000010111";    -- 23
        R0      <= '0';             -- addition
        wait for 10 ns;             -- R_new = 64

        R_shift <= "0000001000";    -- 8
        D_MSB   <= "00";
        Z_shift <= "0000010101";    -- 21
        R0      <= '1';             -- soustraction
        wait for 10 ns;             -- R_new = -13
        
    end process;
end architecture;