library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity regZ is
    generic (
        n : integer := 32;
        m : integer := 34
    );
    port (
        clk         : in std_logic;
        reset       : in std_logic;
        ena         : in std_logic;
        R1          : in std_logic;
        R0          : in std_logic;
        done        : in std_logic;
        initZ       : in std_logic;
        Z_in        : in unsigned(n-1 downto 0);

        Z_shift     : out unsigned(m-1 downto 0);
        Z_out       : out unsigned(n-1 downto 0);
        result      : out unsigned(n-1 downto 0)

    );
end entity regZ;

architecture rtl of regZ is

    signal Z_next       : unsigned(n-1 downto 0);
    signal Z_shift_R0   : unsigned(m-1 downto 0);
    signal Z_shift_R1   : unsigned(n-1 downto 0);


begin


   -- REGZ : mémorisation
    process(clk, reset) -- peut etre mettre initZ
    begin
        if reset = '1' then
            Z_next      <= (others => '0');
            
        elsif rising_edge(clk) then
            if initZ = '1' then 
                Z_next <= Z_in;
            elsif ena = '1' then
                Z_next <= Z_shift_R1;
            end if;
        end if;
    end process;


    Z_shift_R1  <= Z_next(n-2 downto 0) & '1' when R1 = '1' else Z_next(n-2 downto 0) & '0';
    Z_shift_R0  <= Z_next & "01" when R0 = '1' else Z_next & "11";

    Z_out       <= Z_shift_R1;
    Z_shift     <= Z_shift_R0; 

    result      <= Z_next when done = '1' else (others => '0') ;
    

end architecture;