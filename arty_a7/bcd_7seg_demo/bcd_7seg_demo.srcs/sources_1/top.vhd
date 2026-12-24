library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top is
  Port (
    sw  : in std_logic_vector(3 downto 0);
    led2_g : out std_logic
   );
end top;

architecture Structural of top is

begin

inst_bcd : entity work.bcd_7seg
   
   port map (
     x0 => sw(0),
     x1 => sw(1),
     x2 => sw(2),
     x3 => sw(3),
     g => led2_g
   );

end Structural;
