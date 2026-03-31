library ieee;
use ieee.std_logic_1164.all;

entity example is
    port (
        A, B, C: in std_logic;
        F: out std_logic
    );
end example;

architecture struct of example is
    signal x,y: std_logic;
begin
    x <= C nor B;
    y <= A and not(B);
    F <= not(x xor y);
end struct;

