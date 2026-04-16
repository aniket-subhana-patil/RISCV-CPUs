library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg_bank_ID is
--  Port ( );
    generic(
        bits: integer:=32
    );
    port(
        inst_mem: in std_logic_vector(bits-1 downto 0);
        pc_current: in std_logic_vector(bits-1 downto 0);
        pc_next: in std_logic_vector(bits-1 downto 0);
        clk: in std_logic;
        rst: in std_logic;
        rst_jmp: in std_logic;
        inst_mem_id: out std_logic_vector(bits-1 downto 0);
        pc_current_id: out std_logic_vector(bits-1 downto 0);
        pc_next_id: out std_logic_vector(bits-1 downto 0)
    );
end reg_bank_ID;
architecture Behavioral of reg_bank_ID is
    
begin
    process(clk,rst,rst_jmp) begin
        if rst='1' then
                inst_mem_id<=(others=>'0');
                pc_current_id<=(others=>'0');
                pc_next_id<=(others=>'0');
        elsif rising_edge(clk) then
                if  rst_jmp='1' then
                    inst_mem_id<=(others=>'0');
                    pc_current_id<=(others=>'0');
                    pc_next_id<=(others=>'0');
                else
                    inst_mem_id<=inst_mem;
                    pc_current_id<=pc_current;
                    pc_next_id<=pc_next;
                 end if;
        end if;
    end process;

end Behavioral;