----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/28/2026 04:30:39 PM
-- Design Name: 
-- Module Name: hazard_control - Behavioral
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

entity hazard_control is
  Port (
    reg_src_1_ex: in std_logic_vector(4 downto 0);
    reg_src_2_ex: in std_logic_vector(4 downto 0);
    reg_dest_mem: in std_logic_vector(4 downto 0);
    reg_dest_wb: in std_logic_vector(4 downto 0);
    reg_write_wb: in std_logic;
    reg_write_mem: in std_logic;
    
    frwd_a: out std_logic_vector(1 downto 0);
    frwd_b: out std_logic_vector(1 downto 0)
   );

end hazard_control;

architecture Behavioral of hazard_control is

begin
    frwd_a <=   "01" when (reg_write_mem = '1' and reg_dest_mem /= "00000" and reg_dest_mem = reg_src_1_ex) else
                 "10" when (reg_write_wb = '1' and reg_dest_wb /= "00000" and reg_dest_wb = reg_src_1_ex) else
                 "00";

    frwd_b <=  "01" when (reg_write_mem = '1' and reg_dest_mem /= "00000" and reg_dest_mem = reg_src_2_ex) else
                 "10" when (reg_write_wb = '1' and reg_dest_wb /= "00000" and reg_dest_wb = reg_src_2_ex) else
                 "00";

end Behavioral;
