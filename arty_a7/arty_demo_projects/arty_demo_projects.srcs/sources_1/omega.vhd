library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity omega is
    port (
        q : in std_logic_vector(2 downto 0);
        e : in std_logic;
        y : out std_logic
    );
end omega;

architecture behav of omega is
begin
    process(q, e)
    begin
        if ( (q(2) and q(0) and e) = '1') then
            y <= '1';
        else
            y <= '0';
        end if;
    end process;
end behav;