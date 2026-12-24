library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity ampel_top is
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
end ampel_top;

architecture Structural of ampel_top is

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


signal myclk_100kHz : std_logic;


signal auto_rot      : std_logic;
signal auto_gelb     : std_logic;
signal auto_gruen    : std_logic;
signal fg_rot        : std_logic;
signal fg_gruen      : std_logic;
signal fg_anfordern  : std_logic;

begin

inst_100kHz_generator : entity work.clk_100m_to_100k
port map (
  clk_in_100m  => CLK100MHZ,
  rst          => '0',
  clk_out_100k => myclk_100kHz,
  locked       => open 
);


input_in_process : process (myclk_100kHz)
begin
  if (rising_edge(myclk_100kHz)) then
    fg_anfordern <= btn(0);
  end if;
end process;


--inst_mmcm_clk : mmcm_clk
--   port map ( 
--  -- Clock out ports  
--   clk_out1 => myclk100,
--   clk_out2 => myclk10,
--  -- Status and control signals                
--   reset => '0',
--   locked => open,
--   -- Clock in ports
--   clk_in1 => CLK100MHZ
-- );


inst_ampel : entity work.ampelsteuerung
    port map (
        clk           => myclk_100kHz,
        reset         => '0',
        fg_anfordern  => fg_anfordern,
        auto_rot      => auto_rot,
        auto_gelb     => auto_gelb,
        auto_gruen    => auto_gruen,
        fg_rot        => fg_rot,
        fg_gruen      => fg_gruen
);

led    <= "0000";
led3_r <= auto_rot;
led3_g <= '0';
led3_b <= '0';
led2_r <= auto_gelb;
led2_g <= auto_gelb;
led2_b <= '0';
led1_r <= '0';
led1_g <= auto_gruen;
led1_b <= '0';
led0_r <= fg_rot;
led0_g <= fg_gruen;
led0_b <= '0';

--led1_r <= mysig1;
led3_r <= auto_rot;
led2_r <= auto_gelb;
led2_g <= auto_gelb;
led1_g <= auto_gruen;

led0_r <= fg_rot;
led0_g <= fg_gruen;

end Structural;
