            ----------------------------------------------------------------------------------
            -- Company: 
            -- Engineer: 
            -- 
            -- Create Date: 02.12.2025 17:04:17
            -- Design Name: 
            -- Module Name: cputb - Behavioral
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
                    use IEEE.numeric_std.ALL;

            -- Uncomment the following library declaration if using
            -- arithmetic functions with Signed or Unsigned values
            --use IEEE.NUMERIC_STD.ALL;
            
            -- Uncomment the following library declaration if instantiating
            -- any Xilinx leaf cells in this code.
            --library UNISIM;
            --use UNISIM.VComponents.all;
            
            entity cputb is
            --  Port ( );
            generic(
            bits: integer:=32;
            inst_mem_size: integer:=128;
            inst_word_size: integer:= 32;
            data_mem_size: integer:=256;
            data_word_size: integer:= 32;
            reg_file_mem_size: integer:=32;
            reg_file_word_size: integer:= 32
            );
            
            end cputb;
            
            architecture Behavioral of cputb is
            
            
            signal rst : std_logic :='1';
            signal clk : std_logic := '0';
            signal clk_inst_mem: std_logic :='0';
            signal inst_mem_data_in:   std_logic_vector(bits-1 downto 0):=(others=>'0');
            signal inst_mem_addr_in:   std_logic_vector(log2(inst_mem_size)-1 downto 0):=(others=>'0');
            signal RESULT:   std_logic_vector(bits-1 downto 0);
            constant CLK_PERIOD : time := 10 ns;
            constant RST_CYCLES : integer := 3;

            begin
            
            -- Clock generation (100 MHz)
--            clk <= not clk after CLK_PERIOD/2;
            -- Reset generation
            process
            begin
                for i in 0 to 25 loop  -- 29 cycles
                        clk <= '0';
                        wait for CLK_PERIOD/2;
                        clk <= '1';
                        wait for CLK_PERIOD/2;

                    end loop;
               
                wait; -- stop simulation
            end process;
            stim_process : process
            begin
             -- Apply Reset for 2 cycles
                rst <= '1';
             wait for CLK_PERIOD / 2;
             rst <= '0';
             wait;
             wait;
            end process;
            CPU : entity work.multi_stage_cpu
            port map(
                clk=>clk,
                rst=>rst,
                RESULT=>RESULT
            );
            
            
            end Behavioral;
