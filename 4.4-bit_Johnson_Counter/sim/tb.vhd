library ieee;
use ieee.std_logic_1164.ALL;
use ieee.std_logic_unsigned.ALL;

entity top_tb is
end top_tb;

architecture behavior of top_tb is

    component top
    port(
         clk_i : in  std_logic;
         rst_i : in  std_logic;
         led_o : out std_logic_vector(3 downto 0)
        );
    end component;
   
   signal clk_i : std_logic := '0';
   signal rst_i : std_logic := '0';
   signal led_o : std_logic_vector(3 downto 0);
   
   constant clk_period : time := 10 ns;
 
begin
   uut: top port map (
          clk_i => clk_i,
          rst_i => rst_i,
          led_o => led_o
        );
 
   clk_process :process
   begin
        while now < 200 ns loop
            clk_i <= '0';
            wait for clk_period/2;
            clk_i <= '1';
            wait for clk_period/2;
        end loop;
        wait;
   end process;

   stim_proc: process
   begin			    
      rst_i <= '1';
      wait for 20 ns;
      rst_i <= '0';
      
      wait for 200 ns;
      rst_i <= '1';
      wait;
   end process;

end behavior;
