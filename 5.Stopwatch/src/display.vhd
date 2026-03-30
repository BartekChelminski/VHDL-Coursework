----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/04/2025 08:28:26 AM
-- Design Name: 
-- Module Name: top - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity display is
    Port ( clk_i : in STD_LOGIC;
        digit_i : in STD_LOGIC_VECTOR (31 downto 0);
        led7_an_o : out STD_LOGIC_VECTOR (3 downto 0);
        led7_seg_o : out STD_LOGIC_VECTOR (7 downto 0));
end display;

architecture Behavioral of display is
signal i: unsigned (1 downto 0) :="00";
signal sync_digit: STD_LOGIC_VECTOR (31 downto 0);
begin             

sync: process (clk_i)
    begin
        if rising_edge(clk_i) then
            
            sync_digit<=digit_i;
            if(i="00") then
                led7_an_o<="1110";
                led7_seg_o<=sync_digit(7 downto 0);
                i<= i+1;
            elsif(i="01") then
                led7_an_o<="1101";
                led7_seg_o<=sync_digit(15 downto 8);
                i<= i+1;
            elsif(i="10") then
                led7_an_o<="1011";
                led7_seg_o<=sync_digit(23 downto 16);
                i<= i+1;
            elsif(i="11") then
                led7_an_o<="0111";
                led7_seg_o<=sync_digit(31 downto 24);
                i<="00";
            end if;
        end if;
end process sync;    


end Behavioral;
