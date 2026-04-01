library ieee;
use ieee.std_logic_1164.all;

entity sevenseg_tb is
end sevenseg_tb;

architecture beh of sevenseg_tb is
    signal bcd: std_logic_vector(3 downto 0); -- default value
    signal seg: std_logic_vector(6 downto 0);
    signal en: std_logic := '1'; -- default value
begin
    uut: entity work.sevenseg
    port map (
        bcd => bcd,
        seg => seg,
        en => en
    );
    process
    begin
        wait for 100 ns; -- wait for global reset to finish
        bcd <= "0000"; wait for 20 ns;
        bcd <= "0001"; wait for 20 ns;
        bcd <= "0010"; wait for 20 ns;
        bcd <= "0011"; wait for 20 ns;
        bcd <= "0100"; wait for 20 ns;
        bcd <= "0101"; wait for 20 ns;
        bcd <= "0110"; wait for 20 ns;
        bcd <= "0111"; wait for 20 ns;
        bcd <= "1000"; wait for 20 ns;
        bcd <= "1001"; wait for 20 ns;
        bcd <= "1010"; wait for 20 ns; -- test default case
        -- test enable signal
        en <= '0'; bcd <= "0001"; wait for 20 ns;
        en <= '1'; bcd <= "0001"; wait for 20 ns;
    end process;
end beh;