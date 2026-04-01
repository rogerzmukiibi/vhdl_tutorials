library ieee;
use ieee.std_logic_1164.all;

entity my_addsub is
    port (
        addsub: in std_logic; -- 0 for add, 1 for sub
        x, y: in std_logic_vector(3 downto 0);
        s: out std_logic_vector(3 downto 0);
        cout, overflow: out std_logic
    ); 
end my_addsub;

architecture struct of my_addsub is
    
    component fulladd
        port (
            cin, x, y: in std_logic;
            s, cout: out std_logic
        );
    end component;

    signal c: std_logic_vector(4 downto 0); -- carry signals
    signal yt: std_logic_vector(3 downto 0); -- modified y for subtraction

begin
    c(0) <= addsub; 
    cout <= c(4);
    
    yt(0) <= y(0) xor addsub;
    yt(1) <= y(1) xor addsub;
    yt(2) <= y(2) xor addsub;
    yt(3) <= y(3) xor addsub;

    f0: fulladd port map (cin=>c(0), x=>x(0), y=>yt(0), s=>s(0), cout=>c(1));
    f1: fulladd port map (cin=>c(1), x=>x(1), y=>yt(1), s=>s(1), cout=>c(2));
    f2: fulladd port map (cin=>c(2), x=>x(2), y=>yt(2), s=>s(2), cout=>c(3));
    f3: fulladd port map (cin=>c(3), x=>x(3), y=>yt(3), s=>s(3), cout=>c(4));

    overflow <= c(3) xor c(4); -- overflow occurs if carry into MSB differs from carry out of MSB

end struct;

