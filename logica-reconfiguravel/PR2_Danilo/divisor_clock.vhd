library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity divisor_clock is
    generic (
        max_count : integer := 50000 -- Valor default
    );
    port (
        clk_in  : in  std_logic;
        clk_out : out std_logic
    );
end entity divisor_clock;

architecture rtl of divisor_clock is
    signal count : integer range 0 to max_count := 0;
    signal estado : std_logic := '0';
begin
    process(clk_in)
    begin
        if rising_edge(clk_in) then
            if count = max_count - 1 then
                count <= 0;
                estado <= not estado;
            else
                count <= count + 1;
            end if;
        end if;
    end process;
    clk_out <= estado;
end architecture rtl;