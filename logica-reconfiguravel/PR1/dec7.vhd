library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dec7 is
  generic ( W : integer := 4 );
  port (
    bcd : in  std_logic_vector(W-1 downto 0);
    seg : out std_logic_vector(6 downto 0)
  );
end entity;

architecture rtl of dec7 is
  signal bcd_ext : std_logic_vector(3 downto 0);
begin
  --ajuste do tamanho do vetor forma concorrente
  bcd_ext <= std_logic_vector(resize(unsigned(bcd), 4));

  with bcd_ext select
    seg <= "1000000" when "0000", --0
           "1111001" when "0001", --1
           "0100100" when "0010", --2
           "0110000" when "0011", --3
           "0011001" when "0100", --4
           "0010010" when "0101", --5
           "0000010" when "0110", --6
           "1111000" when "0111", --7
           "0000000" when "1000", --8
           "0010000" when "1001", --9
           "0111111" when "1110", --div
           "1111111" when others; --desligado
end architecture;