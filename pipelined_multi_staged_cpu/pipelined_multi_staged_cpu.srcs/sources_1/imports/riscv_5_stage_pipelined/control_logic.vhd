----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.11.2025 15:52:06
-- Design Name: 
-- Module Name: control_logic - Behavioral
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
use IEEE.numeric_std.ALL;
use work.isa_riscv.ALL;
use work.riscv_cpu_pkg.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity control_logic is
--  Port ( );
    generic(
        bits: integer:=32
    );
        port(
--    control_deciding_connections: in std_logic_vector(bits-1 downto 0);

    op: in std_logic_vector(6 downto 0);
    funct3: in std_logic_vector(14 downto 12);
    funct7: in std_logic;    
    
    
    op_code: out std_logic_vector(3 downto 0);
    reg_write: out std_logic;
    alu_src: out std_logic;
    pc_imm_src: out std_logic_vector(1 downto 0);
    mem_read: out std_logic;
    mem_write: out std_logic;
    branch: out std_logic;
    jump: out std_logic;
--    mem_to_reg: out std_logic;
--    pc_to_reg: out std_logic;

    reg_src: out std_logic_vector(1 downto 0);
    imm_code: out std_logic_vector(2 downto 0);

    funct_3: out std_logic_vector(2 downto 0)

);
end control_logic;

architecture Behavioral of control_logic is
    signal cntrl: std_logic_vector(10 downto 0);
begin
   process(op, funct3, funct7) begin
    op_code<=opcode_ADD;
     reg_write<='0';
     alu_src<='0';
     mem_read<='0';
     mem_write<='0';
     branch<='0';
     jump<='0';
     reg_src<=(others=>'0');
     imm_code<=(others=>'0');
     funct_3<="111";
     pc_imm_src<=(others=>'0');
        case(op) is
             when op_OP=>
                op_code<= funct7 & funct3;
                reg_write <='1';
                reg_src<="00";
             when op_IMM =>
                op_code<= "0" & funct3;
                alu_src<='1';
                reg_write<='1';
                reg_src<="00";
                if(signed(op(1 downto 0))="01") then
                    imm_code<="000";
                else 
                    imm_code<="001";
                end if;
             when op_STORE =>
                op_code<= opcode_ADD;
                mem_write<='1';
                alu_src<='1';
                imm_code<="010";
                funct_3<=funct3;

             when op_LOAD => 
                op_code<=opcode_ADD;
                mem_read<='1';
                alu_src<='1';
                reg_src<="01";
                reg_write<='1';
                imm_code<="011";
                funct_3<=funct3;

             when op_BRANCH =>
                op_code<=  opcode_SUB;
                branch<='1';
                imm_code<="100";
                funct_3<=funct3;
                case funct3 is
                    when func_BEQ =>
                        op_code<=  opcode_SUB;
--                        zero_flag_selector<="000";
                    when func_BNE =>
                        op_code<=  opcode_SUB;
--                        zero_flag_selector<="001";
                    when func_BLT =>
                        op_code<=  opcode_SLT;
--                        zero_flag_selector<="010";
                    when func_BGE =>
                        op_code<=  opcode_SLT;
--                        zero_flag_selector<="011";
                    when func_BLTU =>
                        op_code<=  opcode_SLTU;
--                        zero_flag_selector<="100";
                    when func_BGEU =>
                        op_code<=  opcode_SLTU;
--                        zero_flag_selector<="101";
                    when others =>
                        op_code<=  opcode_ADD;
--                        zero_flag_selector<="000";
                    end case;
             when op_JAL =>
                op_code<=opcode_ADD;
                jump<='1';
                reg_write<='1';
                pc_imm_src<="01";
                alu_src<='1';
                reg_src<="10"; 
                imm_code<="101";          
            when op_JALR =>
                op_code<=opcode_ADD;
                jump<='1';
                reg_write<='1';
                reg_src<="10";
                imm_code<="011";
                alu_src<='1';
--             when op_AUIPC =>
--                op_code<=opcode_ADD;
--                reg_write<='1';
             when op_AUIPC =>
                op_code<=opcode_ADD;
                reg_write<='1';
                reg_src<="00";
                imm_code<="110";
                alu_src<='1';
                pc_imm_src<="01";
             when op_LUI =>
                op_code<=opcode_ADD;
                reg_write<='1';
                reg_src<="00";
                imm_code<="110";
                alu_src<='1';
                pc_imm_src<="10";
             when others =>
                 op_code<=opcode_ADD;
                 reg_write<='0';
                 alu_src<='0';
                 mem_read<='0';
                 mem_write<='0';
                 branch<='0';
                 jump<='0';
                 reg_src<=(others=>'0');
                 imm_code<=(others=>'0');
                 pc_imm_src<=(others=>'0');

        end case;
   end process;

end Behavioral;
