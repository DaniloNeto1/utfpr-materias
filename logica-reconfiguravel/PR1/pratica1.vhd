library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

--pacotes
package pacote_pratica1 is
  component divisor is
    generic ( N : integer := 3 );
    port (
      a, b : in std_logic_vector(N-1 downto 0);
      dig2, dig1, dig0 : out std_logic_vector(3 downto 0)
    );
  end component;
  
  component exponenciador is
    generic ( N : integer := 3 );
    port (
      a, b : in std_logic_vector(N-1 downto 0);
      dig2, dig1, dig0 : out std_logic_vector(3 downto 0)
    );
  end component;
  
  component mux_resultado is
    generic ( W : integer := 4 );
    port (
      sel : in std_logic;
      in0, in1 : in std_logic_vector(W-1 downto 0);
      out_mux : out std_logic_vector(W-1 downto 0)
    );
  end component;
  
  component dec7 is
    generic ( W : integer := 4 );
    port (
      bcd : in std_logic_vector(W-1 downto 0);
      seg : out std_logic_vector(6 downto 0)
    );
  end component;
end package;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.pacote_pratica1.all;

entity pratica1 is
  generic ( N : integer := 3 );
  port (
    a    : in  std_logic_vector(N-1 downto 0);
    b    : in  std_logic_vector(N-1 downto 0);
    op   : in  std_logic;
    HEX0 : out std_logic_vector(6 downto 0);
    HEX1 : out std_logic_vector(6 downto 0);
    HEX2 : out std_logic_vector(6 downto 0);
    HEX3 : out std_logic_vector(6 downto 0);
    HEX4 : out std_logic_vector(6 downto 0);
    HEX5 : out std_logic_vector(6 downto 0)
  );
end entity;

architecture rtl of pratica1 is
  signal dig2_div, dig1_div, dig0_div : std_logic_vector(3 downto 0);
  signal dig2_exp, dig1_exp, dig0_exp : std_logic_vector(3 downto 0);
  signal dig2_mux, dig1_mux, dig0_mux : std_logic_vector(3 downto 0);
begin

  U_DIV: divisor generic map(N=>N) port map(a => a, b => b, dig2 => dig2_div, dig1 => dig1_div, dig0 => dig0_div);
  U_EXP: exponenciador generic map(N=>N) port map(a => a, b => b, dig2 => dig2_exp, dig1 => dig1_exp, dig0 => dig0_exp);
  
  --port map seleciona entre os resultados da div (op=0) e exp(op=1)
  MUX_D2: mux_resultado generic map(W=>4) port map(sel => op, in0 => dig2_div, in1 => dig2_exp, out_mux => dig2_mux);
  MUX_D1: mux_resultado generic map(W=>4) port map(sel => op, in0 => dig1_div, in1 => dig1_exp, out_mux => dig1_mux);
  MUX_D0: mux_resultado generic map(W=>4) port map(sel => op, in0 => dig0_div, in1 => dig0_exp, out_mux => dig0_mux);
  
  MUX_H3: mux_resultado generic map(W=>7) port map(sel => op, in0 => "0110110", in1 => "0101011", out_mux => HEX3);

  --mapeamento dos 7 segmentos
  --chaves de entrada
  DEC_H5: dec7 generic map(W=>N) port map(bcd => a, seg => HEX5);
  DEC_H4: dec7 generic map(W=>N) port map(bcd => b, seg => HEX4);
  
  --exibir resultados finais
  DEC_H2: dec7 generic map(W=>4) port map(bcd => dig2_mux, seg => HEX2);
  DEC_H1: dec7 generic map(W=>4) port map(bcd => dig1_mux, seg => HEX1);
  DEC_H0: dec7 generic map(W=>4) port map(bcd => dig0_mux, seg => HEX0);

end architecture;