library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity bcd_7seg is
  Port (
    x0  : in std_logic;
    x1  : in std_logic;
    x2  : in std_logic;
    x3  : in std_logic;
    g   : out std_logic
  );
end bcd_7seg;

architecture Behavioral of bcd_7seg is

begin
  g <= (x1 or x2 or x3) and
       (not (x0 and x1 and x2));

end Behavioral;

