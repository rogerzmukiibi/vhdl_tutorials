library ieee;
use ieee.std_logic_1164.all;

entity sevenseg is
    port (
        bcd: in std_logic_vector(3 downto 0);
        seg: out std_logic_vector(6 downto 0);
        en: in std_logic
    );
end sevenseg;

architecture rtl of sevenseg is
    signal leds: std_logic_vector(6 downto 0);
begin
    seg <= leds when en = '1' else (others => '0');
    -- process(bcd)
    -- begin       
    --     with bcd select
    --         leds <= "1111110" when "0000", -- 0
    --                 "0110000" when "0001", -- 1
    --                 "1101101" when "0010", -- 2
    --                 "1110011" when "0011", -- 3
    --                 "0110011" when "0100", -- 4
    --                 "1011011" when "0101", -- 5
    --                 "1011111" when "0110", -- 6
    --                 "1110000" when "0111", -- 7
    --                 "1111111" when "1000", -- 8
    --                 "1111011" when "1001", -- 9
    --                 "0000001" when others; -- default to '-'
    -- end process;

    case_statement: process(bcd)
    begin
        case bcd is
            when "0000" => leds <= "1111110"; -- 0
            when "0001" => leds <= "0110000"; -- 1
            when "0010" => leds <= "1101101"; -- 2
            when "0011" => leds <= "1110011"; -- 3
            when "0100" => leds <= "0110011"; -- 4
            when "0101" => leds <= "1011011"; -- 5
            when "0110" => leds <= "1011111"; -- 6
            when "0111" => leds <= "1110000"; -- 7
            when "1000" => leds <= "1111111"; -- 8
            when "1001" => leds <= "1111011"; -- 9
            when others => leds <= "0000001"; -- default to '-'
        end case;
    end process case_statement;
end rtl;
