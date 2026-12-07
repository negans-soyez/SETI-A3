library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity regD is
    generic (n : natural := 32);
    port (
        clk     : in std_logic;
        reset   : in std_logic;
        loadA   : in std_logic;     --- autorise màj de D 
        ena     : in std_logic;     --- prendre A ou shift 
        D_in    : in unsigned(2*n-1 downto 0);
        A       : in unsigned(2*n-1 downto 0);

        D_out   : out unsigned(2*n-1 downto 0);
        D_MSB   : out unsigned(1 downto 0)
    );
end entity regD;

architecture rtl of regD is

    signal D_next   : unsigned(2*n-1 downto 0);
    signal D_shift  : unsigned(2*n-1 downto 0);

begin
 
    process (clk, reset, D_next) is
    begin 
        if reset = '1' then 
            D_next  <= (others => '0');
                    
        elsif rising_edge(clk) then
            if loadA = '1' then --- loadA = initD
                D_next      <= A;
            elsif ena = '1' then
                D_next      <= D_shift;
            end if;
        end if;
    end process;

    D_MSB       <= D_next(2*n-1 downto 2*n-2);
    D_shift     <= shift_left(D_next, 2);
    D_out       <= D_shift;

end architecture;