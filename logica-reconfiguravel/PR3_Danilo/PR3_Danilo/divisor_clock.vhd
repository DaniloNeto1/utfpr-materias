-- Aluno: DANILO PIETROBON NETO | RA: 2417014
-- Projeto: Maquina de Lavar (Edital PR3)


library ieee;
use ieee.std_logic_1164.all;

entity divisor_clock is
    generic (
        max_count : integer := 50000
    );
    port (
        clk_in  : in  std_logic;
        rst_n   : in  std_logic;
        clk_out : out std_logic
    );
end entity divisor_clock;

architecture rtl of divisor_clock is
    signal count : integer range 0 to max_count := 0;
    signal estado : std_logic := '0';
begin
    process(clk_in, rst_n)
    begin
        if rst_n = '0' then
            count <= 0;
            estado <= '0';
        elsif rising_edge(clk_in) then
            if count >= max_count - 1 then
                count <= 0;
                estado <= not estado;
            else
                count <= count + 1;
            end if;
        end if;
    end process;
    clk_out <= estado;
end architecture rtl;