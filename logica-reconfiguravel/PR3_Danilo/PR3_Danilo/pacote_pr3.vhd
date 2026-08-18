-- Aluno: DANILO PIETROBON NETO | RA: 2417014
-- Projeto: Maquina de Lavar (Edital PR3)


library ieee;
use ieee.std_logic_1164.all;

package pacote_pr3 is
    component divisor_clock is
        generic ( max_count : integer );
        port (
            clk_in  : in  std_logic;
            rst_n   : in  std_logic;
            clk_out : out std_logic
        );
    end component;
end package pacote_pr3;