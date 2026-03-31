library ieee;
use ieee.std_logic_1164.all;

entity example_tb is
end example_tb;

architecture behavior of example_tb is
    component example
        port (
            A, B, C: in std_logic;
            F: out std_logic
        );
    end component;
    -- Inputs
    signal A : std_logic := '0'; -- default value
    signal B : std_logic := '0'; -- default value
    signal C : std_logic := '0'; -- default value
    -- Output
    signal F : std_logic;
begin
    -- Instantiate the Unit Under Test (UUT)
    uut: example port map (
        A => A,
        B => B,
        C => C,
        F => F
    );

    -- Stimulus process
    stim_proc: process
    begin
        wait for 100 ns; -- wait for global reset to finish
        -- stimuli:
        A <= '0'; B <= '0'; C <= '0'; wait for 20 ns;
        A <= '0'; B <= '0'; C <= '1'; wait for 20 ns;
        A <= '0'; B <= '1'; C <= '0'; wait for 20 ns;
        A <= '0'; B <= '1'; C <= '1'; wait for 20 ns;
        A <= '1'; B <= '0'; C <= '0'; wait for 20 ns;
        A <= '1'; B <= '0'; C <= '1'; wait for 20 ns;
        A <= '1'; B <= '1'; C <= '0'; wait for 20 ns;
        A <= '1'; B <= '1'; C <= '1'; wait for 20 ns;
        wait; 
    end process;
end;
