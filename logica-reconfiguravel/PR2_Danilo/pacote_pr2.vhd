-- Aluno: DANILO PIETROBON NETO | RA: 2417014
-- Link do Video: https://drive.google.com/file/d/1U58Yo0StqaS760P8utLmgqmLThiycQ1G/view?usp=sharing
-- https://www.youtube.com/watch?v=emdv2eaXp2Q
-- Especificacoes: 8 Bits, Freq: 200/320Hz, Onda: Quadrada e Wav 4 (Semicirculo inferior)
-- Resistores do DAC R-2R montado: R = 10 kOhm / 2R = 20 kOhm
library ieee;
use ieee.std_logic_1164.all;

package pacote_pr2 is
    --componente generico exigido pelo edital
    component divisor_clock is
        generic ( max_count : integer );
        port (
            clk_in  : in  std_logic;
            clk_out : out std_logic
        );
    end component;

    component gerador_wav is
        port (
            clk_200hz : in  std_logic;
            clk_320hz : in  std_logic;
            sw_freq   : in  std_logic;
            sw_wave   : in  std_logic;
            dac_out   : out std_logic_vector(7 downto 0)
        );
    end component;

    component display_7seg is
        port (
            dado_in : in  std_logic_vector(3 downto 0);
            seg_out : out std_logic_vector(6 downto 0)
        );
    end component;
end package pacote_pr2;