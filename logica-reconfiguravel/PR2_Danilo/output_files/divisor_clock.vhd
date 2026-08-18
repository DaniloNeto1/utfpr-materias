-- Aluno: DANILO PIETROBON NETO | RA: 2417014
-- Link do Video: https://drive.google.com/file/d/1U58Yo0StqaS760P8utLmgqmLThiycQ1G/view?usp=sharing
-- https://www.youtube.com/watch?v=emdv2eaXp2Q
-- Especificacoes: 8 Bits, Freq: 200/320Hz, Onda: Quadrada e Wav 4 (Semicirculo inferior)
-- Resistores do DAC R-2R montado: R = 10 kOhm / 2R = 20 kOhm
library ieee;
use ieee.std_logic_1164.all;

entity divisor_clock is
    generic (
        max_count : integer := 50000
    );
    port (
        clk_in  : in  std_logic;
        clk_out : out std_logic
    );
end entity divisor_clock;

architecture rtl of divisor_clock is
    signal count : integer range 0 to 100000 := 0;
    signal estado : std_logic := '0';
begin
    process(clk_in)
    begin
        if rising_edge(clk_in) then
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