library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity regR is
    generic (m : natural := 34);
    port (
        clk     : in std_logic;
        reset   : in std_logic;
        R_in    : in signed(m-1 downto 0); -- n+1 ? 
        ena     : in std_logic;  
        initR   : in std_logic;

        R_shift : out signed(m-1 downto 0);
        R0      : out std_logic;
        R_out   : out signed(m-1 downto 0)
    );
end entity regR;

architecture rtl of regR is 
    
    signal R_next   : signed(m-1 downto 0) := (others => '0');

begin

    process (clk, reset)
    begin
        if reset = '1' then
            R_next <= (others => '0');
--            R0     <= '0';
--            R_shift <= (others => '0');

        elsif rising_edge(clk) then
            if initR = '1' then 
                R_next <= (others => '0');
            elsif ena = '1' then
                R_next <= R_in;
            end if;
        end if;
    end process;

    R0      <= '1' when R_next >= 0 else '0';
    R_shift <= shift_left(R_next, 2);
    R_out   <= R_next;
   
end architecture;