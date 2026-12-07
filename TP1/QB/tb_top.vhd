library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_top is
end entity tb_top;

architecture rtl of tb_top is

    constant n : natural := 32;
    constant m : natural := 34;

    signal clk_in_top       : std_logic := '0';
    signal reset_in_top     : std_logic := '0';
    signal A_in_top         : unsigned(2*n-1 downto 0) := (others => '0');
    signal start_in_top     : std_logic := '0';

    signal resultat_out_top : unsigned(n-1 downto 0);
    signal done_out_top     : std_logic;

begin

    clock : process
    begin 
        clk_in_top <= '0';
        wait for 10 ns;
        clk_in_top <= '1';
        wait for 10 ns;
    end process;

    rst : process
    begin 
        reset_in_top <= '1';
        wait for 10 ns;
        reset_in_top <= '0';
        wait;
    end process;

    UUT: entity work.top
     generic map(
        n => n,
        m => m
    )
     port map(
        clk_in_top          => clk_in_top,
        reset_in_top        => reset_in_top,
        A_in_top            => A_in_top,
        start_in_top        => start_in_top,
        resultat_out_top    => resultat_out_top,
        done_out_top        => done_out_top
    );

    process 
    begin

        wait until rising_edge(clk_in_top);

        A_in_top <= to_unsigned(16, 2*n); 

        wait until rising_edge(clk_in_top);

        start_in_top <= '1';

        if done_out_top = '1' then
            start_in_top <= '0';
        end if;

        wait until rising_edge(clk_in_top);
       
        wait;
 
 
--         ------------------------------------------------
--         -- RESET POUR LE TEST 2
--         ------------------------------------------------
-- 
--         wait until rising_edge(clk_in_top);
--         reset_in_top <= '1';
-- 
--         wait until rising_edge(clk_in_top);
--         reset_in_top <= '0';
-- 
--         wait until rising_edge(clk_in_top);
-- 
-- 
--         ------------------------------------------------
--         -- TEST 2 : A = 100
--         ------------------------------------------------
-- 
--         A_in_top <= to_unsigned(100, 2*n);
--         expected := sqrt_integer(100);
-- 
--         nb_cycles := 0;
-- 
--         start_in_top <= '1';
--         wait until rising_edge(clk_in_top);
--         start_in_top <= '0';
-- 
--         loop
--             wait until rising_edge(clk_in_top);
--             wait for 1 ns;
-- 
--             if done_out_top = '1' then
--                 exit;
--             end if;
-- 
--             nb_cycles := nb_cycles + 1;
--         end loop;
-- 
--         report "TEST 2 : A=100"
--             severity note;
-- 
--         report "Resultat obtenu = " &
--             integer'image(to_integer(resultat_out_top));
-- 
--         report "Resultat attendu = " &
--             integer'image(expected);
-- 
--         report "Cycles de calcul = " &
--             integer'image(nb_cycles);
-- 
--         assert to_integer(resultat_out_top) = expected
--             report "ERREUR : resultat incorrect pour A=100"
--             severity error;
-- 
--         assert nb_cycles = n-1
--             report "ERREUR : nombre de cycles de calcul incorrect"
--             severity error;
-- 
-- 
--         ------------------------------------------------
--         -- RESET POUR LE TEST 3
--         ------------------------------------------------
-- 
--         wait until rising_edge(clk_in_top);
--         reset_in_top <= '1';
-- 
--         wait until rising_edge(clk_in_top);
--         reset_in_top <= '0';
-- 
--         wait until rising_edge(clk_in_top);
-- 
-- 
--         ------------------------------------------------
--         -- TEST 3 : A = 200
--         ------------------------------------------------
-- 
--         A_in_top <= to_unsigned(200, 2*n);
--         expected := sqrt_integer(200);
-- 
--         nb_cycles := 0;
-- 
--         start_in_top <= '1';
--         wait until rising_edge(clk_in_top);
--         start_in_top <= '0';
-- 
--         loop
--             wait until rising_edge(clk_in_top);
--             wait for 1 ns;
-- 
--             if done_out_top = '1' then
--                 exit;
--             end if;
-- 
--             nb_cycles := nb_cycles + 1;
--         end loop;
-- 
--         report "TEST 3 : A=200"
--             severity note;
-- 
--         report "Resultat obtenu = " &
--             integer'image(to_integer(resultat_out_top));
-- 
--         report "Resultat attendu = " &
--             integer'image(expected);
-- 
--         report "Cycles de calcul = " &
--             integer'image(nb_cycles);
-- 
--         assert to_integer(resultat_out_top) = expected
--             report "ERREUR : resultat incorrect pour A=200"
--             severity error;
-- 
--         assert nb_cycles = n-1
--             report "ERREUR : nombre de cycles de calcul incorrect"
--             severity error;
-- 
--         report "FIN DES TESTS" severity note;
-- 
    end process;
end architecture;
-- 