library IEEE;
use IEEE.std_logic_1164.ALL;
use IEEE.numeric_std.ALL;
use work.isa_riscv.ALL;
use work.riscv_cpu_pkg.ALL;
-- TODO include your package

entity data_memory is 
	generic (
		-- TODO declare generics word_size and mem_size
		word_size : integer := 32;
		mem_size  : integer := 76800
	);
	port (
	
	     addr_read  : in std_logic_vector(log2(mem_size)-1 downto 0);
		 addr_write : in std_logic_vector(log2(mem_size)-1 downto 0);
		 funct3: in std_logic_vector(2 downto 0);
		 data_read  : out std_logic_vector(word_size-1 downto 0);
		 data_write : in std_logic_vector(word_size-1 downto 0);
		 write_en   : in std_logic;
		 read_en    : in std_logic;
		 clk_cpu    : in std_logic;
		 clk_vga    : in std_logic
		-- TODO declare ports addr_write, addr_read, data_write, data_read, writen_en, read_en, clk
	);
end entity data_memory;

architecture behav of data_memory is

    type mem_t is array (0 to mem_size-1)
        of std_logic_vector(word_size-1 downto 0);

    signal int_mem : mem_t := (


        others => x"00000000");

begin
    
    process(clk_cpu,funct3,write_en,addr_write)
        variable store_data: std_logic_vector(31 downto 0) := (others=>'0');
    begin
        if rising_edge(clk_cpu) then
            case funct3 is
                when "000" =>
                    store_data(7 downto 0):=data_write(7 downto 0);
                    store_data(31 downto 8) := (others=> '0') ;
                when "001" =>
                    store_data(15 downto 0) := data_write(15 downto 0);
                    store_data(31 downto 16) :=  (others=> '0') ;
                when others =>
                    store_data := data_write;
            
            end case;
            -- WRITE
            if write_en = '1' then
                int_mem(to_integer(unsigned(addr_write))) <= store_data;
            end if;


        end if;
    end process;

--    process(clk_vga)
--            variable read_data: std_logic_vector(31 downto 0) := (others=>'0');

--        begin 
--        if rising_edge(clk_vga) then
    process(addr_read, funct3, int_mem)
           variable read_data: std_logic_vector(31 downto 0) := (others=>'0');
     begin
        read_data := int_mem(to_integer(unsigned(addr_read)));
--        end if;
        case funct3 is
            when "000" =>
                data_read(7 downto 0)<=read_data(7 downto 0);
                data_read(31 downto 8) <= (others=> read_data(7)) ;

            when "100" =>
                data_read(7 downto 0)<=read_data(7 downto 0);
                data_read(31 downto 8) <= (others=> '0') ;
            when "001" =>
                data_read(15 downto 0)<=read_data(15 downto 0);
                data_read(31 downto 16) <= (others=> read_data(15)) ;
            when "101" =>
                data_read(15 downto 0)<=read_data(15 downto 0);
                data_read(31 downto 16) <= (others=> '0') ;
            when "010" =>
                data_read<=read_data;
            when others =>
                data_read<=read_data;
            
        end case;
    end process;

end behav;


