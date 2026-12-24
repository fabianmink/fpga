library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debounce is
    generic (
        DEBOUNCE_TIME : integer := 100000
    );
    Port (
        clk     : in  std_logic;
        key_in  : in  std_logic;
        key_out : out std_logic
    );
end debounce;

architecture Behavioral of debounce is

    --constant DEBOUNCE_TIME : integer := 100000; -- Beispiel: für 10 ms bei 10 MHz Takt

    signal key_sync_0 : std_logic := '0';
    signal key_sync_1 : std_logic := '0';
    signal key_reg    : std_logic := '0';
    signal counter    : integer range 0 to DEBOUNCE_TIME := 0;

begin

    -- Doppelte Synchronisierung des asynchronen Signals
    process(clk)
    begin
        if rising_edge(clk) then
            key_sync_0 <= key_in;
            key_sync_1 <= key_sync_0;
        end if;
    end process;

    -- Entprell-Logik
    process(clk)
    begin
        if rising_edge(clk) then
            if key_sync_1 = key_reg then
                counter <= 0;
            else
                counter <= counter + 1;
                if counter = DEBOUNCE_TIME then
                    key_reg <= key_sync_1;
                    counter <= 0;
                end if;
            end if;
        end if;
    end process;

    key_out <= key_reg;

end Behavioral;