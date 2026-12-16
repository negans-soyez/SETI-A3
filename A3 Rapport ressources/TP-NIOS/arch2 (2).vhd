library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity sqrt is
    generic (
        n : natural := 16;
        m : natural := 18
    );
    port (
        clk_in_sqrt              : in std_logic;
        reset_in_sqrt            : in std_logic;
        A_in_sqrt                : in unsigned(2*n-1 downto 0); 
        start_in_sqrt            : in std_logic;
        
        resultat_out_sqrt        : out unsigned(n-1 downto 0);
        done_out_sqrt            : out std_logic
    );
end entity sqrt;

architecture rtl of sqrt is

    --- signaux out contr�le
    signal ena_out_control      : std_logic;
    signal done_out_control     : std_logic;
    signal loadA_out_control    : std_logic;
    signal initR_out_control    : std_logic;
    signal initZ_out_control    : std_logic;

    --- signaux out add_sub
    signal R_new_out_add_sub    : signed(m-1 downto 0);
    signal R1_out_add_sub       : std_logic;

    --- signaux out regD
    signal D_out_regD           : unsigned(2*n-1 downto 0);
    signal D_MSB_out_regD       : unsigned(1 downto 0);

    --- signaux out regR
    signal R_shift_out_regR     : signed(m-1 downto 0);
    signal R0_out_regR          : std_logic;
    signal R_out_regR           : signed(m-1 downto 0);

    --- signaux out regZ
    signal Z_in_regZ            : std_logic;
    signal Z_shift_out_regZ     : unsigned(m-1 downto 0);
    signal Z_out_regZ           : unsigned(n-1 downto 0);
    signal result_out_regZ      : unsigned(n-1 downto 0);
    signal done_out_regZ        : std_logic;

begin

    control_inst: entity work.control
     generic map(
        n => n
    )
     port map(
        clk => clk_in_sqrt,
        reset => reset_in_sqrt,
        start => start_in_sqrt,
        loadA => loadA_out_control,
        initR => initR_out_control,
        initZ => initZ_out_control,
        ena => ena_out_control,
        done => done_out_control
    );

    add_sub_inst: entity work.add_sub
     generic map(
        n => n,
        m => m
    )
     port map(
        R_shift => R_shift_out_regR,
        D_MSB   => D_MSB_out_regD,
        Z_shift => Z_shift_out_regZ,
        R0      => R0_out_regR,
        R_new   => R_new_out_add_sub,
        R1      => R1_out_add_sub
    );

    regD_inst: entity work.regD
     generic map(
        n => n
    )
     port map(
        clk => clk_in_sqrt,
        reset => reset_in_sqrt,
        loadA => loadA_out_control,
        ena => ena_out_control,
        D_in => D_out_regD,
        A => A_in_sqrt,
        D_out => D_out_regD,
        D_MSB => D_MSB_out_regD
    );

    regR_inst: entity work.regR
     generic map(
        m => m
    )
     port map(
        clk => clk_in_sqrt,
        reset => reset_in_sqrt,
        R_in => R_new_out_add_sub,
        initR => initR_out_control,
        ena => ena_out_control,
        R_shift => R_shift_out_regR,
        R0 => R0_out_regR,
        R_out => R_out_regR
    );

    regZ_inst: entity work.regZ
     generic map(
        n => n,
        m => m
    )
     port map(
        clk => clk_in_sqrt,
        reset => reset_in_sqrt,
        ena => ena_out_control,
        R1 => R1_out_add_sub,
        R0 => R0_out_regR,
        done => done_out_control,
        initZ => initZ_out_control,
        Z_in => Z_out_regZ,
        Z_shift => Z_shift_out_regZ,
        Z_out => Z_out_regZ,
        result => result_out_regZ
    );

    --- sortie du sqrt
    done_out_sqrt        <= done_out_control;
    resultat_out_sqrt    <= result_out_regZ;

end architecture;