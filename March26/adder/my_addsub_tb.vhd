library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;

entity tb_my_addsub is
    generic (
        n: integer:= 4
    );
end tb_my_addsub;

architecture structure of tb_my_addsub is
    component my_addsub
        port (
            addsub  : in std_logic; 
            x, y    : in std_logic_vector(n-1 downto 0);
            s       : out std_logic_vector(n-1 downto 0);
            cout    : out std_logic;
            overflow: out std_logic
        );
    end component;

    signal addsub: std_logic:= '0';
    signal x, y: std_logic_vector(n-1 downto 0):= (others => '0');

    signal s: std_logic_vector(n-1 downto 0);
    signal cout, overflow: std_logic;

begin
    uut: my_addsub port map (addsub=>addsub, x=>x, y=>y, s=>s, cout=>cout, overflow=>overflow);

    st: process
    begin
        wait for 10 ns;
        -- Test addition
        addsub <= '0'; 
        gi: for i in 0 to 2**n-1 loop
            y <= conv_std_logic_vector(i, n); -- y takes all values from 0 to n
            gj: for j in 0 to 2**n-1 loop
                x <= conv_std_logic_vector(j, n); -- x takes all values from 0 to n
                wait for 5 ns;
            end loop gj;
        end loop gi;

        -- Test subtraction
        addsub <= '1';
        gi_sub: for i in 0 to 2**n-1 loop
            y <= conv_std_logic_vector(i, n); -- y takes all values from 0 to n
            gj_sub: for j in 0 to 2**n-1 loop
                x <= conv_std_logic_vector(j, n); -- x takes all values from 0 to n
                wait for 5 ns;
            end loop gj_sub;
        end loop gi_sub;   
    
    end process st;
end structure;