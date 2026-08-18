-- Aluno: Danilo Pietrobon Neto
-- RA: 2417014
-- PR1 - Lógica Reconfigurável

library ieee;
use ieee.std_logic_1164.all;

entity top_level is
  port (
    SW   : in  std_logic_vector(9 downto 0);
    HEX0 : out std_logic_vector(6 downto 0);
    HEX1 : out std_logic_vector(6 downto 0);
    HEX2 : out std_logic_vector(6 downto 0);
    HEX3 : out std_logic_vector(6 downto 0);
    HEX4 : out std_logic_vector(6 downto 0);
    HEX5 : out std_logic_vector(6 downto 0)
  );
end entity;

architecture rtl of top_level is
  component pratica1 is
    generic ( N : integer := 3 );
    port (
      a, b : in  std_logic_vector(N-1 downto 0);
      op   : in  std_logic;
      HEX0, HEX1, HEX2, HEX3, HEX4, HEX5 : out std_logic_vector(6 downto 0)
    );
  end component;

begin
  U_PRATICA: pratica1
    generic map ( N => 3 )
    port map (
      a    => SW(8 downto 6),
      b    => SW(2 downto 0),
      op   => SW(9),
      HEX0 => HEX0,
      HEX1 => HEX1,
      HEX2 => HEX2,
      HEX3 => HEX3,
      HEX4 => HEX4,
      HEX5 => HEX5
    );
end architecture;