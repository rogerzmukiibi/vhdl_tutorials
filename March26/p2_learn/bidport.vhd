library ieee;
use ieee.std_logic_1164.all;

entity bidport is 
    port (
        wdat: in std_logic_vector(3 downto 0);
        rdat: out std_logic_vector(3 downto 0);
        oe: in std_logic;
        data: inout std_logic_vector(3 downto 0)
    );
end bidport;

architecture struct of bidport is
begin
    data <= wdat when oe = '1' else (others => 'Z');
    rdat <= data when oe = '0' else (others => 'Z');
end struct;        