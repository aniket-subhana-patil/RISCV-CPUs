----------------------------------------------------------------------------------
-- Register settings
-- Purpose: Load register values before sending.
--------------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity OV7670_registers is
  Port ( iclk      : in  STD_LOGIC;
	 gostate	    : in  STD_LOGIC;
	 regs	    : out  std_logic_vector(15 downto 0);
	 reg_loaded  : out  STD_LOGIC
       );
end OV7670_registers;

architecture Behavioral of OV7670_registers is
  COMPONENT debounce PORT
    (
      clk : IN std_logic;
      i : IN std_logic;          
      o : OUT std_logic
    );
  END COMPONENT;

  signal sreg	  : std_logic_vector(15 downto 0);
  signal nextRegAddr : std_logic_vector(7 downto 0) := (others => '0');

  constant write_address : std_logic_vector(7 downto 0) := x"42";
  constant read_address : std_logic_vector( 7 downto 0 ) := x"43"; 

  signal test2 : std_logic_vector(15 downto 0):=x"4fb3";
  signal test3 : std_logic_vector(15 downto 0):=x"50b3";
  signal test4 : std_logic_vector(15 downto 0):=x"5100";
--  signal test5 : std_logic_vector(15 downto 0):=x"4fff";
  signal fps_reg : std_logic_vector(15 downto 0) := x"6bca";
  signal colour_reg : std_logic_vector(15 downto 0) := x"1204";
  signal resend   :  STD_LOGIC; --resend registers
  signal survmode : std_logic;
begin

    process(sreg) begin
        if sreg=x"ffff" then
            reg_loaded<='1';
        end if;
    end process;
  process(iclk)
  begin
    if rising_edge(iclk) then
      if gostate = '1' then
	--Ready for the next item.
        nextRegAddr <= std_logic_vector(unsigned(nextRegAddr)+1);
      elsif resend = '1' then 
        nextRegAddr <= (others => '0');
      end if;

	case nextRegAddr is
   when x"00" => sreg <= x"1280"; -- COM7 Reset
    when x"01" => sreg <= x"1280"; -- COM7 Reset
    when x"02" => sreg <= x"1100"; -- CLKRC Prescaler - F(clkin)/(2), disable double speed pll
    when x"03" => sreg <= x"1204"; -- COM7 QIF image with RGB output
    when x"04" => sreg <= x"0C04"; -- COM3 enable scaling
    when x"05" => sreg <= x"3E00"; -- COM14 PCLK scaling off ,3E19 to div by 2
    when x"06" => sreg <= x"4010"; -- COM15 Full 0-255 output, RGB 565
    when x"07" => sreg <= x"3A04"; -- TSLB Set UV ordering, do not auto-reset window
    when x"08" => sreg <= x"8C00"; -- RGB444 Set RGB format
    when x"09" => sreg <= x"1714"; -- HSTART HREF start (high 8 bits)
    when x"0A" => sreg <= x"1802"; -- HSTOP HREF stop (high 8 bits)
    when x"0B" => sreg <= x"32A4"; -- HREF Edge offset and low bits of HSTART and HSTOP
    when x"0C" => sreg <= x"1903"; -- VSTART VSYNC start (high 8 bits)
    when x"0D" => sreg <= x"1A7B"; -- VSTOP VSYNC stop (high 8 bits)
    when x"0E" => sreg <= x"030A"; -- VREF VSYNC low two bits
    when x"0F" => sreg <= x"703A"; -- SCALING_XSC
    when x"10" => sreg <= x"7135"; -- SCALING_YSC
    when x"11" => sreg <= x"7211"; -- SCALING_DCWCTR
    when x"12" => sreg <= x"73F1"; -- SCALING_PCLK_DIV
    when x"13" => sreg <= x"A202"; -- SCALING_PCLK_DELAY
    when x"14" => sreg <= x"1500"; -- COM10 Use HREF not HSYNC
    when x"15" => sreg <= x"7A20"; -- SLOP
    when x"16" => sreg <= x"7B10"; -- GAM1
    when x"17" => sreg <= x"7C1E"; -- GAM2
    when x"18" => sreg <= x"7D35"; -- GAM3
    when x"19" => sreg <= x"7E5A"; -- GAM4
    when x"1A" => sreg <= x"7F69"; -- GAM5
    when x"1B" => sreg <= x"8076"; -- GAM6
    when x"1C" => sreg <= x"8180"; -- GAM7
    when x"1D" => sreg <= x"8288"; -- GAM8
    when x"1E" => sreg <= x"838F"; -- GAM9
    when x"1F" => sreg <= x"8496"; -- GAM10
    when x"20" => sreg <= x"85A3"; -- GAM11
    when x"21" => sreg <= x"86AF"; -- GAM12
    when x"22" => sreg <= x"87C4"; -- GAM13
    when x"23" => sreg <= x"88D7"; -- GAM14
    when x"24" => sreg <= x"89E8"; -- GAM15
    when x"25" => sreg <= x"13E0"; -- COM8 - AGC, White balance
    when x"26" => sreg <= x"0000"; -- GAIN AGC
    when x"27" => sreg <= x"1000"; -- AECH Exposure
    when x"28" => sreg <= x"0D40"; -- COMM4 - Window Size
    when x"29" => sreg <= x"1418"; -- COMM9 AGC
    when x"2A" => sreg <= x"A505"; -- AECGMAX banding filter step
    when x"2B" => sreg <= x"2495"; -- AEW AGC Stable upper limit
    when x"2C" => sreg <= x"2533"; -- AEB AGC Stable lower limit
    when x"2D" => sreg <= x"26E3"; -- VPT AGC fast mode limits
    when x"2E" => sreg <= x"9F78"; -- HRL High reference level
    when x"2F" => sreg <= x"A068"; -- LRL low reference level
    when x"30" => sreg <= x"A103"; -- DSPC3 DSP control
    when x"31" => sreg <= x"A6D8"; -- LPH Lower Prob High
    when x"32" => sreg <= x"A7D8"; -- UPL Upper Prob Low
    when x"33" => sreg <= x"A8F0"; -- TPL Total Prob Low
    when x"34" => sreg <= x"A990"; -- TPH Total Prob High
    when x"35" => sreg <= x"AA94"; -- NALG AEC Algo select
    when x"36" => sreg <= x"13E5"; -- COM8 AGC Settings
    when others => sreg <= x"FFFF"; -- STOP

	end case;
      end if;

  end process;
end Behavioral;

