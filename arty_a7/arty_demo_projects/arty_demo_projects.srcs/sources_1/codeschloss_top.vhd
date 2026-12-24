library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity codeschloss_top is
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
end codeschloss_top;

architecture Structural of codeschloss_top is

--component mmcm_clk
--port
-- (-- Clock in ports
--  -- Clock out ports
--  clk_out1          : out    std_logic;
--  clk_out2          : out    std_logic;
--  -- Status and control signals
--  reset             : in     std_logic;
--  locked            : out    std_logic;
--  clk_in1           : in     std_logic
-- );
--end component;

--signal myclk_10Mhz : std_logic;
signal myclk_100kHz : std_logic;
signal input0_debounced : std_logic;
signal input1_debounced : std_logic;

signal state : std_logic_vector(2 downto 0);
signal unlock : std_logic;

begin


--inst_mmcm_clk : mmcm_clk
--   port map ( 
--  -- Clock out ports  
--   clk_out1 => open,
--   clk_out2 => myclk_10Mhz,
--  -- Status and control signals                
--   reset => '0',
--   locked => open,
--   -- Clock in ports
--   clk_in1 => CLK100MHZ
-- );

inst_100kHz_generator : entity work.clk_100m_to_100k
port map (
  clk_in_100m  => CLK100MHZ,
  rst          => '0',
  clk_out_100k => myclk_100kHz,
  locked       => open 
);


--inst_csl : entity work.codeschloss
--    port map (
--        button0 => input0_debounced,
--        button1 => input1_debounced,
--        y       => unlock,
--        state_o => state
--);

inst_csl : entity work.codeschloss_adv
    port map (
        clk     => myclk_100kHz,
        button0 => input0_debounced,
        button1 => input1_debounced,
        y       => unlock,
        state_o => state
);

inst_debounce0 : entity work.debounce
generic map (
        DEBOUNCE_TIME => 1000 -- Beispiel: für 10 ms bei 100 kHz Takt (10us)
)
port map (
        clk => myclk_100kHz,
        key_in => btn(0),
        key_out => input0_debounced
);

inst_debounce1 : entity work.debounce
generic map (
        DEBOUNCE_TIME => 1000 -- Beispiel: für 10 ms bei 100 kHz Takt (10us)
)
port map (
        clk => myclk_100kHz,
        key_in => btn(1),
        key_out => input1_debounced
);

led    <= '0' & state;
led3_r <= '0';
led3_g <= unlock;
led3_b <= '0';
led2_r <= '0';
led2_g <= unlock;
led2_b <= '0';
led1_r <= '0';
led1_g <= unlock;
led1_b <= '0';
led0_r <= '0';
led0_g <= unlock;
led0_b <= '0';

end Structural;
