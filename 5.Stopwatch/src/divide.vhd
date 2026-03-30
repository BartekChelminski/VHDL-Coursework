----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/28/2025 08:21:26 AM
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity divide is
 Port ( clk_i : in STD_LOGIC;
 rst_i : in STD_LOGIC;
 out_o1 : out STD_LOGIC;
 out_o2 : out STD_LOGIC);
end divide;


architecture Behavioral of divide is

constant N1k: NATURAL := 100000;
constant N100: NATURAL := 10000000;
signal L: STD_LOGIC := '0';
signal L100: STD_LOGIC := '0';
signal i: NATURAL := 0;
signal i100: NATURAL := 0;
begin

process (clk_i, rst_i) 


    begin
        if rst_i = '1' then
            L <= '0';
            L100 <= '0';
            i <= 0;
            i100 <= 0;
        elsif rising_edge(clk_i) then
        i <= i+1;
        i100 <= i100+1;    
        if i >= N1k/2 then
        
            L <= not L;
               i <= 0;
        end if;
        
        if i100 >= N100/2 then
        
            L100 <= not L100;
               i100 <= 0;
        end if;
            
        end if;
        
        
    end process;
    out_o1 <= L;
    out_o2 <= L100;


end Behavioral;
