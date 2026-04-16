----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/13/2026 05:39:31 PM
-- Design Name: 
-- Module Name: camera_sim - Behavioral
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
use ieee.numeric_std.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity camera_sim is
  Port ( 
    clk10: in std_logic;
    addr: out std_logic_vector(12 downto 0);
    data: out std_logic_vector(15 downto 0);
    w_en: out std_logic
  
  
  );
end camera_sim;

architecture Behavioral of camera_sim is
    signal  addr_reg:  std_logic_vector(12 downto 0):=(others=>'0');
   signal data_reg:  std_logic_vector(15 downto 0):=(others=>'0');
   signal count: std_logic_vector(23 downto 0):=(others=>'0');
   signal max: integer:= 2500000;
   signal w_en_reg: std_logic;
begin
    addr<=addr_reg;
    data<=data_reg;
    w_en<=w_en_reg;
    process(clk10) begin
        w_en_reg<='0';
        if rising_edge(clk10) then
            if to_integer(unsigned(count)) = max then
                count<=(others=>'0');
                data_reg<= std_logic_vector(unsigned(data_reg)+8);
            else 
                count<=std_logic_vector(unsigned(count)+1);
            end if;
            
            addr_reg<=std_logic_vector(unsigned(addr_reg)+1);
            w_en_reg<='1';
        end if;
    end process;
end Behavioral;
