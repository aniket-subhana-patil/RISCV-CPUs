library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Required for BUFG instantiation
library UNISIM;
use UNISIM.VComponents.all;

entity cpu_wrapper is
    Port (
        rst : in std_logic;
        clk : in std_logic;
        seg : out STD_LOGIC_VECTOR (7 downto 0);
        an  : out STD_LOGIC_VECTOR (7 downto 0)
--        hsync   : out STD_LOGIC;
--        vsync   : out STD_LOGIC;
--        vga_r   : out STD_LOGIC_VECTOR(3 downto 0);
--        vga_g   : out STD_LOGIC_VECTOR(3 downto 0);
--        vga_b   : out STD_LOGIC_VECTOR(3 downto 0)
    );
end cpu_wrapper;

architecture Behavioral of cpu_wrapper is
    -- Clock signals
    signal clk_buffered : std_logic;
    
    -- Display signals
    signal refresh_counter  : unsigned(32 downto 0) := (others => '0');
    signal activating_nibble : std_logic_vector(2 downto 0);
    signal hex_digit         : std_logic_vector(3 downto 0);
    signal RESULT            : std_logic_vector(31 downto 0);
    signal counter : unsigned(26 downto 0) := (others => '0');
    signal tmp_clk : std_logic := '0';
   signal  clk_1hz :  std_logic;


begin
process(clk, rst)
    begin
        if rst = '1' then
            counter <= (others => '0');
            tmp_clk <= '0';
        elsif rising_edge(clk) then
            if counter = 49999999 then
                tmp_clk <= not tmp_clk;
                counter <= (others => '0');
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;
    clk_1hz <= tmp_clk;
--    process(clk)
--    begin
--     1. MANDATORY: Buffer the clock to solve "UnBuffered IOs" error
--    clk_buf_inst : BUFG
--    port map (
--        I => clk,
--        O => clk_buffered
--    );

    -- 2. Instantiate your CPU using the BUFFERED clock
    multi_stage_cpu: entity work.multi_stage_cpu
    port map(
        rst    => rst,
        clk    => clk_1hz, -- Use buffered clock
        RESULT => RESULT
--        hsync=>hsync,
--        vsync=>vsync,
--        vga_r=>vga_r,
--        vga_g=>vga_g,
--        vga_b=>vga_b
    );

    -- 3. Display Refresh Logic
    process(clk, rst)
    begin
        if rst = '1' then
            refresh_counter <= (others => '0');
        elsif rising_edge(clk) then
            refresh_counter <= refresh_counter + 1;
        end if;
    end process;

    activating_nibble <= std_logic_vector(refresh_counter(16 downto 14));

    -- 4. Anode and Hex Digit Selection
    process(activating_nibble, RESULT)
    begin
        case activating_nibble is
            when "000" => 
                an <= "11111110"; 
                hex_digit <= RESULT(3 downto 0);
            when "001" => 
                an <= "11111101"; 
                hex_digit <= RESULT(7 downto 4);
            when "010" => 
                an <= "11111011"; 
                hex_digit <= RESULT(11 downto 8);
            when "011" => 
                an <= "11110111"; 
                hex_digit <= RESULT(15 downto 12);
            when "100" => 
                an <= "11101111"; 
                hex_digit <= RESULT(15 downto 12);
            when "101" => 
                an <= "11011111"; 
                hex_digit <= RESULT(15 downto 12);
            when "110" => 
                an <= "10110111"; 
                hex_digit <= RESULT(15 downto 12);
            when "111" => 
                an <= "01110111"; 
                hex_digit <= RESULT(15 downto 12);
            when others => 
                an <= "11111111";
                hex_digit <= "0000";
        end case;
    end process;

    -- 5. 7-Segment Decoder
    process(hex_digit)
    begin
        case hex_digit is
            when "0000" => seg <= "01000000"; -- 0
            when "0001" => seg <= "11111001"; -- 1
            when "0010" => seg <= "00100100"; -- 2
            when "0011" => seg <= "00110000"; -- 3
            when "0100" => seg <= "10011001"; -- 4
            when "0101" => seg <= "00010010"; -- 5
            when "0110" => seg <= "00000010"; -- 6
            when "0111" => seg <= "01111000"; -- 7
            when "1000" => seg <= "00000000"; -- 8
            when "1001" => seg <= "00011000"; -- 9
            when "1010" => seg <= "00001000"; -- A
            when "1011" => seg <= "10000011"; -- b
            when "1100" => seg <= "01000110"; -- C
            when "1101" => seg <= "10100001"; -- d
            when "1110" => seg <= "00000110"; -- E
            when "1111" => seg <= "10001110"; -- F
            when others => seg <= "11111111";
        end case;
    end process;

end Behavioral;