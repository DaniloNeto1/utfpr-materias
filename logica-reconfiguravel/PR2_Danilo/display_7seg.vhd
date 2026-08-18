-- Aluno: DANILO PIETROBON NETO | RA: 2417014
-- Link do Video: https://drive.google.com/file/d/1U58Yo0StqaS760P8utLmgqmLThiycQ1G/view?usp=sharing
-- https://www.youtube.com/watch?v=emdv2eaXp2Q
-- Especificacoes: 8 Bits, Freq: 200/320Hz, Onda: Quadrada e Wav 4 (Semicirculo inferior)
-- Resistores do DAC R-2R montado: R = 10 kOhm / 2R = 20 kOhm
library ieee;
use ieee.std_logic_1164.all;

entity display_7seg is
    port (
        dado_in : in  std_logic_vector(3 downto 0);
        seg_out : out std_logic_vector(6 downto 0)
    );
end entity display_7seg;

architecture arch of display_7seg is
begin
    process(dado_in)
    begin
        case dado_in is
            when "0000" => seg_out <= "1000000"; -- digito 0
            when "0010" => seg_out <= "0100100"; -- digito 2
            when "0011" => seg_out <= "0110000"; -- digito 3
            when "0100" => seg_out <= "0011001"; -- digito 4
            when others => seg_out <= "1111111"; -- apagado
        end case;
    end process;
end architecture arch;