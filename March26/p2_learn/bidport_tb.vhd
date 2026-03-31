library ieee;
use ieee.std_logic_1164.all;

entity bidport_tb is
end bidport_tb;

architecture struct of bidport_tb is
    signal wdat: std_logic_vector(3 downto 0);
    signal rdat: std_logic_vector(3 downto 0);
    signal oe: std_logic;
    signal data: std_logic_vector(3 downto 0);
begin
    uut: entity work.bidport
    port map (
        wdat => wdat,
        rdat => rdat,
        oe => oe,
        data => data
    );
    process
    begin
        data <= "ZZZZ"; wait for 100 ns; -- wait for global reset to finish
        oe <= '0'; wdat <= x"A"; data <= "ZZZZ"; wait for 20 ns;
        oe <= '1'; data <= x"E"; wait for 20 ns;
        oe <= '0'; wdat <= x"9"; data <= "ZZZZ"; wait for 20 ns;
        oe <= '1'; data <= x"3"; wait for 20 ns;
                data <= x"C"; wait;
    end process;
end; -- struct