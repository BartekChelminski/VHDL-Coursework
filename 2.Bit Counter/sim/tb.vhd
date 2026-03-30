library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;


entity sim is
end sim;

architecture Behavioral of sim is

component top is
    port(  sw_i : in STD_LOGIC_VECTOR (3 downto 0);
    led7_an_o : out STD_LOGIC_VECTOR (3 downto 0);
    led7_seg_o : out STD_LOGIC_VECTOR (7 downto 0));
    end component top;

signal sw_i : STD_LOGIC_VECTOR (3 downto 0);
signal led7_an_o : STD_LOGIC_VECTOR (3 downto 0);
signal led7_seg_o : STD_LOGIC_VECTOR (7 downto 0);


begin

UUT : top port map(
     sw_i => sw_i,
     led7_an_o => led7_an_o,
     led7_seg_o => led7_seg_o);

tb: process
begin
    sw_i <= "0000";
    wait for 100 ms;
    
    for i in 0 to 15 loop
        sw_i <= sw_i + 1;
        wait for 100 ms;
    end loop;
    wait;
end process tb;
        

end Behavioral;