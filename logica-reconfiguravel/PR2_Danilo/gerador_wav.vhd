-- Aluno: DANILO PIETROBON NETO | RA: 2417014
-- Link do Video: https://drive.google.com/file/d/1U58Yo0StqaS760P8utLmgqmLThiycQ1G/view?usp=sharing
-- https://www.youtube.com/watch?v=emdv2eaXp2Q
-- Especificacoes: 8 Bits, Freq: 200/320Hz, Onda: Quadrada e Wav 4 (Semicirculo inferior)
-- Resistores do DAC R-2R montado: R = 10 kOhm / 2R = 20 kOhm
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity gerador_wav is
    port (
        clk_200hz : in  std_logic;
        clk_320hz : in  std_logic;
        sw_freq   : in  std_logic;
        sw_wave   : in  std_logic;
        dac_out   : out std_logic_vector(7 downto 0)
    );
end entity gerador_wav;

architecture rtl of gerador_wav is
    type rom_type is array (0 to 255) of integer range 0 to 255;
    
    function cria_onda4 return rom_type is
        variable rom : rom_type;
        variable x_norm : real;
        variable y : real;
    begin
        for i in 0 to 255 loop
            --normalizo o eixo X (o tempo T) para o intervalo [-1.0, 1.0]
            x_norm := (real(i) - 127.5) / 127.5;
            
            --equacao do semicirculo
            y := 255.0 - (255.0 * sqrt(1.0 - (x_norm * x_norm)));
            
            rom(i) := integer(round(y));
        end loop;
        return rom;
    end function;
    
    constant LUT_ONDA4 : rom_type := cria_onda4;
    signal indice : integer range 0 to 255 := 0;
    signal clk_ativo : std_logic;
begin
    clk_ativo <= clk_200hz when sw_freq = '0' else clk_320hz;
    
    process(clk_ativo)
    begin
        if rising_edge(clk_ativo) then
            --PRIMEIRO seleciona saida com indice ATUAL
            if sw_wave = '0' then
                if indice < 128 then
                    dac_out <= "11111111";
                else
                    dac_out <= "00000000";
                end if;
            else
                dac_out <= std_logic_vector(to_unsigned(LUT_ONDA4(indice), 8));
            end if;
            
            --DEPOIS incrementa para proximo ciclo
            if indice = 255 then
                indice <= 0;
            else
                indice <= indice + 1;
            end if;
        end if;
    end process;
end architecture rtl;