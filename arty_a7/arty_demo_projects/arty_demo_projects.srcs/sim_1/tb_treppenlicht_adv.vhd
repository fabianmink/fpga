library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_treppenlicht_adv is
end tb_treppenlicht_adv;

architecture Behavioral of tb_treppenlicht_adv is

signal      sig_clk100kHz  :  std_logic := '1';
signal      sig_taste      :  std_logic := '0';
signal      sig_aus        :  std_logic := '0';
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
    wait for 51 us;
    sig_taste <= '1';
    wait for 40 us;
    sig_taste <= '0';
    wait for 150 us;
    sig_taste <= '1';
    wait for 20 us;
    sig_taste <= '0';
    wait for 70 us;
    sig_taste <= '1';
    wait for 20 us;
    sig_taste <= '0';
    wait for 20 us;
    sig_aus <= '1';
    wait for 10 us;
    sig_aus <= '0';
    wait;
end process;
    

my_treppenlicht : entity work.treppenlicht_adv
    generic map (
        TIME_EIN => to_unsigned(10, 24)
    )
    port map (
        clk => sig_clk100kHz,
        taste => sig_taste,
        aus => sig_aus,
        licht => sig_licht
    );
end Behavioral;
