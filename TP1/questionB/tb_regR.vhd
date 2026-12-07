library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_regR is
end entity tb_regR;

architecture rtl of tb_regR is

    constant m : natural := 8;

    signal clk     : std_logic;
    signal reset   : std_logic;
    signal R_in    : signed(m-1 downto 0); -- n+1 ? 
    signal ena     : std_logic;  
    signal initR   : std_logic;
    
    signal R_shift : signed(m-1 downto 0);
    signal R0      : std_logic;
    signal R_out   : signed(m-1 downto 0);

begin

    clock : process
    begin 
        clk <= '1';
        wait for 10 ns;
        clk <= '0';
        wait for 10 ns;
    end process;

    rst : process
    begin 
        reset <= '1';
        wait for 20 ns;
        reset <= '0';
        wait;
    end process;

  
    UUT: entity work.regR
        generic map(
        m => m
    )
        port map(
        clk => clk,
        reset => reset,
        R_in => R_in,
        initR => initR,
        ena => ena,
        R_shift => R_shift,
        R0 => R0,
        R_out => R_out
    );

    process 
    begin

        --- test initR 
        
        ena <= '1';
        R_in <= "00000101";   -- 5
        wait for 40 ns;

        ena <= '0';
        R_in <= "00001010";   -- 10
        wait for 10 ns;

        ena <= '1';
        R_in <= "11111101";     -- -3
        wait for 10 ns;

        wait;

    end process;


        
   

end architecture;