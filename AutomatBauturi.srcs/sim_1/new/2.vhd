library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_AutomatBauturi is
end tb_AutomatBauturi;

architecture Behavioral of tb_AutomatBauturi is

    signal clk           : STD_LOGIC := '0';
    signal reset         : STD_LOGIC := '0';
    signal moneda_1leu   : STD_LOGIC := '0';
    signal moneda_5lei   : STD_LOGIC := '0';
    signal moneda_10lei  : STD_LOGIC := '0';
    signal cerere_produs : STD_LOGIC := '0';
    signal cerere_rest   : STD_LOGIC := '0';
    signal produs        : STD_LOGIC := '0';
    signal rest_1leu     : STD_LOGIC := '0';
    signal rest_5lei     : STD_LOGIC := '0';

    -- Instanțierea unității sub test (UUT)
    component AutomatBauturi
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
    end component;

begin

    UUT: AutomatBauturi
        Port map (
            clk           => clk,
            reset         => reset,
            moneda_1leu   => moneda_1leu,
            moneda_5lei   => moneda_5lei,
            moneda_10lei  => moneda_10lei,
            cerere_produs => cerere_produs,
            cerere_rest   => cerere_rest,
            produs        => produs,
            rest_1leu     => rest_1leu,
            rest_5lei     => rest_5lei
        );

    process
    begin
        while true loop
            clk <= '0';
            wait for 20 ns;
            clk <= '1';
            wait for 20 ns;
        end loop;
    end process;

process
begin
    wait for 20 ns;

    -- Resetare automată
    reset <= '1';
    wait for 40 ns;
    reset <= '0';
    wait for 20 ns;
    -- Introducere monede și cerere produs
    moneda_1leu <= '1';
    wait for 40 ns;
    moneda_1leu <= '0';
    
    moneda_5lei <= '1';
    wait for 40 ns;
    moneda_5lei <= '0';

    cerere_produs <= '1';
    wait for 40 ns;
    cerere_produs <= '0';
    wait for 120 ns;

    -- Cerere rest
    cerere_rest <= '1';
    wait for 40 ns;
    cerere_rest <= '0';
    wait for 120 ns;

    -- Caz nou: 7 bancnote de 1 leu
    reset <= '1';
    wait for 40 ns;
    reset <= '0';
        wait for 20 ns;

    
    moneda_1leu <= '1';
    wait for 40 ns;
    moneda_1leu <= '0';

    moneda_1leu <= '1';
    wait for 40 ns;
    moneda_1leu <= '0';

    moneda_1leu <= '1';
    wait for 40 ns;
    moneda_1leu <= '0';

    moneda_1leu <= '1';
    wait for 40 ns;
    moneda_1leu <= '0';

    moneda_1leu <= '1';
    wait for 40 ns;
    moneda_1leu <= '0';
    
    moneda_1leu <= '1';
    wait for 40 ns;
    moneda_1leu <= '0';

    moneda_1leu <= '1';
    wait for 40 ns;
    moneda_1leu <= '0';

    -- Cerere produs
    cerere_produs <= '1';
    wait for 40 ns;
    cerere_produs <= '0';
    wait for 120 ns;

    -- Cerere rest
    cerere_rest <= '1';
    wait for 40 ns;
    cerere_rest <= '0';
    wait for 120 ns;
   
    -- Finalizarea simulării
    wait for 100 ns;

    -- Opresc simularea
    wait;
end process;


    
end Behavioral;
