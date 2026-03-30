library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.numeric_std.all;
entity top is

    Port ( clk_i : in STD_LOGIC;
           rst_i : in STD_LOGIC;
           led_o : out STD_LOGIC_VECTOR (3 downto 0));
end top;

architecture Behavioral of top is

signal q : std_logic_vector(3 downto 0) := "0000";

begin

    process(clk_i, rst_i)
    begin
        if rst_i = '1' then
            q <= "0000";
        elsif rising_edge(clk_i) then
            q(0) <= not q(3);
            q(1) <= q(0);
            q(2) <= q(1);
            q(3) <= q(2);
        end if;
    end process;
    
    led_o <= q;

end Behavioral;
