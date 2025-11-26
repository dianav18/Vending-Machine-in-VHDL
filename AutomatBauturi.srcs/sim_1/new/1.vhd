library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity AutomatBauturi is
    Port (
        clk           : in STD_LOGIC;
        reset         : in STD_LOGIC;
        moneda_1leu   : in STD_LOGIC;
        moneda_5lei   : in STD_LOGIC;
        moneda_10lei  : in STD_LOGIC;
        cerere_produs : in STD_LOGIC;
        cerere_rest   : in STD_LOGIC;
        produs        : out STD_LOGIC;
        rest_1leu     : out STD_LOGIC;
        rest_5lei     : out STD_LOGIC
    );
end AutomatBauturi;

architecture Behavioral of AutomatBauturi is

    type state_type is (IDLE, DELIVERING, RETURNING_CHANGE);
    signal current_state, next_state : state_type;

    signal suma : INTEGER range 0 to 10 := 0;
    signal next_suma : INTEGER range 0 to 10 := 0;

    signal produs_int, next_produs_int : STD_LOGIC := '0';
    signal rest_1leu_int, next_rest_1leu_int : STD_LOGIC := '0';
    signal rest_5lei_int, next_rest_5lei_int : STD_LOGIC := '0';

begin

    process(clk, reset)
    begin
        if reset = '1' then
            current_state <= IDLE;
            suma <= 0;
            produs_int <= '0';
            rest_1leu_int <= '0';
            rest_5lei_int <= '0';
        elsif rising_edge(clk) then
            current_state <= next_state;
            suma <= next_suma;
            produs_int <= next_produs_int;
            rest_1leu_int <= next_rest_1leu_int;
            rest_5lei_int <= next_rest_5lei_int;
        end if;
    end process;

    produs <= '1' when (current_state = DELIVERING and suma >= 5) else '0';
    rest_1leu <= rest_1leu_int;
    rest_5lei <= rest_5lei_int;

    process(current_state, moneda_1leu, moneda_5lei, moneda_10lei, cerere_produs, cerere_rest, suma)
    begin
        next_state <= current_state;
       next_suma <= suma;
       next_produs_int <= '0';
      next_rest_1leu_int <= '0';
      next_rest_5lei_int <= '0';

        case current_state is
            when IDLE =>
                if moneda_1leu = '1' then
                    next_suma <= suma + 1;
                elsif moneda_5lei = '1' then
                    next_suma <= suma + 5;
                elsif moneda_10lei = '1' then
                    next_suma <= suma + 10;
                elsif cerere_produs = '1' then
                    next_state <= DELIVERING;
                elsif cerere_rest = '1' then
                    next_state <= RETURNING_CHANGE;
                end if;

            when DELIVERING =>
                if suma >= 5 then
                    next_suma <= suma - 5; 
                    next_produs_int <= '1';
                end if;
                next_state <= IDLE;

            when RETURNING_CHANGE =>
                if suma >= 5 then
                    next_suma <= suma - 5;
                    next_rest_5lei_int <= '1';
                    next_state <= RETURNING_CHANGE;   
                elsif suma >= 1 then
                    next_suma <= suma - 1;
                    next_rest_1leu_int <= '1';
                    next_state <= RETURNING_CHANGE;
                else
                    next_state <= IDLE;          
                end if;

            when others =>
                next_state <= IDLE;
        end case;
    end process;

end Behavioral;
