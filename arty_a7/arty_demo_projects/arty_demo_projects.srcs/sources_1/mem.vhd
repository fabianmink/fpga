library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mem is
    port (
        clk        : in std_logic;
        en         : in std_logic;  --Enable; Zustandübergang nur, wenn aktiv 
        next_state : in std_logic_vector(2 downto 0);
        state      : out std_logic_vector(2 downto 0)
    );
end mem;

architecture behav of mem is
    signal state_reg : std_logic_vector(2 downto 0);
begin
    process(clk)
    begin
        if rising_edge(clk) then
            --state_reg <= next_state;  -- ALT: Falls kein "en"-Eingang, immer Übergang in den nächsten Zustand
            state_reg <= state_reg;     -- NEU: Mit "en": Zustandsübergang nur, wenn "en" gesetzt
            if(en = '1') then 
              state_reg <= next_state;
            end if;
        end if;
    end process;
    
    state <= state_reg;
    
end behav;