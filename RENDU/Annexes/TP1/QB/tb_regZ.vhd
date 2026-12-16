library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_regZ is
end entity tb_regZ;

architecture rtl of tb_regZ is

    constant n : natural := 8;
    constant m : natural := 10;

    
    constant CLK_PERIOD : time := 10 ns;

    signal clk         : std_logic;
    signal reset       : std_logic;
    signal ena         : std_logic;
    signal R1          : std_logic;
    signal R0          : std_logic;
    signal done        : std_logic;
    signal initZ       : std_logic;
    signal Z_in        : unsigned(n-1 downto 0);

    signal Z_shift     : unsigned(m-1 downto 0); --- sortie mux R0
    signal Z_out       : unsigned(n-1 downto 0); --- sortie mux R1
    signal result      : unsigned(n-1 downto 0);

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

  
    regZ_inst: entity work.regZ
     generic map(
        n => n,
        m => m
    )
     port map(
        clk => clk,
        reset => reset,
        ena => ena,
        R1 => R1,
        R0 => R0,
        done => done,
        initZ => initZ,
        Z_in => Z_in,
        Z_shift => Z_shift,
        Z_out => Z_out,
        result => result
    );

    process 
    begin
        initZ <= '1';
        R0 <= '0';
        R1 <= '0';
        ena <= '0';
        done <= '0';
        Z_in <= "00000101"; -- 5
        
        wait until rising_edge(clk);
        initz <= '0';
        R0 <= '1';
        R1 <= '1';
        wait until rising_edge(clk);
        
        ena <= '1';
        done <= '0';
        wait until rising_edge(clk);   --- obj : z_out = 11, z_shift = 21, resultat
                                        --- obj : z_out = 10, z_shift = 23, resultat
        R0 <= '0';
        R1 <= '0';
        wait until rising_edge(clk);   --- obj : z_out, z_shift 

        R1 <= '1';
        R0 <= '0';
        wait until rising_edge(clk);   --- obj : z_out, z_shift 
  
        R1 <= '0';
        R0 <= '1';
       wait until rising_edge(clk);   --- obj : z_out, z_shift 

        ena <= '0';
        wait until rising_edge(clk);

        done <= '1'; -- result = 

        wait;
    end process;  
end architecture;