library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity test_top is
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
end test_top;

architecture Structural of test_top is

signal myclk_100kHz : std_logic;

signal en,d,q : std_logic;

signal led_toggle : std_logic := '0';

begin

inst_100kHz_generator : entity work.clk_100m_to_100k
port map (
  clk_in_100m  => CLK100MHZ,
  rst          => '0',
  clk_out_100k => myclk_100kHz,
  locked       => open 
);

inst_debounce_en : entity work.debounce
generic map (
        DEBOUNCE_TIME => 1000 -- 10 ms bei 100 kHz Takt (10us)
)
port map (
        clk => myclk_100kHz,
        key_in => btn(0),
        key_out => en
);

inst_debounce_d : entity work.debounce
generic map (
        DEBOUNCE_TIME => 1000 -- 10 ms bei 100 kHz Takt (10us)
)
port map (
        clk => myclk_100kHz,
        key_in => sw(0),
        key_out => d
);

--https://vhdlwhiz.com/why-latches-are-bad/
process (en, d)
begin
  if en = '1' then
    q <= d;
  end if;
  -- No ELSE statement: q retains previous value
end process;

process (en)
begin
  if rising_edge(en) then
    led_toggle <= not led_toggle;
  end if;
end process;


led    <= "0000";
led3_r <= led_toggle;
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
--led0_b <= '0';
led0_b <= q;

end Structural;
