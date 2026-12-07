library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity add_sub is
    generic (
        n : integer := 32;
        m : integer := 34
    );
    port (
        R_shift : in  signed(m-1 downto 0);
        D_MSB   : in  unsigned(1 downto 0);
        Z_shift : in  unsigned(m-1 downto 0);
        R0      : in  std_logic;

        R_new   : out signed(m-1 downto 0) := (others => '0');
        R1      : out std_logic := '0'
    );
end add_sub;

architecture arch of add_sub is

    signal R_D    : signed(m-1 downto 0) := (others => '0');
    signal Z_ext  : signed(m-1 downto 0) := (others => '0');
    signal result : signed(m-1 downto 0) := (others => '0');

begin

    -- Concaténation de R et D : obligé de convertir en std_logic_vector car R est en signed 
    R_D <= signed(std_logic_vector(R_shift(m-1 downto 2)) & std_logic_vector(D_MSB));

    -- Obliger pour additionner meme taille meme format, un enfer
    Z_ext <= signed(resize(Z_shift, m));

    result <= R_D + Z_ext when R0 = '0' else R_D - Z_ext;
    
    R1 <= '1' when result >= 0 else '0';
    
    R_new <= result;
    

end arch;
