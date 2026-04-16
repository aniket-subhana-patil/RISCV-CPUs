library IEEE;
use IEEE.std_logic_1164.ALL;
use IEEE.numeric_std.ALL;
use work.isa_riscv.ALL;
use work.riscv_cpu_pkg.ALL;
-- TODO include your package

entity inst_memory is 
	generic (
		-- TODO declare generics word_size and mem_size
		word_size : integer := 32;
		mem_size  : integer := 128
	);
	port (
	
	     addr_read  : in std_logic_vector(log2(mem_size)-1 downto 0);
		 addr_write : in std_logic_vector(log2(mem_size)-1 downto 0);
		 data_read  : out std_logic_vector(word_size-1 downto 0);
		 data_write : in std_logic_vector(word_size-1 downto 0);
		 write_en   : in std_logic;
		 read_en    : in std_logic;
		 clk        : in std_logic
		-- TODO declare ports addr_write, addr_read, data_write, data_read, writen_en, read_en, clk
	);
end entity inst_memory;

architecture behav of inst_memory is

    type mem_t is array (0 to mem_size-1)
        of std_logic_vector(word_size-1 downto 0);

    signal int_mem : mem_t := (
          0  => x"00000013", -- nop
        4  => x"40000093", -- addi x1,x0,1024   ; limit
        8  => x"00000113", -- addi x2,x0,0      ; ptr = 0
        
        -- initialize fib(0)=0, fib(1)=1
        12 => x"00000193", -- addi x3,x0,0      ; f0 = 0
        16 => x"00100213", -- addi x4,x0,1      ; f1 = 1
        
        -- loop:
        -- x5 = x3 + x4
        20 => x"004182b3", -- add x5,x3,x4
        
        -- shift: x3 = x4
        24 => x"000201b3", -- add x3,x4,x0
        
        -- shift: x4 = x5
        28 => x"00028233", -- add x4,x5,x0
        
        -- loop condition (ptr != limit)
        32 => x"fe111ae3", -- bne x2,x1,-32
        
        -- jump back to loop start (optional infinite loop)
        36 => x"fe5ff06f", -- jal x0,-28
        
        others => x"00000013"

    );

begin

    process(clk)
    begin
        if rising_edge(clk) then

            -- WRITE
            if write_en = '1' then
                int_mem(to_integer(unsigned(addr_write))) <= data_write;
            end if;

            -- READ (synchronous read)
--            if read_en = '1' then
--            end if;

        end if;
                        data_read <= int_mem(to_integer(unsigned(addr_read)));

    end process;

end behav;


