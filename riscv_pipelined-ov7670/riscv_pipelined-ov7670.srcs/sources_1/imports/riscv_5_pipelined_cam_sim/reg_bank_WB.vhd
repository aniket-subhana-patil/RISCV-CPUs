----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/28/2026 03:05:01 PM
-- Design Name: 
-- Module Name: reg_bank_WB - Behavioral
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

entity reg_bank_WB is
--  Port ( );
    generic(
        bits: integer:=32
    );
    port(
        reg_write_mem: in std_logic;
        result_arc_mem: in std_logic_vector(1 downto 0);
        alu_port_c_mem: in std_logic_vector(bits-1 downto 0);
        read_data_mem: in std_logic_vector(bits-1 downto 0);
        pc_next_mem: in std_logic_vector(bits-1 downto 0);
        reg_dst_mem:in std_logic_vector(4 downto 0);
        clk: in std_logic;
        rst: in std_logic;
        
        reg_write_wb: out std_logic;
        result_arc_wb: out std_logic_vector(1 downto 0);
        alu_port_c_wb: out std_logic_vector(bits-1 downto 0);
        read_data_wb: out std_logic_vector(bits-1 downto 0);
        pc_next_wb: out std_logic_vector(bits-1 downto 0);
        reg_dst_wb:out std_logic_vector(4 downto 0)
        );
end reg_bank_WB;

architecture Behavioral of reg_bank_WB is

begin
   process(clk,rst,        reg_write_mem,
        result_arc_mem,
        alu_port_c_mem,
        read_data_mem,
        
        pc_next_mem,
        reg_dst_mem
        ) begin
        if rst='1' then
            reg_write_wb<='0';
            result_arc_wb<=(others=>'0');
            alu_port_c_wb<=(others=>'0');
            read_data_wb<=(others=>'0');
            pc_next_wb<=(others=>'0');
            reg_dst_wb<=(others=>'0');
        elsif rising_edge(clk) then
            reg_write_wb<=reg_write_mem;
        result_arc_wb<=result_arc_mem;
        alu_port_c_wb<=alu_port_c_mem;
        read_data_wb<=read_data_mem;
        pc_next_wb<=pc_next_mem;
        reg_dst_wb<=reg_dst_mem;
        end if;
   end process;

end Behavioral;
