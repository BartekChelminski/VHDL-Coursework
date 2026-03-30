
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity top is
    Port ( clk_i : in STD_LOGIC;
           rst_i : in STD_LOGIC;
           start_stop_button_i : in STD_LOGIC;
           led7_an_o : out STD_LOGIC_VECTOR (3 downto 0);
           led7_seg_o : out STD_LOGIC_VECTOR (7 downto 0));
end top;





architecture Behavioral of top is

signal s1: unsigned (3 downto 0) := "0000";
signal s2: unsigned (3 downto 0) := "0000";
signal s3: unsigned (3 downto 0) := "0000";
signal s4: unsigned (3 downto 0) := "0000";





constant zero: STD_LOGIC_VECTOR (6 downto 0) := "0000001"; 
constant one: STD_LOGIC_VECTOR (6 downto 0 ):= "1001111";
constant two: STD_LOGIC_VECTOR (6 downto 0 ):= "0010010";
constant three: STD_LOGIC_VECTOR (6 downto 0) := "0000110";
constant four: STD_LOGIC_VECTOR (6 downto 0) := "1001100";
constant five: STD_LOGIC_VECTOR (6 downto 0) := "0100100"; 
constant six: STD_LOGIC_VECTOR (6 downto 0 ):= "0100000";
constant seven: STD_LOGIC_VECTOR (6 downto 0 ):= "0001111";
constant eight: STD_LOGIC_VECTOR (6 downto 0) := "0000000";
constant nine: STD_LOGIC_VECTOR (6 downto 0) := "0000100";
constant a: STD_LOGIC_VECTOR (6 downto 0) := "0001000";
constant b: STD_LOGIC_VECTOR (6 downto 0) := "1100000"; 
constant c: STD_LOGIC_VECTOR (6 downto 0 ):= "0110001";
constant d: STD_LOGIC_VECTOR (6 downto 0 ):= "1000010";
constant e: STD_LOGIC_VECTOR (6 downto 0) := "0110000";
constant f: STD_LOGIC_VECTOR (6 downto 0) := "0111000";
constant minus: STD_LOGIC_VECTOR (6 downto 0) := "1111110";


type state_type is (start, stop, reset, overflow);
signal state, new_state: state_type :=reset;
signal pb_sync, pb_sync_old, pb: STD_LOGIC := '0';



signal encoded_signal: STD_LOGIC_VECTOR(31 downto 0);
signal encoded_buff_signal: STD_LOGIC_VECTOR(31 downto 0);
signal clock: STD_LOGIC;
signal clock100: STD_LOGIC;



component divide
Port ( clk_i : in STD_LOGIC;
 rst_i : in STD_LOGIC;
 out_o1 : out STD_LOGIC;
 out_o2: out STD_LOGIC);
end component;

component display
Port ( clk_i : in STD_LOGIC;
        digit_i : in STD_LOGIC_VECTOR (31 downto 0);
        led7_an_o : out STD_LOGIC_VECTOR (3 downto 0);
        led7_seg_o : out STD_LOGIC_VECTOR (7 downto 0));
end component;
begin

divider:divide
    Port Map(clk_i=>clk_i,rst_i=>'0',out_o1=>clock,out_o2=>clock100);
displayer:display
    Port Map(clk_i=>clock, digit_i=>encoded_signal, led7_an_o=>led7_an_o, led7_seg_o=>led7_seg_o);

pb<=start_stop_button_i;
encoded_buff_signal(0)<='1';
encoded_buff_signal(8)<='1';
encoded_buff_signal(16)<='0';
encoded_buff_signal(24)<='1';
process(clk_i)

begin
    if rising_edge(clk_i) then
        pb_sync <= pb;
        pb_sync_old <= pb_sync; 
        state <=new_state;
       
    end if;
end process;

process(state, pb_sync, pb_sync_old, s4)
begin
    if pb_sync = '1' and pb_sync_old = '0' then
        case state is
            when start =>
                new_state <= stop;
            when stop =>
                new_state <= reset;
            when reset =>
                new_state <= start;
            when overflow =>
                new_state <= stop;
        end case;
    elsif (s4 = "0110" ) then
        new_state <= overflow;
    else
        new_state <= state;
    end if;
end process;
    
process (clock100, rst_i,s1,s2,s3,s4,state) 
begin
    case s1(3 downto 0) is
            when "0000" =>
             encoded_buff_signal(7 downto 1) <= zero;
            when "0001" =>
             encoded_buff_signal(7 downto 1) <= one;
            when "0010" =>
             encoded_buff_signal(7 downto 1) <= two;
            when "0011" =>
             encoded_buff_signal(7 downto 1) <= three;
            when "0100" =>
             encoded_buff_signal(7 downto 1) <= four;
            when "0101" =>
             encoded_buff_signal(7 downto 1) <= five;
            when "0110" =>
             encoded_buff_signal(7 downto 1) <= six;
            when "0111" =>
             encoded_buff_signal(7 downto 1) <= seven;
            when "1000" =>
             encoded_buff_signal(7 downto 1) <= eight;
            when "1001" =>
             encoded_buff_signal(7 downto 1) <= nine;
            when "1010" =>
             encoded_buff_signal(7 downto 1) <= a;
            when "1011" =>
             encoded_buff_signal(7 downto 1) <= b;
            when "1100" =>
             encoded_buff_signal(7 downto 1) <= c;
            when "1101" =>
             encoded_buff_signal(7 downto 1) <= d;
            when "1110" =>
             encoded_buff_signal(7 downto 1) <= e;
            when "1111" =>
             encoded_buff_signal(7 downto 1) <= f;
            when others => null;
        end case;
        
        case s2(3 downto 0) is
            when "0000" =>
            encoded_buff_signal(15 downto 9) <= zero;
            when "0001" =>
            encoded_buff_signal(15 downto 9) <= one;
            when "0010" =>
            encoded_buff_signal(15 downto 9) <= two;
            when "0011" =>
            encoded_buff_signal(15 downto 9) <= three;
            when "0100" =>
            encoded_buff_signal(15 downto 9) <= four;
            when "0101" =>
            encoded_buff_signal(15 downto 9) <= five;
            when "0110" =>
            encoded_buff_signal(15 downto 9) <= six;
            when "0111" =>
            encoded_buff_signal(15 downto 9) <= seven;
            when "1000" =>
            encoded_buff_signal(15 downto 9) <= eight;
            when "1001" =>
            encoded_buff_signal(15 downto 9) <= nine;
            when "1010" =>
            encoded_buff_signal(15 downto 9) <= a;
            when "1011" =>
            encoded_buff_signal(15 downto 9) <= b;
            when "1100" =>
            encoded_buff_signal(15 downto 9) <= c;
            when "1101" =>
            encoded_buff_signal(15 downto 9) <= d;
            when "1110" =>
            encoded_buff_signal(15 downto 9) <= e;
            when "1111" =>
            encoded_buff_signal(15 downto 9) <= f;
            when others => null;
        end case;
        case s3(3 downto 0) is
                    when "0000" =>
                     encoded_buff_signal(23 downto 17) <= zero;
                    when "0001" =>
                     encoded_buff_signal(23 downto 17) <= one;
                    when "0010" =>
                     encoded_buff_signal(23 downto 17) <= two;
                    when "0011" =>
                     encoded_buff_signal(23 downto 17) <= three;
                    when "0100" =>
                     encoded_buff_signal(23 downto 17) <= four;
                    when "0101" =>
                     encoded_buff_signal(23 downto 17) <= five;
                    when "0110" =>
                     encoded_buff_signal(23 downto 17) <= six;
                    when "0111" =>
                     encoded_buff_signal(23 downto 17) <= seven;
                    when "1000" =>
                     encoded_buff_signal(23 downto 17) <= eight;
                    when "1001" =>
                     encoded_buff_signal(23 downto 17) <= nine;
                    when "1010" =>
                     encoded_buff_signal(23 downto 17) <= a;
                    when "1011" =>
                     encoded_buff_signal(23 downto 17) <= b;
                    when "1100" =>
                     encoded_buff_signal(23 downto 17) <= c;
                    when "1101" =>
                     encoded_buff_signal(23 downto 17) <= d;
                    when "1110" =>
                     encoded_buff_signal(23 downto 17) <= e;
                    when "1111" =>
                     encoded_buff_signal(23 downto 17) <= f;
                    when others => null;
                end case;
                
                case s4(3 downto 0) is
                    when "0000" =>
                    encoded_buff_signal(31 downto 25) <= zero;
                    when "0001" =>
                    encoded_buff_signal(31 downto 25) <= one;
                    when "0010" =>
                    encoded_buff_signal(31 downto 25) <= two;
                    when "0011" =>
                    encoded_buff_signal(31 downto 25) <= three;
                    when "0100" =>
                    encoded_buff_signal(31 downto 25) <= four;
                    when "0101" =>
                    encoded_buff_signal(31 downto 25) <= five;
                    when "0110" =>
                    encoded_buff_signal(31 downto 25) <= six;
                    when "0111" =>
                    encoded_buff_signal(31 downto 25) <= seven;
                    when "1000" =>
                    encoded_buff_signal(31 downto 25) <= eight;
                    when "1001" =>
                    encoded_buff_signal(31 downto 25) <= nine;
                    when "1010" =>
                    encoded_buff_signal(31 downto 25) <= a;
                    when "1011" =>
                    encoded_buff_signal(31 downto 25) <= b;
                    when "1100" =>
                    encoded_buff_signal(31 downto 25) <= c;
                    when "1101" =>
                    encoded_buff_signal(31 downto 25) <= d;
                    when "1110" =>
                    encoded_buff_signal(31 downto 25) <= e;
                    when "1111" =>
                    encoded_buff_signal(31 downto 25) <= f;
                    when others => null;
                end case;




     if rst_i = '1' then
        s1 <= "0000";
        s2 <= "0000";
        s3 <= "0000";
        s4 <= "0000";
       
     elsif rising_edge(clock100) then
        
        if state = stop then
            s1 <= s1 + 0;
            s2 <= s2 + 0;
            s1 <= s3 + 0;
            s4 <= s4 + 0;
        end if;
        --STATE START 
        if state = start then
            s1 <= s1 + 1;
            if(s1 = "1001") then
                s2 <= s2+1;
                s1 <= "0000";
            end if;
        
            if(s2 = "1001") then
                s3 <= s3+1;
                s2 <= "0000";
            end if;
         
            if(s3 = "1001") then
                s4 <= s4+1;
                s3 <= "0000";
            end if;

        end if;
        if state = reset then
            s1 <= "0000";
            s2 <= "0000";
            s3 <= "0000";
            s4 <= "0000";
        end if;
    -- STATE OVERFLOW
        if state = overflow then
            encoded_buff_signal(7 downto 1) <= minus;
            encoded_buff_signal(15 downto 9) <= minus;
            encoded_buff_signal(23 downto 17) <= minus;
            encoded_buff_signal(31 downto 25) <= minus;
        end if;
   end if;    
        
        
    end process; 
 encoded_signal <= encoded_buff_signal;
       




end Behavioral;