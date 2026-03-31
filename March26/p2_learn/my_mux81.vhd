library ieee;
use ieee.std_logic_1164.all;

entity my_mux81 is
    port (
        a, b, c, d, e, f, g, h: in std_logic;
        s: in std_logic_vector(2 downto 0);
        y: out std_logic
    );
end my_mux81;

architecture struct of my_mux81 is
begin
    with s select
        y <= a when "000",
             b when "001",
             c when "010",
             d when "011",
             e when "100",
             f when "101",
             g when "110",
             h when others;
end struct;