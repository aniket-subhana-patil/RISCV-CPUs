library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg_bank_EX is
--  Port ( );
    generic(
        bits: integer:=32
    );
    port(
        pc_current_id: in std_logic_vector(bits-1 downto 0);
        pc_next_id: in std_logic_vector(bits-1 downto 0);
        extended_id:  in std_logic_vector(bits-1 downto 0);
        reg_data_1_id:  in std_logic_vector(bits-1 downto 0);
        reg_data_2_id:  in std_logic_vector(bits-1 downto 0);
        reg_src_1_id: in std_logic_vector(4 downto 0);
        reg_src_2_id:in std_logic_vector(4 downto 0);
        reg_dst_id:in std_logic_vector(4 downto 0);
        reg_write_id: in std_logic;
        result_arc_id: in std_logic_vector(1 downto 0);
        mem_write_id: in std_logic;
        mem_read_id: in std_logic;
        jump_id: in std_logic;
        branch_id: in std_logic;
        alu_control_id: in std_logic_vector(3 downto 0);        
        alu_src_id: in std_logic;
        pc_imm_src_id:  in std_logic_vector(1 downto 0);
        funct_3_id: in std_logic_vector(2 downto 0);     
        clk: in std_logic;
        rst: in std_logic;
        rst_jmp: in std_logic;
        pc_current_ex: out std_logic_vector(bits-1 downto 0);
        pc_next_ex: out std_logic_vector(bits-1 downto 0);
        extended_ex: out std_logic_vector(bits-1 downto 0);
        reg_src_1_ex: out std_logic_vector(4 downto 0);
        reg_src_2_ex: out std_logic_vector(4 downto 0);
        reg_data_1_ex:  out std_logic_vector(bits-1 downto 0);
        reg_data_2_ex:  out std_logic_vector(bits-1 downto 0);
        reg_dst_ex: out std_logic_vector(4 downto 0);
        reg_write_ex: out std_logic;
        result_arc_ex: out std_logic_vector(1 downto 0);
        mem_write_ex: out std_logic;
        mem_read_ex: out std_logic;
        jump_ex: out std_logic;
        branch_ex: out std_logic;
        alu_control_ex: out std_logic_vector(3 downto 0);        
        alu_src_ex: out std_logic;
        pc_imm_src_ex:  out std_logic_vector(1 downto 0);
                funct_3_ex: out std_logic_vector(2 downto 0)

       );
end reg_bank_EX;
architecture Behavioral of reg_bank_EX is

begin
    process(clk,pc_current_id,pc_next_id,extended_id,
        reg_src_1_id,
        reg_src_2_id,
        reg_data_1_id,
        reg_data_2_id,
        reg_dst_id,
        reg_write_id,
        result_arc_id,
        mem_write_id,
        mem_read_id,
        jump_id,
        branch_id,
        alu_control_id,
        alu_src_id) begin
            if rst='1' then
            pc_current_ex<=(others=>'0');
            pc_next_ex<=(others=>'0');
            extended_ex<=(others=>'0');
            reg_src_1_ex<=(others=>'0');
            reg_src_2_ex<=(others=>'0');
            reg_data_1_ex<=(others=>'0');
            reg_data_2_ex<=(others=>'0');
            reg_dst_ex<=(others=>'0');
            reg_write_ex<='0';
            mem_read_ex<='0';
            result_arc_ex<=(others=>'0');
            mem_write_ex<=mem_write_id;
            jump_ex<='0';
            branch_ex<='0';
            alu_control_ex<=(others=>'0');
            alu_src_ex<='0';
            pc_imm_src_ex<=(others=>'0');
            funct_3_ex<=(others=>'0');
            elsif rising_edge(clk) then
                if rst_jmp='1' then
                        pc_current_ex<=(others=>'0');
                        pc_next_ex<=(others=>'0');
                        extended_ex<=(others=>'0');
                        reg_src_1_ex<=(others=>'0');
                        reg_src_2_ex<=(others=>'0');
                        reg_data_1_ex<=(others=>'0');
                        reg_data_2_ex<=(others=>'0');
                        reg_dst_ex<=(others=>'0');
                        reg_write_ex<='0';
                        mem_read_ex<='0';
                        result_arc_ex<=(others=>'0');
                        mem_write_ex<=mem_write_id;
                        jump_ex<='0';
                        branch_ex<='0';
                        alu_control_ex<=(others=>'0');
                        alu_src_ex<='0';
                        pc_imm_src_ex<=(others=>'0');
                        funct_3_ex<=(others=>'0');
            else
                pc_current_ex<=pc_current_id;
                pc_next_ex<=pc_next_id;
                extended_ex<=extended_id;
                reg_src_1_ex<=reg_src_1_id;
                reg_src_2_ex<=reg_src_2_id;
                reg_data_1_ex<=reg_data_1_id;
                reg_data_2_ex<=reg_data_2_id;
                reg_dst_ex<=reg_dst_id;
                reg_write_ex<=reg_write_id;
                mem_read_ex<=mem_read_id;
                result_arc_ex<=result_arc_id;
                mem_write_ex<=mem_write_id;
                jump_ex<=jump_id;
                branch_ex<=branch_id;
                alu_control_ex<=alu_control_id;
                alu_src_ex<=alu_src_id;
                pc_imm_src_ex<=pc_imm_src_id;
                funct_3_ex<=funct_3_id;
                end if;
        end if;
   end process;
end Behavioral;