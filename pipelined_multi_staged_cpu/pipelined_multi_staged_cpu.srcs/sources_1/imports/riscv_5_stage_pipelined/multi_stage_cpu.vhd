        ----------------------------------------------------------------------------------
        -- Company: 
        -- Engineer: 
        -- 
        -- Create Date: 03/01/2026 12:38:51 PM
        -- Design Name: 
        -- Module Name: multi_stage_cpu - Behavioral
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
        
        entity multi_stage_cpu is
        generic (
            bits: integer:=32;
            inst_mem_size: integer:=128;
            inst_word_size: integer:= 32;
            data_mem_size: integer:=256;
            data_word_size: integer:= 32;
            reg_file_mem_size: integer:=32;
            reg_file_word_size: integer:= 32        
        );
        Port (
            rst: in std_logic;
            clk: in std_logic;
            RESULT: out std_logic_vector(bits-1 downto 0)
--            hsync   : out STD_LOGIC;
--            vsync   : out STD_LOGIC;
--            vga_r   : out STD_LOGIC_VECTOR(3 downto 0);
--            vga_g   : out STD_LOGIC_VECTOR(3 downto 0);
--            vga_b   : out STD_LOGIC_VECTOR(3 downto 0)
        );
        end multi_stage_cpu;
        
        architecture Behavioral of multi_stage_cpu is
        --              IF-ID Signals          --
        signal addr_out, interim_pc,addr_in,pc_plus_4: std_logic_vector(bits-1 downto 0);
        signal inst_mem_out: std_logic_vector(bits-1 downto 0);
        signal inst_mem_id,pc_current_id,pc_next_id:  std_logic_vector(bits-1 downto 0);
        signal f_branch: std_logic;
        
        --              ID-EX signals          --
        signal extended_id: std_logic_vector(bits-1 downto 0);
        signal reg_src_1_id,reg_src_2_id,reg_dst_id:  std_logic_vector(4 downto 0);
        signaL mem_write_id,reg_write_id,jump_id,alu_src_id,mem_read_id,branch_id:  std_logic;
        signal result_arc_id:  std_logic_vector(1 downto 0);
        signal alu_control_id:  std_logic_vector(3 downto 0);       
        signal reg_data_1_id,reg_data_2_id, reg_data_3_mux: std_logic_vector(bits-1 downto 0);
        signal imm_code : std_logic_vector(2 downto 0);
        signal  funct_3_id:  std_logic_vector(2 downto 0);

        signal  relative_addr,pc_current_ex,pc_next_ex ,extended_ex: std_logic_vector(bits-1 downto 0);
        signal  reg_src_1_ex,reg_src_2_ex,reg_dst_ex:  std_logic_vector(4 downto 0);
        signaL  mem_write_ex,reg_write_ex,jump_ex,alu_src_ex,mem_read_ex,branch_ex:  std_logic;
        signal  pc_imm_src_id,result_arc_ex,pc_imm_src_ex:  std_logic_vector(1 downto 0);
        signal  alu_control_ex:  std_logic_vector(3 downto 0);       
        signal  reg_data_1_ex,reg_data_2_ex: std_logic_vector(bits-1 downto 0);
        signal  funct_3_ex:  std_logic_vector(2 downto 0);

        
        --              EX-MEM Stage        --
        signal var_a,interim_b,interim_a,var_b, var_c,pc_plus_imm: std_logic_vector(bits-1 downto 0);
        signal f_zero,pc_src_sel: std_logic;
        signal alu_port_c_ex,write_data_ex: std_logic_vector(bits-1 downto 0);
        
        signal alu_port_c_mem,write_data_mem,pc_next_mem: std_logic_vector(bits-1 downto 0);
        signal reg_dst_mem:std_logic_vector(4 downto 0);
        signal result_arc_mem:std_logic_vector(1 downto 0);
        signal reg_write_mem,mem_write_mem,mem_read_mem: std_logic;
        signal  funct_3_mem:  std_logic_vector(2 downto 0);
        --              MEM-WB Stage       --
        signal read_data_mem_8: std_logic_vector(7 downto 0);
        signal read_data_mem: std_logic_vector(bits-1 downto 0);
        
        
        
        --              WB-IF signals      --
        signal reg_write_wb: std_logic;
        signal reg_dst_wb:std_logic_vector(4 downto 0);
        signal result_wb,alu_port_c_wb,read_data_wb,pc_next_wb: std_logic_vector(bits-1 downto 0);
        signal result_arc_wb:std_logic_vector(1 downto 0);
        
        --              hazard control stage        --
        signal frwd_a,frwd_b:  std_logic_vector(1 downto 0);
        
        
        
        
            signal clk25 : STD_LOGIC := '0';
            signal clk50 : STD_LOGIC := '0';

    -- Counters
    signal h_count : unsigned(9 downto 0) := (others => '0');
    signal v_count : unsigned(9 downto 0) := (others => '0');
-- Signals for BRAM interface
signal pixel_addr : unsigned(16 downto 0);
signal pixel_data : std_logic_vector(7 downto 0);
--attribute mark_debug : string;
--attribute mark_debug of pixel_addr : signal is "true";
--attribute mark_debug of pixel_data : signal is "true";
--attribute mark_debug of addr_out : signal is "true";

begin
        
                  -- Clock divider: 100 MHz -> 25 MHz
--    process(clk)
--        variable div : integer := 0;
--    begin
--        if rising_edge(clk) then
--            div := div + 1;
--            if div = 1 then
--                clk50 <= not clk50;
--                div := 0;
--            end if;
--        end if;
--    end process;
        --            IF-ID STATE           --
        pc_source_jump_mux: entity work.mux_2_1
        port map(
            a=>pc_plus_4,
            b=>var_c,
            sel=>jump_ex,
            y=>interim_pc
        );
        pc_source_brnach_mux: entity work.mux_2_1
        port map(
            a=>interim_pc,
            b=>pc_plus_imm,
            sel=>f_branch,
            y=>addr_in
        );
        PC: entity work.program_counter
       generic map(
            bits=> bits
        )
        port map (
            rst=> rst,
            clk=> clk,
            addr_out=> addr_out,
            addr_in=> addr_in
        );
        inst_mem: entity work.inst_memory
        generic map(
            mem_size=>inst_mem_size,word_size=> inst_word_size
        )
        port map(
            addr_read=> addr_out(6 downto 0),
            data_read=> inst_mem_out,
            addr_write=>(others=>'0'),
            data_write=>(others=>'0'),
            write_en=>'0',            
            read_en=>'1',
            clk=>clk
        );
        pc_plus_4<= std_logic_vector(signed(addr_out) + 4);
        
        REG_ID: entity work.reg_bank_ID
        port map(
            inst_mem=>inst_mem_out,
            pc_current=>addr_out,
            pc_next=>pc_plus_4,
            clk=>clk,
            rst=>rst,
            rst_jmp=>pc_src_sel,
            inst_mem_id=>inst_mem_id,
            pc_current_id=>pc_current_id,
            pc_next_id=>pc_next_id
        );
        
        --            ID STATE           --
        CONTROL_UNIT: entity work.control_logic
        port map(
            op=> inst_mem_id(6 downto 0),
            funct3=> inst_mem_id(14 downto 12),
            funct7=> inst_mem_id(30),
            
            op_code=> alu_control_id,
            reg_write=> reg_write_id,
            alu_src=> alu_src_id,
            mem_read=> mem_read_id,
            mem_write=> mem_write_id,
            branch=>branch_id,
            jump=>jump_id,
            reg_src=>result_arc_id,
            imm_code=>imm_code,
            pc_imm_src=>pc_imm_src_id,
            funct_3=>funct_3_id
        );
        
        reg_src_1_id<= inst_mem_id(19 downto 15);
        reg_src_2_id<= inst_mem_id(24 downto 20);
        reg_dst_id<= inst_mem_id(11 downto 7);
        
        
        reg_file:entity work.register_file
        generic map(
            word_size=>reg_file_word_size,
            size=>reg_file_mem_size
        )
        port map(
            addr_a=> reg_src_1_id,
            addr_b=> reg_src_2_id,
            addr_c=> reg_dst_wb,
            data_a=> reg_data_1_id,
            data_b=> reg_data_2_id,
            data_c=> reg_data_3_mux,
            w_en =>reg_write_wb ,
            clk=>clk
        );
        extension: entity work.extension
        port map(
            imm_code=>imm_code,
            unextended=>inst_mem_id(31 downto 7),
             funct3=> inst_mem_id(14 downto 12),

            extended=>extended_id
        );
        
        REG_EX: entity work.reg_bank_EX
        port map(
            clk=>clk,
                        rst=>rst,
            rst_jmp=>pc_src_sel,
            pc_current_id=>pc_current_id,
            pc_next_id=>pc_next_id,
            extended_id=>extended_id,
            reg_src_1_id=>reg_src_1_id,
            reg_src_2_id=>reg_src_2_id,
            reg_dst_id=>reg_dst_id,
            reg_data_1_id=>reg_data_1_id,
            reg_data_2_id=>reg_data_2_id,
            reg_write_id=>reg_write_id,
            result_arc_id=>result_arc_id,
            mem_write_id=>mem_write_id,
            mem_read_id=>mem_read_id,
            jump_id=>jump_id,
            branch_id=>branch_id,
            alu_control_id=>alu_control_id,
            alu_src_id=>alu_src_id,
            pc_imm_src_id=>pc_imm_src_id,
            funct_3_id=>funct_3_id,
            
            
            pc_current_ex=>pc_current_ex,
            pc_next_ex=>pc_next_ex,
            extended_ex=>extended_ex,
            reg_src_1_ex=>reg_src_1_ex,
            reg_src_2_ex=>reg_src_2_ex,
            reg_data_1_ex=>reg_data_1_ex,
            reg_data_2_ex=>reg_data_2_ex,
            reg_dst_ex=>reg_dst_ex,
            reg_write_ex=>reg_write_ex,
            result_arc_ex=>result_arc_ex,
            mem_write_ex=>mem_write_ex,
            mem_read_ex=>mem_read_ex,
            jump_ex=>jump_ex,
            branch_ex=>branch_ex,
            alu_control_ex=>alu_control_ex,
            alu_src_ex=>alu_src_ex,
            pc_imm_src_ex=>pc_imm_src_ex,
            funct_3_ex=>funct_3_ex
        );

        --            EX STATE           --
    hazard:    entity work.hazard_control
  Port map(
    reg_src_1_ex=>reg_src_1_ex,
    reg_src_2_ex=>reg_src_2_ex,
    reg_dest_mem=>reg_dst_mem,
    reg_dest_wb=>reg_dst_wb,
    reg_write_wb=>reg_write_wb,
    reg_write_mem=>reg_write_mem,
    frwd_a=>frwd_a,
    frwd_b=>frwd_b
   );
        alu_src_1_mux: entity work.mux_4_1
        port map(
            a=>reg_data_1_ex,
            b=>alu_port_c_mem,
            c=>reg_data_3_mux,
            d=>reg_data_1_ex,
            sel=>frwd_a,
            y=>interim_a
        );
        alu_src_pc_mux: entity work.mux_4_1
        port map(                       
            a=>interim_a,
            b=>pc_current_ex,
            c=>x"00000000",
            d=>interim_a,
            sel=>pc_imm_src_ex,
            y=>var_a
        );
        alu_src_2_mux: entity work.mux_4_1
        port map(
            a=>reg_data_2_ex,
            b=>alu_port_c_mem,
            c=>reg_data_3_mux,
            d=>reg_data_2_ex,
            sel=>frwd_b,
            y=>interim_b
        );
        alu_imm_2_mux: entity work.mux_2_1
        port map(
            a=>interim_b,
            b=>extended_ex,
            sel=>alu_src_ex,
            y=>var_b
        );

        ALU: entity work.alu
        port map(
            a=> var_a,
            b=> var_b,
            op=> alu_control_ex,
            c=>var_c,
            f_zero=>f_zero,
            zero_flag_selector=>funct_3_ex
        );
        pc_plus_imm<= std_logic_vector(signed(pc_current_ex) + signed(extended_ex));
        f_branch<=f_zero and branch_ex;
        pc_src_sel<= f_branch or jump_ex;
        
        REG_MEM: entity work.reg_bank_MEM
        port map(
        clk=>clk,
        rst=>rst,
        alu_port_c_ex=>var_c,
        write_data_ex=>interim_b,
        pc_next_ex=>pc_next_ex,
        reg_write_ex=>reg_write_ex,
        mem_write_ex=>mem_write_ex,
        mem_read_ex=>mem_read_ex,
        result_arc_ex=>result_arc_ex,
        reg_dst_ex=>reg_dst_ex,
        funct_3_ex=>funct_3_ex,
        alu_port_c_mem=>alu_port_c_mem,
        write_data_mem=>write_data_mem,
        pc_next_mem=>pc_next_mem,
        reg_dst_mem=>reg_dst_mem,
        result_arc_mem=>result_arc_mem,
        reg_write_mem=>reg_write_mem,
        mem_write_mem=>mem_write_mem,
        mem_read_mem=>mem_read_mem,
        funct_3_mem=>funct_3_mem
        );
--            process(clk)
--        variable div : integer := 0;
--    begin
--        if rising_edge(clk) then
--            div := div + 1;
--            if div = 2 then
--                clk25 <= not clk25;
--                div := 0;
--            end if;
--        end if;
--    end process;
        
        --          MEM Stage           --
                data_mem: entity work.data_memory
        generic map(
            mem_size=>data_mem_size,
            word_size=> data_word_size
        )
            port map(
                addr_read=> alu_port_c_mem(log2(data_mem_size)-1 downto 0),
                addr_write=> alu_port_c_mem(log2(data_mem_size)-1 downto 0),
                data_write=> write_data_mem(data_word_size-1 downto 0),
                data_read=> read_data_mem,
                write_en =>mem_write_mem,
                read_en=>mem_read_mem,
                clk_cpu=>clk,
                clk_vga=>clk,
                funct3=>funct_3_mem
            );
            
--        data_mem: entity work.data_memory
--        generic map(
--            mem_size=>data_mem_size,word_size=> data_word_size
--        )
--            port map(
--                addr_read=> std_logic_vector( pixel_addr),
--                addr_write=> alu_port_c_mem(log2(data_mem_size)-1 downto 0),
--                data_write=> write_data_mem(7 downto 0),
--                data_read=> pixel_data,
--                write_en =>mem_write_mem,
--                read_en=>mem_read_mem,
--                clk_cpu=>clk50,
--                clk_vga=>clk25
--            );
            
--            vga: entity work.vga_module 
--            port map(
--                clk=>clk,
--                hsync=>hsync,
--                vsync=>vsync,
--                vga_r=>vga_r,
--                vga_g=>vga_g,
--                vga_b=>vga_b,
--                pixel_data=>pixel_data,
--                pixel_addr=>pixel_addr
--            );
--        read_data_mem<=alu_port_c_mem(31 downto 8) & read_data_mem_8;
        REG_WB: entity work.reg_bank_WB
        port map(
            clk=>clk,
            rst=>rst,
            reg_write_mem=>reg_write_mem,
            result_arc_mem=>result_arc_mem,
            alu_port_c_mem=>alu_port_c_mem,
            read_data_mem=>read_data_mem,
            pc_next_mem=>pc_next_mem,
            reg_dst_mem=>reg_dst_mem,
            reg_write_wb=>reg_write_wb,
            result_arc_wb=>result_arc_wb,
            alu_port_c_wb=>alu_port_c_wb,
            read_data_wb=>read_data_wb,
            pc_next_wb=>pc_next_wb,
            reg_dst_wb=>reg_dst_wb
        );
        
        result_arc_mux: entity work.mux_4_1
        port map(
            a=>alu_port_c_wb,
            b=>read_data_wb,
            c=>pc_next_wb,
            d=>alu_port_c_wb,
            sel=>result_arc_wb,
            y=>reg_data_3_mux
        );
        RESULT<=reg_data_3_mux;
        
        
        
        
        
        
        
        
        
--          -- Clock divider: 100 MHz -> 25 MHz
--    process(clk)
--        variable div : integer := 0;
--    begin
--        if rising_edge(clk) then
--            div := div + 1;
--            if div = 2 then
--                clk25 <= not clk25;
--                div := 0;
--            end if;
--        end if;
--    end process;

--    -- Horizontal & Vertical Counters
--    process(clk25)
--    begin
--        if rising_edge(clk25) then
--            if h_count = 800 then
--                h_count <= (others => '0');
--                if v_count = 525 then
--                    v_count <= (others => '0');
--                else
--                    v_count <= v_count + 1;
--                end if;
--            else
--                h_count <= h_count + 1;
--            end if;
--        end if;
--    end process;

--    -- HSYNC (active low)
--    hsync <= '0' when (h_count >= 657 and h_count < 753) else '1';

--    -- VSYNC (active low)
--    vsync <= '0' when (v_count >= 491 and v_count < 493) else '1';

--    process(h_count, v_count)
--        variable x_scaled : integer;
--        variable y_scaled : integer;
--    begin
--        if (h_count < 640 and v_count < 480) then
--            -- Scale down VGA coordinates to 320x240
--            x_scaled := TO_INTEGER(h_count (9 downto 1));
--            y_scaled := TO_INTEGER( v_count (9 downto 1));
--            pixel_addr <= to_unsigned(y_scaled * 320 + x_scaled, 17);
--        else
--            pixel_addr <= (others => '0');  -- outside visible area
--        end if;
--    end process;
--    process(pixel_data)
--    begin
--    --     Upper 3 bits for red, middle 3 bits for green, lower 2 bits for blue
--        vga_r <= pixel_data(7 downto 5) &  pixel_data(7); -- expand to 4 bits
--        vga_g <= pixel_data(4 downto 2) &  pixel_data(4);
--        vga_b <= pixel_data(1 downto 0) & pixel_data(1 downto 0); -- 2 bits -> 4 bits

--end process;





end Behavioral;
