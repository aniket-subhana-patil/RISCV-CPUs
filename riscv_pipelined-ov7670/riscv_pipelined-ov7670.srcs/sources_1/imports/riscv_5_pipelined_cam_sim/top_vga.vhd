library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_vga is
    Port (
        clk100  : in  STD_LOGIC;      -- 100 MHz clock from Nexys A7
        hsync   : out STD_LOGIC;
        vsync   : out STD_LOGIC;
        vga_r   : out STD_LOGIC_VECTOR(3 downto 0);
        vga_g   : out STD_LOGIC_VECTOR(3 downto 0);
        vga_b   : out STD_LOGIC_VECTOR(3 downto 0)
    );
end top_vga;

architecture Behavioral of top_vga is

    -- 25 MHz pixel clock
    signal clk25 : STD_LOGIC := '0';

    -- Counters
    signal h_count : unsigned(9 downto 0) := (others => '0');
    signal v_count : unsigned(9 downto 0) := (others => '0');
-- Signals for BRAM interface
signal pixel_addr : unsigned(16 downto 0);
signal pixel_data : std_logic_vector(7 downto 0);
attribute mark_debug : string;
attribute mark_debug of pixel_addr : signal is "true";
attribute mark_debug of pixel_data : signal is "true";
begin

    -- Clock divider: 100 MHz -> 25 MHz
    process(clk100)
        variable div : integer := 0;
    begin
        if rising_edge(clk100) then
            div := div + 1;
            if div = 2 then
                clk25 <= not clk25;
                div := 0;
            end if;
        end if;
    end process;

    -- Horizontal & Vertical Counters
    process(clk25)
    begin
        if rising_edge(clk25) then
            if h_count = 800 then
                h_count <= (others => '0');
                if v_count = 525 then
                    v_count <= (others => '0');
                else
                    v_count <= v_count + 1;
                end if;
            else
                h_count <= h_count + 1;
            end if;
        end if;
    end process;

    -- HSYNC (active low)
    hsync <= '0' when (h_count >= 657 and h_count < 753) else '1';

    -- VSYNC (active low)
    vsync <= '0' when (v_count >= 491 and v_count < 493) else '1';

BRAM_inst : entity work.Image_Frame
    port map (
        clk  => clk25,       -- Use 25 MHz pixel clock
        addr => pixel_addr,
        data => pixel_data
    );
process(h_count, v_count)
    variable x_scaled : integer;
    variable y_scaled : integer;
begin
    if (h_count < 640 and v_count < 480) then
        -- Scale down VGA coordinates to 320x240
        x_scaled := TO_INTEGER(h_count (9 downto 1));
        y_scaled := TO_INTEGER( v_count (9 downto 1));
        pixel_addr <= to_unsigned(y_scaled * 320 + x_scaled, 17);
    else
        pixel_addr <= (others => '0');  -- outside visible area
    end if;
end process;
process(pixel_data)
begin
--     Upper 3 bits for red, middle 3 bits for green, lower 2 bits for blue
    vga_r <= pixel_data(7 downto 5) &  pixel_data(7); -- expand to 4 bits
    vga_g <= pixel_data(4 downto 2) &  pixel_data(4);
    vga_b <= pixel_data(1 downto 0) & pixel_data(1 downto 0); -- 2 bits -> 4 bits
--    vga_r <= "1111";
--vga_g <= "0000";
--vga_b <= "0000";
end process;

end Behavioral;