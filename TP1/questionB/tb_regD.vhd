library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_regD is
end entity tb_regD;

architecture rtl of tb_regD is

    constant n : natural := 32;

    signal clk     : std_logic;
    signal reset   : std_logic;
    signal loadA   : std_logic; 
    signal ena     : std_logic;  
    signal D_in    : unsigned(2*n-1 downto 0);
    signal A       : unsigned(2*n-1 downto 0);

    signal D_out   : unsigned(2*n-1 downto 0);
    signal D_MSB   : unsigned(1 downto 0);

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
        wait for 10 ns;
        reset <= '0';
        wait;
    end process;

  
    UUT: entity work.regD
     generic map(
        n => n
    )
     port map(
        clk => clk,
        reset => reset,
        loadA => loadA,
        D_in => D_in,
        ena => ena,
        A => A,
        D_out => D_out,
        D_MSB => D_MSB
    );

    process 
    begin

        ena <= '0';
        loadA <= '1';
        D_in <= (others => '0'); 
        A <= "0001101100000000000000000000000000000000000000000000000000000000";    -- 1945555039024054272  --  MSB = 00
        wait until rising_edge(clk);


        loadA <= '0';
        ena <= '1';                  -- MSB = 01
        wait until rising_edge(clk);
              -- MSB = 10
    

        loadA <= '0';
        ena <= '0';
        wait;

    end process;  

end architecture;