library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity codeschloss_test is
    port (
        clk_ext   : in  std_logic; -- Takteingang
        button0   : in  std_logic; -- Taster für '0'
        button1   : in  std_logic; -- Taster für '1'
        y         : out std_logic; -- Ausgang
        state_o   : out std_logic_vector(2 downto 0)  --Zustandsausgabe; für Debugging-Zwecke
    );
end codeschloss_test;

architecture structure of codeschloss_test is
    signal state, next_state : std_logic_vector(2 downto 0); -- Zustände
    signal clk   : std_logic; -- Takt
    signal code_input : std_logic := '0'; --aktueller Codeeingang

begin

    -- Speichern der letzten gedrückten Taste mit RS-FlipFlop (!!! Inferring Latch !!!)
    process(button0, button1)
    begin
        if (button1 = '1' and button0 = '0') then
            code_input  <= '1';
        elsif (button1 = '0' and button0 = '1') then
            code_input  <= '0';
        --else
        --    code_input  <= code_input;
        end if;
    end process;
    
    -- Takterzeugung beim Loslassen (!!! Gated Clock !!!)
    --clk <= not(button0 or button1);
    
    process(clk_ext)
    begin
      if rising_edge(clk_ext) then
         clk <= not(button0 or button1);
      end if;
    end process;

    -- Zustandsspeicher
    mem_inst: entity work.mem
        port map (
            clk        => clk,
            en         => '1',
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