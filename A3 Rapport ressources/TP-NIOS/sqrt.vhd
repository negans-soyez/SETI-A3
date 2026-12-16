library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity sqrt is
    generic (n : natural := 32); -- Number of bits in the input and output
    port (

        -- Inputs
        clk   : in  std_logic;
        reset : in  std_logic;
        start : in  std_logic;
        A     : in  std_logic_vector(2*n-1 downto 0);

        -- Outputs
        S     : out std_logic_vector(n-1 downto 0);
        done  : out std_logic
    );
end entity sqrt;

architecture seq_proc of sqrt is

    -- State machine definition
    type state_t is (waiting, init, calcul, finish);
    signal curr_state : state_t;
    signal D : unsigned(2*n-1 downto 0);
    signal Z : unsigned(n-1 downto 0);
    signal i : natural range 0 to n-1;
begin

    
    -- Process for the sequential logic
    PCalc : process(clk, reset) is 
        variable R : signed(n+1 downto 0); 
    begin

        -- Reset condition
        if reset = '1' then
            curr_state <= waiting;
            D    <= (others => '0');
            Z    <= (others => '0');
            i    <= 0;
            R    := (others => '0');
            done <= '0';

            S <= (others => '0');
            --S(0) <= '1';

        -- Clock edge condition
        elsif rising_edge(clk) then
            case curr_state is

                -- State: waiting
                when waiting =>
                    done <= '0';
                    if start = '1' then
                        curr_state <= init;
                    end if;

                -- State: init
                when init =>
                    D <= unsigned(A);
                    Z <= (others => '0');
                    R := (others => '0');
                    i <= n-1;
                    curr_state <= calcul;

                -- State: calcul
                when calcul =>
                    if R >= 0 then
                        R := (R(n-1 downto 0) & signed(D(2*n-1 downto 2*n-2)))
                             - signed(Z & "01");
                    else
                        R := (R(n-1 downto 0) & signed(D(2*n-1 downto 2*n-2)))
                             + signed(Z & "11");
                    end if;

                    if R >= 0 then
                        Z <= Z(n-2 downto 0) & '1';
                    else
                        Z <= Z(n-2 downto 0) & '0';
                    end if;

                    D <= D(2*n-3 downto 0) & "00";

                    if i = 0 then
                        curr_state <= finish;
                        --done <= '1';
                    else
                        i <= i - 1;
                    end if;

                -- State: finish
                when finish =>
                    S <= std_logic_vector(Z);
						  done <= '1';
                    if start = '0' then
								done <= '0';
                        curr_state <= waiting;
                    end if;
						

            end case;
        end if;
    end process PCalc;

end architecture seq_proc;