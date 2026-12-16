library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity control is
    generic (
        n : natural := 32
    );
    port (
        clk     : in std_logic;
        reset   : in std_logic;
        start   : in std_logic;

        loadA   : out std_logic;
        initR   : out std_logic;
        initZ   : out std_logic;
        ena     : out std_logic;   
        done    : out std_logic  
    );
end entity control; 

architecture rtl of control is

    type state is (INIT, CALCUL, FIN);
    signal current_state, next_state: state;

    signal current_i_count, next_i_count : integer range 0 to n;


begin
    
    fsm: process(current_state, start, current_i_count)
    begin
        next_state <= current_state;
        next_i_count <= current_i_count;

        loadA           <= '1';
        initR           <= '1';
        initZ           <= '1';        
        done            <= '0';        
        ena             <= '0';
        next_i_count    <= n;


        case current_state is
            when INIT =>
                loadA           <= '1';
                initR           <= '1';
                initZ           <= '1';
                done            <= '0';
                ena             <= '0';
                next_i_count    <= n;

                if start = '1' then 
                    next_state  <= CALCUL;
                end if;
            
            when CALCUL =>
                loadA   <= '0';
                initR   <= '0';
                initZ   <= '0';
                ena     <= '1';
                done    <= '0';

                if current_i_count > 1 then
                    next_i_count <= current_i_count - 1;
                else
                    next_i_count <= 0;
                    next_state <= FIN;
                end if;

            when FIN =>
                loadA   <= '0';
                initR   <= '0';
                initZ   <= '0';
                done    <= '1';
                ena     <= '0';

                if start = '0' then
                    next_state <= INIT;
                end if;

            when others => 
                next_state <= INIT;

        end case;
    end process fsm;

    
    fsm_clock : process (clk, next_state)
    begin
        if reset = '1' then
            current_state   <= INIT;
            current_i_count <= n;

        elsif rising_edge(clk) then 
            current_state   <= next_state;
            current_i_count <= next_i_count;
        end if; 
    end process;
    
end architecture rtl;