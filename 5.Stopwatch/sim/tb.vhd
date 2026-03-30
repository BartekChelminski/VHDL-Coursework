----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05/23/2025 09:05:25 AM
-- Design Name: 
-- Module Name: tb - Behavioral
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

entity tb is
--  Port ( );
end tb;

architecture Behavioral of tb is

component top is
    Port ( clk_i : in STD_LOGIC;
           rst_i : in STD_LOGIC;
           start_stop_button_i : in STD_LOGIC;
           led7_an_o : out STD_LOGIC_VECTOR (3 downto 0);
           led7_seg_o : out STD_LOGIC_VECTOR (7 downto 0));
end component top;

component bounce is
    Generic ( min_time : TIME := 100 us;
              max_time : TIME := 1 ms;
              max_cnt : INTEGER := 2;
              seed : INTEGER := 777);
    Port ( in_i : in STD_LOGIC;
           out_o : out STD_LOGIC);
end component;


signal clk_i : STD_LOGIC :='0';
signal rst_i : STD_LOGIC := '0';
signal dirty: Std_logic := '0';
signal start_stop_button_i : STD_LOGIC := '0';
signal led7_an_o: STD_LOGIC_VECTOR (3 downto 0):="0000";
signal led7_seg_o : STD_LOGIC_VECTOR (7 downto 0):="00000000";


begin

dut: top port map(
clk_i => clk_i,
rst_i => rst_i,
start_stop_button_i => start_stop_button_i,
led7_an_o => led7_an_o,
led7_seg_o => led7_seg_o
);



clk_i <= not clk_i after 5 ns;

process
begin
wait for 1ms;
        start_stop_button_i <= '1';
        wait for 60ms;
        start_stop_button_i <= '0';
        
        wait for 500ms;
        
        start_stop_button_i <= '1';
        wait for 60ms;
        start_stop_button_i <= '0';
        
        wait for 50ms;
        
        start_stop_button_i <= '1';
        wait for 60ms;
        start_stop_button_i <= '0';
        
        wait for 100ms;



end process;
end Behavioral;
