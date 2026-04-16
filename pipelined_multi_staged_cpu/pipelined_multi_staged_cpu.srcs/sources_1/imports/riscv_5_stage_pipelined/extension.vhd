----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.12.2025 18:08:28
-- Design Name: 
-- Module Name: extension - Behavioral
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
use work.isa_riscv.ALL;
use work.riscv_cpu_pkg.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity extension is
    generic(
        bits: integer:=32
    );
  Port ( 
        imm_code: in std_logic_vector(2 downto 0);
        unextended: in std_logic_vector(31 downto 7);
        funct3: in std_logic_vector(14 downto 12);
        extended: out std_logic_vector(31 downto 0)
  
  );
end extension;

architecture Behavioral of extension is

begin
       process(unextended, imm_code) begin
       extended<=(others=>unextended(bits-1));
            case(imm_code) is
            --I type shamt
               when "000"=>
                    extended(4 downto 0)<= unextended(24 downto 20);
            --I type
               when "001"=>
                    extended(11 downto 0)<=unextended(31 downto 20);
               when "010"=>
--                    case funct3 is
--                        when "000" =>
                            extended(bits-1 downto 10)<=(others=>unextended(31));
                            extended(11 downto 5)<=unextended(31 downto 25);
                            extended(4 downto 0)<=unextended(11 downto 7);
                    
               when "011"=>
                    extended(bits-1 downto 12)<=(others=>unextended(31));
                    extended(11 downto 0)<=unextended(31 downto 20);
               when "100"=>
                    extended(12)<=unextended(31);
                    extended(11)<=unextended(8);
                    extended(10 downto 5)<=unextended(30 downto 25);
                    extended(4 downto 1)<=unextended(11 downto 8);
                    extended(0)<='0';
               when "101"=>
                    extended(20)<=unextended(31);
                    extended(19 downto 12)<=unextended(19 downto 12);
                    extended(11)<=unextended(20);
                    extended(10  downto 1)<=unextended(30 downto 21);
                    extended(0)<='0';
                when "110"=>
                    extended(31 downto 12)<=unextended(31 downto 12);
                    extended(11 downto 0)<= (others=>'0');
               when others=>
                    extended(31 downto 0)<= (others=>'0');
            end case; 
       end process;

end Behavioral;
