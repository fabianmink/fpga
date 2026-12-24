----------------------------------------------------------------------------------
-- Company: THM
-- Engineer: Fabian Mink
-- 
-- Create Date: 02.12.2026 10:22:39
-- Module Name: Ampel

----------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ampelsteuerung is
    port (
        clk           : in  std_logic;        -- Takt
        reset         : in  std_logic;        -- Asynchroner Reset
        fg_anfordern  : in  std_logic;        -- Fu?g?nger-Anforderung
        auto_rot      : out std_logic;
        auto_gelb     : out std_logic;
        auto_gruen    : out std_logic;
        fg_rot        : out std_logic;
        fg_gruen      : out std_logic
    );
end ampelsteuerung;

architecture verhalten of ampelsteuerung is

    -- Zust?nde definieren
    type t_zustand is (gruen, gelb, rot, rot_gelb);
    signal zustand, zustand_next : t_zustand;

    -- Konstante Wartezeiten (passend fuer 100 kHz)
    constant TIME_ROT      : unsigned(19 downto 0) := to_unsigned(1_000_000-1, 20);  -- 10s
    constant TIME_ROT_GELB : unsigned(19 downto 0) := to_unsigned(  100_000-1, 20);   -- 1s
    constant TIME_GELB     : unsigned(19 downto 0) := to_unsigned(  200_000-1, 20);   -- 2s

    signal timer        : unsigned(19 downto 0);

begin

    ------------------------------------------------
    -- Hauptprozess: Zustand & Timer steuern
    ------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            zustand <= gruen;     -- Start mit Autos gruen
            timer   <= (others => '0');
        elsif rising_edge(clk) then

            case zustand is
                ---------------------------------------------------------------------
                when gruen =>          -- Verbleibt unendlich, bis Fussg?nger anfordert
                    timer <= (others => '0');
                    if fg_anfordern = '1' then
                        zustand <= gelb;
                    else
                        zustand <= gruen;
                    end if;

                ---------------------------------------------------------------------
                when gelb =>
                    if timer < resize(TIME_GELB, timer'length) then
                        timer <= timer + 1;
                        zustand <= gelb;
                    else
                        timer <= (others => '0');
                        zustand <= rot;
                    end if;

                ---------------------------------------------------------------------
                when rot =>
                    if timer < resize(TIME_ROT, timer'length) then
                        timer <= timer + 1;
                        zustand <= rot;
                    else
                        timer <= (others => '0');
                        zustand <= rot_gelb;
                    end if;

                ---------------------------------------------------------------------
                when rot_gelb =>
                    if timer < resize(TIME_ROT_GELB, timer'length) then
                        timer <= timer + 1;
                        zustand <= rot_gelb;
                    else
                        timer <= (others => '0');
                        zustand <= gruen;
                    end if;

                when others =>
                    zustand <= gruen;
                    timer <= (others => '0');
            end case;
        end if;
    end process;

    ------------------------------------------------
    -- Ausg?nge schalten je nach Zustand
    ------------------------------------------------
    process(zustand)
    begin
        -- Default-Ausg?nge
        auto_rot   <= '0';
        auto_gelb  <= '0';
        auto_gruen <= '0';
        fg_rot     <= '1';
        fg_gruen   <= '0';

        case zustand is
            when gruen =>
                auto_gruen <= '1';
                fg_rot     <= '1';
                fg_gruen   <= '0';
            when gelb =>
                auto_gelb  <= '1';
                fg_rot     <= '1';
                fg_gruen   <= '0';
            when rot =>
                auto_rot   <= '1';
                fg_rot     <= '0';
                fg_gruen   <= '1';
            when rot_gelb =>
                auto_rot   <= '1';
                auto_gelb  <= '1';
                fg_rot     <= '1';
                fg_gruen   <= '0';
            when others =>
                null;
        end case;
    end process;

end verhalten;
