library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_control is
end entity tb_control;

architecture rtl of tb_control is

    constant CLK_PERIOD : time := 10 ns;

    signal clk     : std_logic;
    signal reset   : std_logic;
    signal start   : std_logic;
    signal loadA   : std_logic;
    signal initR   : std_logic;
    signal initZ   : std_logic;
    signal ena     : std_logic;   
    signal done    : std_logic;  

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

    control_inst: entity work.control
     generic map(
        n => 8
    )
     port map(
        clk => clk,
        reset => reset,
        start => start,
        loadA => loadA,
        ena => ena,
        done => done
    );

    process 
    begin

        start <= '0';
        wait until rising_edge(clk);

        start <= '1';

        wait;
        --wait until rising_edge(clk);  -- loadA = 1
--
        --wait until rising_edge(clk);  -- loadA = 0 et ena = 1
--
        --wait until 8*rising_edge(clk); --- ena = 0 et done = 1
--
        --wait for 10 ns;

    end process;
end architecture;