library ieee;
use ieee.std_logic_1164.all;

entity my_mux21 is
    port (
        a, b, s: in std_logic;
        y: out std_logic
    );
end my_mux21;

architecture st of my_mux21 is
begin
    with s select
        y <= a when '0',
             b when others;
end st;
