library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_treppenlicht is
end tb_treppenlicht;

architecture Behavioral of tb_treppenlicht is

signal      sig_clk100kHz  :  std_logic := '0';
signal      sig_taste      :  std_logic := '0';
signal      sig_licht      :  std_logic;

begin

clk100mhz: process
begin
    wait for 5 us;  -- Taktperiodendauer: 10 us -> f = 100kHz
    sig_clk100kHz <= not sig_clk100kHz;
end process clk100mhz;

-- Stimuli-Generierung
stim_proc: process
begin
    wait for 62 us;
    sig_taste <= '1';
    wait for 41 us;
    sig_taste <= '0';
    wait for 75 us;
    sig_taste <= '1';
    wait for 22 us;
    sig_taste <= '0';
    wait;
end process;
    

my_treppenlicht : entity work.treppenlicht
    generic map (
        TIME_EIN => to_unsigned(10, 24)
    )
    port map (
        clk => sig_clk100kHz,
        taste => sig_taste,
        licht => sig_licht
    );
end Behavioral;
