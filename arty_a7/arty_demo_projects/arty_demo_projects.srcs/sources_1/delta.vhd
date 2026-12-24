library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity delta is
    port (
        q : in std_logic_vector(2 downto 0);
        e : in std_logic;
        d : out std_logic_vector(2 downto 0)
    );
end delta;

architecture behav of delta is
begin
    d(0) <=  ((not q(0)) and (not q(1)) and (not e) )  or   ((not q(0)) and q(1) and e);
    d(1) <=  ((not q(0)) and q(1) and e)               or   (q(0) and (not q(1)) and (not q(2)) and e);
    d(2) <=  ((not q(0)) and q(2) and (not e))         or   (q(0) and q(1) and (not e));
end behav;