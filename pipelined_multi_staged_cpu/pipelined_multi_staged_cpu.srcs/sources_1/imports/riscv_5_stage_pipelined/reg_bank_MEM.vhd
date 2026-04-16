----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/28/2026 03:03:25 PM
-- Design Name: 
-- Module Name: reg_bank_MEM - Behavioral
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

entity reg_bank_MEM is
--  Port ( );
    generic(
        bits: integer:=32
    );
    port(
        alu_port_c_ex: in std_logic_vector(bits-1 downto 0);
        write_data_ex: in std_logic_vector(bits-1 downto 0);
        pc_next_ex: in std_logic_vector(bits-1 downto 0);
        reg_write_ex: in std_logic;
        mem_write_ex: in std_logic;
        mem_read_ex: in std_logic;
        result_arc_ex: in std_logic_vector(1 downto 0);
        reg_dst_ex:in std_logic_vector(4 downto 0);
                funct_3_ex:in std_logic_vector(2 downto 0);
        rst: in std_logic;
        clk: in std_logic;

        alu_port_c_mem: out std_logic_vector(bits-1 downto 0);
        write_data_mem: out std_logic_vector(bits-1 downto 0);
        pc_next_mem: out std_logic_vector(bits-1 downto 0);
        reg_dst_mem:out std_logic_vector(4 downto 0);
        result_arc_mem: out std_logic_vector(1 downto 0);
        reg_write_mem: out std_logic;
        mem_write_mem: out std_logic;
        mem_read_mem: out std_logic;
         funct_3_mem: out std_logic_vector(2 downto 0)

    );
end reg_bank_MEM;

architecture Behavioral of reg_bank_MEM is

begin
    process(clk,rst,        reg_write_ex,
        result_arc_ex,
        mem_write_ex,
        alu_port_c_ex,
        write_data_ex,
        pc_next_ex,
        reg_dst_ex,mem_read_ex
        ) begin
        if rst='1' then
            reg_write_mem<='0';
            result_arc_mem<=(others=>'0');
            mem_write_mem<='0';
            alu_port_c_mem<=(others=>'0');
            write_data_mem<=(others=>'0');
            pc_next_mem<=(others=>'0');
            reg_dst_mem<=(others=>'0');
            mem_read_mem<='0';
            funct_3_mem<=(others=>'0');
        elsif rising_edge(clk) then
            reg_write_mem<=reg_write_ex;
            result_arc_mem<=result_arc_ex;
            mem_write_mem<=mem_write_ex;
            alu_port_c_mem<=alu_port_c_ex;
            write_data_mem<=write_data_ex;
            pc_next_mem<=pc_next_ex;
            reg_dst_mem<=reg_dst_ex;
            mem_read_mem<=mem_read_ex;
            funct_3_mem<=funct_3_ex;
        end if;
   end process;
end Behavioral;
