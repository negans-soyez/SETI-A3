library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sqrt_avalon is
    generic (
        n_bit : integer := 32
    );
    port (
        clk         : in  std_logic;
        reset_n     : in  std_logic;
        avalon_address   : in  std_logic_vector(3 downto 0);
        avalon_read      : in  std_logic;
        avalon_write     : in  std_logic;
        avalon_writedata : in  std_logic_vector(31 downto 0);
        avalon_readdata  : out std_logic_vector(31 downto 0);
        avalon_waitrequest : out std_logic
    );
end entity sqrt_avalon;

architecture rtl of sqrt_avalon is
    signal number_reg : std_logic_vector(n_bit - 1 downto 0);
    signal start_reg  : std_logic;
    signal result_reg : std_logic_vector(n_bit - 1 downto 0);
    signal done_reg   : std_logic;
    signal read_data : std_logic_vector(31 downto 0);

begin
    sqrt_core : entity work.sqrt_instr
        generic map (
            n_bit => n_bit
        )
        port map (
            clk    => clk,
            rst    => not reset_n,
            start  => start_reg,
            number => number_reg,
            result => result_reg,
            done   => done_reg
        );

    ------------------------------------------------
    -- Avalon write interface
    ------------------------------------------------

    process(clk, reset_n)
    begin
        if reset_n = '0' then

            number_reg <= (others => '0');
            start_reg  <= '0';

        elsif rising_edge(clk) then

            if avalon_write = '1' then

                case avalon_address is

                    when "0000" =>
                        -- CONTROL register
                        start_reg <= avalon_writedata(0);

                    when "0100" =>
                        -- NUMBER register
                        number_reg <=
                            avalon_writedata(n_bit - 1 downto 0);

                    when others =>
                        null;

                end case;

            end if;

        end if;
    end process;

    ------------------------------------------------
    -- Avalon read interface
    ------------------------------------------------

    process(avalon_read, avalon_address, result_reg, done_reg)
    begin

        read_data <= (others => '0');

        if avalon_read = '1' then

            case avalon_address is

                when "1000" =>
                    -- RESULT register
                    read_data(n_bit - 1 downto 0) <= result_reg;

                when "1100" =>
                    -- STATUS register
                    read_data(0) <= done_reg;

                when others =>
                    null;

            end case;

        end if;

    end process;

    avalon_readdata <= read_data;
    avalon_waitrequest <= '0';

end architecture;
