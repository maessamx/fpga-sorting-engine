library ieee;
use ieee.std_logic_1164.all;
entity buzzer_driver is
 generic(BEEP_CYCLES : positive := 5000000; HALF_PERIOD : positive := 12500);
 port(clk,rst,trigger : in std_logic; buzzer : out std_logic);
end buzzer_driver;
architecture rtl of buzzer_driver is
 signal remaining : integer range 0 to BEEP_CYCLES := 0;
 signal divider : integer range 0 to HALF_PERIOD-1 := 0;
 signal tone : std_logic := '1';
begin
 process(clk)
 begin
  if rising_edge(clk) then
   if rst='1' then remaining<=0; divider<=0; tone<='1';
   elsif trigger='1' then remaining<=BEEP_CYCLES; divider<=0; tone<='0';
   elsif remaining>0 then
    remaining<=remaining-1;
    if divider=HALF_PERIOD-1 then divider<=0; tone<=not tone;
    else divider<=divider+1; end if;
   else divider<=0; tone<='1';
   end if;
  end if;
 end process;
 -- Board PNP driver: HIGH is silent, LOW energizes the transducer.
 buzzer<=tone when remaining>0 and rst='0' else '1';
end rtl;
