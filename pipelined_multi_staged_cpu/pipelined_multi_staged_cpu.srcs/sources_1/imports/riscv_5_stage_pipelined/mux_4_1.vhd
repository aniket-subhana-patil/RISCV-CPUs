----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/28/2026 05:14:40 PM
-- Design Name: 
-- Module Name: mux_4_1 - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux_4_1 is
--  Port ( );
    Port (
        a, b, c, d : in  std_logic_vector(31 downto 0);
        sel        : in  std_logic_vector(1 downto 0);
        y          : out std_logic_vector(31 downto 0)
    );
end mux_4_1;

architecture Behavioral of mux_4_1 is

begin
    with sel select
        y <= a when "00",
             b when "01",
             c when "10",
             d when "11",
             a when others;

end Behavioral;
