library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity codeschloss_adv is
    port (
        clk       : in  std_logic; -- Takteingang (z.B. 10MHz)
        button0   : in  std_logic; -- Taster für '0'
        button1   : in  std_logic; -- Taster für '1'
        y         : out std_logic; -- Ausgang
        state_o   : out std_logic_vector(2 downto 0)  --Zustandsausgabe; für Debugging-Zwecke
    );
end codeschloss_adv;

architecture structure of codeschloss_adv is
    signal state, next_state  : std_logic_vector(2 downto 0) := "000"; -- Zustände
    signal button_pressed     : std_logic := '0'; -- Speichert, ob mind. eine Taste gedrückt
    signal button_released_ev : std_logic := '0'; -- Loslassereignis; '1' für genau ein Takt, wenn Taste losgelassen wird 
    signal code_input         : std_logic := '0'; -- aktueller Codeeingang (Wertigkeit '0' oder '1' der letzten gedrückte Taste)

begin
    process(clk)
    begin
        if rising_edge(clk) then
          
          -- Zuletzt gedrückte Taste merken
          if (button1 = '1' and button0 = '0') then
              code_input  <= '1';
          elsif (button1 = '0' and button0 = '1') then
              code_input  <= '0';
          else  
             code_input <= code_input;
          end if;
        
          button_pressed <= (button0 or button1);
          -- Enable des Zustandsübergangs beim Loslassen (im letzten Takt gedrückt; jetzt nicht mehr) 
          button_released_ev <= (not(button0 or button1)) and button_pressed;
        end if;
    end process;
    
    -- Zustandsspeicher
    mem_inst: entity work.mem
        port map (
            clk        => clk,
            en         => button_released_ev, -- "enable" -> Zustandsübergang nur, wenn Taster losgelassen
            next_state => next_state,
            state      => state
        );

    -- Zustandsübergangsfunktion
    delta_inst: entity work.delta
        port map (
            q => state,
            e => code_input,
            d => next_state
        );

    -- Ausgangsfunktion
    omega_inst: entity work.omega
        port map (
            q => state,
            e => code_input,
            y => y
        );
        
    state_o <= state;        

end structure;