library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity tb_arch1 is
end entity;


architecture rtl of tb_arch1 is

    -- Constants
    constant N : natural := 32;

    signal clk    : std_logic := '0';
    signal rst    : std_logic := '1';
    signal A      : std_logic_vector(2*N-1 downto 0);
    signal start  : std_logic := '0';

    signal done   : std_logic;
    signal result : std_logic_vector(N-1 downto 0);

begin

    -- Horloge : période = 20 ns
    clock : process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;


    -- Instance du circuit
    arch1_inst : entity work.arch1
        generic map (N => N)
        port map (
            clk     => clk,
            reset     => rst,
            A       => A,
            start   => start,

            done    => done,
            S  => result
        );


    -- Stimuli
    process
    begin

       
        A <= "0000000000000000000000000000000000000000000000000000000011110100";

        -- Reset
        rst <= '1';
        start <= '0';

        wait for 20 ns;

        rst <= '0';

        -- On attend un peu avant de lancer le calcul
        wait for 10 ns;

        -- Lancement
        start <= '1';

        -- On maintient start pendant un cycle
        wait for 20 ns;

        start <= '0';

        -- Attente de la fin du calcul
        wait until done = '1';

        assert result = "00000000000000000000000000001111"
            report "ERREUR : resultat incorrect"
            severity error;

        report "Calcul termine correctement";


        -- A = 0
        A <= (others => '0');

        start <= '0';
        wait for 30 ns;
        start <= '1';
        wait for 20 ns;
        start <= '0';
        wait until done = '1';

        assert result = "00000000000000000000000000000000"
            report "ERREUR : resultat incorrect"
            severity error;
        report "Calcul termine correctement";

        -- A = 1
        A <= (others => '0');
        A(0) <= '1';

        start <= '0';
        wait for 30 ns;
        start <= '1';
        wait for 20 ns;
        start <= '0';
        wait until done = '1';

        assert result = "00000000000000000000000000000001"
            report "ERREUR : resultat incorrect"
            severity error;
        report "Calcul termine correctement";


        -- A = 15
        A <= (others => '0');
        A(3 downto 0) <= "1111";

        start <= '0';
        wait for 30 ns;
        start <= '1';
        wait for 20 ns;
        start <= '0';
        wait until done = '1';

        assert result = "00000000000000000000000000000111"
            report "ERREUR : resultat incorrect"
            severity error;
        report "Calcul termine correctement";

        -- A = 512
        A <= (others => '0');
        A(9 downto 0) <= "1000000000";

        start <= '0';
        wait for 30 ns;
        start <= '1';
        wait for 20 ns;
        start <= '0';
        wait until done = '1';

        assert result = "00000000000000000000000000010110" -- 22
            report "ERREUR : resultat incorrect"
            severity error;
        report "Calcul termine correctement";

        -- A = 1194877489
        A <= (others => '0');
        A(31 downto 0) <= "01000111001110000110001000110001";

        start <= '0';
        wait for 30 ns;
        start <= '1';
        wait for 20 ns;
        start <= '0';
        wait until done = '1';

        assert result = "00000000000000001000011100000111" 
            report "ERREUR : resultat incorrect"
            severity error;
        report "Calcul termine correctement";

        -- A = 4294967295
        A <= (others => '0');
        A(31 downto 0) <= "11111111111111111111111111111111";

        start <= '0';
        wait for 30 ns;
        start <= '1';
        wait for 20 ns;
        start <= '0';
        wait until done = '1';

        assert result = "00000000000000001111111111111111" -- 65535
            report "ERREUR : resultat incorrect"
            severity error;
        report "Calcul termine correctement";


        wait;

    end process;

end architecture rtl;

