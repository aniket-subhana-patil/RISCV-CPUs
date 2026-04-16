library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_2_1 is
--  Port ( );
    Port (
        a   : in  std_logic_vector(31 downto 0);
        b   : in  std_logic_vector(31 downto 0);
        sel : in  STD_LOGIC;
        y   : out std_logic_vector(31 downto 0)
    );
end mux_2_1;

architecture Behavioral of mux_2_1 is
begin
    with sel select
        y <= a when '0',
             b when '1',
             a when others;
end Behavioral;