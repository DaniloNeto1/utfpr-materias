library ieee;
use ieee.std_logic_1164.all;

entity mux_resultado is
  generic ( W : integer := 4 );
  port (
    sel     : in  std_logic;
    in0     : in  std_logic_vector(W-1 downto 0);
    in1     : in  std_logic_vector(W-1 downto 0);
    out_mux : out std_logic_vector(W-1 downto 0)
  );
end entity;

architecture rtl of mux_resultado is
begin
  out_mux <= in0 when sel = '0' else in1;
end architecture;