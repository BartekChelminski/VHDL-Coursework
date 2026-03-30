library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.numeric_std;
entity top is

    Port ( clk_i : in STD_LOGIC;
           rst_i : in STD_LOGIC;
           led_o : out STD_LOGIC_VECTOR (2 downto 0));
end top;

architecture Behavioral of top is

signal d, q , q_gray : std_logic_vector(2 downto 0) := "000";

begin

    process(clk_i, rst_i)
    begin
        if rst_i = '1' then
            q <= "000";
        elsif rising_edge(clk_i) then
            q <= d;
        end if;
    end process;
    
    d <= q + 1;
    
    convert_to_gray: process(q)
    variable temp_bit : std_logic;
    variable temp : std_logic_vector(2 downto 0);
    begin
        temp_bit := '0';
        temp := "000";
        for i in 0 to 2 loop
            if i < 2 then
                temp_bit :=  q(i) xor q(i + 1);
            else
                temp_bit :=  q(i) xor '0';
            end if;
            temp(i) := temp_bit;
        end loop;
        q_gray <= temp;
    end process convert_to_gray;
    
    led_o <= q_gray;

end Behavioral;
