library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

library UNISIM;
use UNISIM.VComponents.all;

entity clk_100m_to_100k is
    Port (
        clk_in_100m  : in  STD_LOGIC;
        rst          : in  STD_LOGIC;
        clk_out_100k : out STD_LOGIC;
        locked       : out STD_LOGIC
    );
end clk_100m_to_100k;

architecture Behavioral of clk_100m_to_100k is
    signal clkfb_mmcm   : STD_LOGIC;
    signal clkfb_bufg   : STD_LOGIC;
    signal clkout4_mmcm : STD_LOGIC;
begin

    -- Globale Taktpuffer für Feedback und Ausgang
    BUFG_FB_inst : BUFG
    port map (
        I => clkfb_mmcm,
        O => clkfb_bufg
    );

    BUFG_OUT4_inst : BUFG
    port map (
        I => clkout4_mmcm,
        O => clk_out_100k
    );

    -- MMCM Instanziierung (Xilinx 7-Series)
    MMCME2_BASE_inst : MMCME2_BASE
    generic map (
        BANDWIDTH          => "OPTIMIZED",
        CLKFBOUT_MULT_F    => 8.0,          -- VCO = 100 MHz * 8 = 800 MHz
        CLKFBOUT_PHASE     => 0.0,
        CLKIN1_PERIOD      => 10.0,         -- 100 MHz Eingangstakt (10 ns Periode)
        
        -- Kaskadierung aktivieren: CLKOUT6 teilt für CLKOUT4 vor
        CLKOUT4_CASCADE    => TRUE,
        
        -- Gesamtteiler = 125 * 64 = 8000 -> 800 MHz / 8000 = 100 kHz
        CLKOUT6_DIVIDE     => 125,          -- Erste Teilerstufe
        CLKOUT4_DIVIDE     => 64,           -- Zweite Teilerstufe
        CLKOUT4_DUTY_CYCLE => 0.5,
        CLKOUT4_PHASE      => 0.0,
        
        DIVCLK_DIVIDE      => 1,
        REF_JITTER1        => 0.010,
        STARTUP_WAIT       => FALSE
    )
    port map (
        CLKOUT0   => open,
        CLKOUT0B  => open,
        CLKOUT1   => open,
        CLKOUT1B  => open,
        CLKOUT2   => open,
        CLKOUT2B  => open,
        CLKOUT3   => open,
        CLKOUT3B  => open,
        CLKOUT4   => clkout4_mmcm,          -- 100 kHz Ausgang
        CLKOUT5   => open,
        CLKOUT6   => open,                  -- Nicht nutzbar bei Kaskade
        CLKFBOUT  => clkfb_mmcm,
        CLKFBOUTB => open,
        LOCKED    => locked,
        CLKIN1    => clk_in_100m,
        PWRDWN    => '0',
        RST       => rst,
        CLKFBIN   => clkfb_bufg
    );

end Behavioral;
