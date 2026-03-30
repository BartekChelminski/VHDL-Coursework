library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity top is
 Port (
 sw_i : in STD_LOGIC_VECTOR (3 downto 0);
 led7_an_o : out STD_LOGIC_VECTOR (3 downto 0);
 led7_seg_o : out STD_LOGIC_VECTOR (7 downto 0)
 );
end top;

architecture Behavioral of top is

constant zero_on_display: std_logic_vector := "00000011";
constant one_on_display: std_logic_vector := "10011111";
constant two_on_display: std_logic_vector := "00100101"; 
constant three_on_display: std_logic_vector := "00001101"; 
constant four_on_display: std_logic_vector := "10011001"; 

signal input_number: integer range 0 to 4;
    
    
begin
    
    count: process(sw_i) is
    variable temp : natural := 0;
    begin
        input_number <= 0;
        temp := 0;
        
        for i in 0 to 3 loop
            if sw_i(i) = '1' then
                temp := temp + 1; 
            end if;
        end loop;
        
        input_number <= temp;             
    end process count;
    
    led7_an_o <= "1110";
    
    with input_number select led7_seg_o <=
        zero_on_display when 0,
        one_on_display when 1,
        two_on_display when 2,
        three_on_display when 3,
        four_on_display when 4;
end Behavioral;
