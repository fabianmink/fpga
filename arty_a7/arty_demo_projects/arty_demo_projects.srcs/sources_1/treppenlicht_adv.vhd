library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity treppenlicht_adv is
    generic (
        TIME_EIN : unsigned(23 downto 0) := to_unsigned(1_000_000-1, 24)
    );
    port (
        clk           : in  std_logic;
        taste         : in  std_logic;
        aus           : in  std_logic;
        licht         : out std_logic
    );
end treppenlicht_adv;

architecture verhalten of treppenlicht_adv is

    -- Zustand definieren (1 bit)
    signal zustand : std_logic := '0';

    -- Ein Zähler, so groß wie nötig (24 Bit = 0 - 16777215 -> max. 167s bei 100 kHz)
    signal timer : unsigned(23 downto 0) := to_unsigned(0, 24);
    
    -- Konstante Wartezeiten (passend für 100kHz)
    --constant TIME_EIN      : unsigned(23 downto 0) := to_unsigned(1_000_000-1, 24);  -- 10s (bei 100kHz)

begin

process(clk)
begin
  if rising_edge(clk) then
     if zustand = '1' then
       if timer < TIME_EIN then
         timer <= timer + 1;
       else
         zustand <= '0';
       end if;
     end if;
     if taste = '1' then
        zustand <= '1';
        timer <= (others => '0');
     end if;
     if aus = '1' then
        zustand <= '0';
     end if;
  end if; --rising_edge(clk)
end process;

licht <= zustand;

end verhalten;
