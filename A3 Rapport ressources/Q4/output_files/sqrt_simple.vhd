library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sqrt_simple is
    generic (
        n_bit : integer := 32
    );
    port (
        clk    : in std_logic;
        rst    : in std_logic;
		  start  : in std_logic;
        number : in std_logic_vector(n_bit - 1 downto 0);
        result : out std_logic_vector(n_bit/2 - 1 downto 0);
		  done   : out std_logic
    );
end entity sqrt_simple;

architecture rtl of sqrt_simple is
begin
    proc : process (clk, rst)
        variable i : unsigned(n_bit - 1 downto 0);
        variable D : unsigned(n_bit + 1 downto 0);
        variable R : signed(n_bit + 1 downto 0);
        variable Z : unsigned(n_bit/2 - 1 downto 0);
    begin
        if rst = '1' then
            i := (others => '0');
            D := resize(unsigned(number), D'length);
            R := (others => '0');
            Z := (others => '0');
				done <= '0';
        elsif rising_edge(clk) then
				if start = '1' then
					if i < n_bit/2 then
						 if R(R'high) = '0' then
							  R := R(n_bit - 1 downto 0) & signed(D(n_bit - 1 downto n_bit - 2)) - signed(Z & "01");
						 else
							  R := R(n_bit - 1 downto 0) & signed(D(n_bit - 1 downto n_bit - 2)) + signed(Z & "11");
						 end if;
						 if R(R'high) = '0' then
							  Z := Z(n_bit/2 - 2 downto 0) & '1';
						 else
							  Z := Z(n_bit/2 - 2 downto 0) & '0';
						 end if;
						 D := D(n_bit - 1 downto 0) & "00";
						 done <= '0';
					else
						done <= '1';
					end if;
					i := i + 1;
				else
					i := (others => '0');
					D := resize(unsigned(number), D'length);
					R := (others => '0');
					Z := (others => '0');
					done <= '0';
				end if;
        end if;
        result <= std_logic_vector(Z);
    end process;
end rtl;