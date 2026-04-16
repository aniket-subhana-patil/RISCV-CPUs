----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.11.2025 13:23:29
-- Design Name: 
-- Module Name: reg_nxn - Behavioral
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

package riscv_cpu is
--  Port ( );
  constant width: integer:= 32;
  type reg is array (natural range <>) of std_logic_vector(width-1 downto 0);
	function log2 (x : positive) return natural;
end package riscv_cpu;

package body riscv_cpu is
	function log2 (x : positive) return natural is
		variable i : natural;
	begin
		i := 0;
		while (2**i < x) and i < 31 loop
			i := i+1;
		end loop;
		return i;
	end function;
end riscv_cpu;
