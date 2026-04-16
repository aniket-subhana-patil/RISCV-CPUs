library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity OV7670_capture is
    Port (
        pclk             : in  STD_LOGIC;
        vsync            : in  STD_LOGIC;
        href             : in  STD_LOGIC;
        dport            : in  STD_LOGIC_VECTOR(7 downto 0);
        addr             : out STD_LOGIC_VECTOR(12 downto 0);
        dout             : out STD_LOGIC_VECTOR(15 downto 0);
        we               : out STD_LOGIC
    );
end OV7670_capture;

architecture Behavioral of OV7670_capture is

    signal duty        : std_logic := '0';  -- 0 = first byte, 1 = second byte
    signal hold_data   : std_logic_vector(15 downto 0) := (others=>'0');
    signal addr_reg    : std_logic_vector(12 downto 0) := (others=>'0');
    signal we_reg      : std_logic := '0';

    -- Counters for downsampling
    signal hcount      : integer range 0 to 639 := 0;
    signal vcount      : integer range 0 to 479 := 0;
    signal sample_h    : integer range 0 to 7 := 0; -- take every 8th pixel
    signal sample_v    : integer range 0 to 7 := 0; -- take every 8th line

    signal latched_href  : std_logic := '0';
    signal latched_vsync : std_logic := '0';
    signal latched_data  : std_logic_vector(7 downto 0) := (others=>'0');

begin
    addr <= addr_reg;
    dout <= hold_data;
    we   <= we_reg;

    process(pclk)
    begin
        if rising_edge(pclk) then
            -- latch inputs
            latched_data  <= dport;
            latched_href  <= href;
            latched_vsync <= vsync;

            -- frame start
            if latched_vsync = '1' then
                hcount    <= 0;
                vcount    <= 0;
                sample_h  <= 0;
                sample_v  <= 0;
                addr_reg  <= (others=>'0');
                we_reg    <= '0';
            else
                -- horizontal pixel counting
                if latched_href = '1' then
                    if sample_h = 7 and sample_v = 7 then
                        -- capture pixel
                        if duty = '0' then
                            hold_data(15 downto 8) <= latched_data;
                            duty <= '1';
                            we_reg <= '0';
                        else
--                            hold_data(15 downto 0) <= hold_data(15 downto 8)& latched_data;
                            hold_data(15 downto 8) <=  latched_data;
                            duty <= '0';
                            we_reg <= '1';
                            addr_reg <= std_logic_vector(unsigned(addr_reg)+1);
                        end if;
                    else
                        duty <= duty; -- no pixel write
                        we_reg <= '0';
                    end if;

                    -- horizontal sampling
                    if hcount = 639 then
                        hcount <= 0;
                        if sample_v = 7 then
                            sample_v <= 0;
                            vcount <= vcount + 1;
                        else
                            sample_v <= sample_v + 1;
                        end if;
                        sample_h <= 0;
                    else
                        hcount <= hcount + 1;
                        if sample_h = 7 then
                            sample_h <= 0;
                        else
                            sample_h <= sample_h + 1;
                        end if;
                    end if;
                else
                    -- not in active line
                    hcount <= 0;
                    sample_h <= 0;
                    we_reg <= '0';
                end if;
            end if;
        end if;
    end process;

end Behavioral;