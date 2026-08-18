-- Aluno: DANILO PIETROBON NETO | RA: 2417014
-- Link do Video: https://drive.google.com/file/d/1U58Yo0StqaS760P8utLmgqmLThiycQ1G/view?usp=sharing
-- https://www.youtube.com/watch?v=emdv2eaXp2Q
-- Especificacoes: 8 Bits, Freq: 200/320Hz, Onda: Quadrada e Wav 4 (Semicirculo inferior)
-- Resistores do DAC R-2R montado: R = 10 kOhm / 2R = 20 kOhm
library ieee;
use ieee.std_logic_1164.all;
use work.pacote_pr2.all;

entity top_level is
    port (
        MAX10_CLK1_50 : in  std_logic;
        SW            : in  std_logic_vector(9 downto 0);
        HEX5, HEX4, HEX3, HEX2 : out std_logic_vector(6 downto 0);
        GPIO          : out std_logic_vector(7 downto 0)
    );
end entity top_level;

architecture estrutural of top_level is
    signal clk_200, clk_320 : std_logic;
    signal num_hex5, num_hex4, num_hex3, num_hex2 : std_logic_vector(3 downto 0);
begin
    --(50MHz / 2*freq*256)
    --para 200 Hz 50.000.000 / (2*200*256) = 488
    div_200: divisor_clock generic map(max_count => 488) port map(MAX10_CLK1_50, clk_200);
    --para 320 Hz 50.000.000 / (2*320*256) = 305
    div_320: divisor_clock generic map(max_count => 305) port map(MAX10_CLK1_50, clk_320);

    --gerador R-2R
    gerador: gerador_wav
        port map (
            clk_200hz => clk_200,
            clk_320hz => clk_320,
            sw_freq   => SW(0),
            sw_wave   => SW(9),
            dac_out   => GPIO
        );

    --logica de controle dos displays conforme o edital
    num_hex5 <= "0100" when SW(9) = '1' else "0000"; -- HEX5: 4 (Wav4) ou 0 (Quadrada)
    num_hex4 <= "0011" when SW(0) = '1' else "0010"; -- HEX4: 3 ou 2
    num_hex3 <= "0010" when SW(0) = '1' else "0000"; -- HEX3: 2 ou 0
    num_hex2 <= "0000";                              -- HEX2: Sempre 0

    disp5: display_7seg port map(dado_in => num_hex5, seg_out => HEX5);
    disp4: display_7seg port map(dado_in => num_hex4, seg_out => HEX4);
    disp3: display_7seg port map(dado_in => num_hex3, seg_out => HEX3);
    disp2: display_7seg port map(dado_in => num_hex2, seg_out => HEX2);

end architecture estrutural;