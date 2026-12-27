library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity treppenlicht_top is
Port ( 
  CLK100MHZ   : in  std_logic;
  sw          : in std_logic_vector(3 downto 0);
  btn         : in std_logic_vector(3 downto 0);
  led         : out std_logic_vector(3 downto 0);
  led3_r      : out std_logic;
  led3_g      : out std_logic;
  led3_b      : out std_logic;
  led2_r      : out std_logic;
  led2_g      : out std_logic;
  led2_b      : out std_logic;
  led1_r      : out std_logic;
  led1_g      : out std_logic;
  led1_b      : out std_logic;
  led0_r      : out std_logic;
  led0_g      : out std_logic;
  led0_b      : out std_logic
);
end treppenlicht_top;

architecture Structural of treppenlicht_top is

signal myclk_100kHz : std_logic;
signal sig_licht : std_logic;
signal sig_taste_sync : std_logic;
signal sig_taste : std_logic;

signal sig_aus_sync : std_logic;
signal sig_aus : std_logic;


begin

inst_100kHz_generator : entity work.clk_100m_to_100k
port map (
  clk_in_100m  => CLK100MHZ,
  clk_out_100k => myclk_100kHz,
  locked       => open 
);

input_in_process : process (myclk_100kHz)
begin
  if (rising_edge(myclk_100kHz)) then
    sig_taste_sync <= btn(0);
    sig_taste <= sig_taste_sync;
    
    sig_aus_sync <= btn(1);
    sig_aus <= sig_aus_sync;
  end if;
end process;

--my_treppenlicht : entity work.treppenlicht
--port map (
--   clk => myclk_100kHz,
--   taste => sig_taste,
--   licht => sig_licht
--);

my_treppenlicht : entity work.treppenlicht_adv
port map (
   clk => myclk_100kHz,
   taste => sig_taste,
   aus => sig_aus,
   licht => sig_licht
);

led    <= sig_licht & sig_licht & sig_licht & sig_licht;
led3_r <= '0';
led3_g <= '0';
led3_b <= '0';
led2_r <= '0';
led2_g <= '0';
led2_b <= '0';
led1_r <= '0';
led1_g <= '0';
led1_b <= '0';
led0_r <= '0';
led0_g <= '0';
led0_b <= '0';

end Structural;
