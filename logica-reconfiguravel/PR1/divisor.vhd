library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity divisor is
  generic ( N : integer := 3 );
  port (
    a    : in  std_logic_vector(N-1 downto 0);
    b    : in  std_logic_vector(N-1 downto 0);
    dig2 : out std_logic_vector(3 downto 0);
    dig1 : out std_logic_vector(3 downto 0);
    dig0 : out std_logic_vector(3 downto 0)
  );
end entity;

architecture rtl of divisor is
  signal ua, ub, uq, ur : unsigned(N-1 downto 0);
  signal div_zero_sig : std_logic;
begin
  ua <= unsigned(a);
  ub <= unsigned(b);
  
  -- aqui so verifico a divisao por 0, para garantir
  div_zero_sig <= '1' when ub = to_unsigned(0, N) else '0';
  
  -- os calculos
  uq <= ua / ub when div_zero_sig = '0' else (others => '0');
  ur <= ua mod ub when div_zero_sig = '0' else (others => '0');

  -- se div_zero=1, envia 1110 para virar tracinho (-) no decodificador
  dig2 <= "1110" when div_zero_sig = '1' else "1111"; 
  dig1 <= "1110" when div_zero_sig = '1' else std_logic_vector(resize(uq, 4));
  dig0 <= "1110" when div_zero_sig = '1' else std_logic_vector(resize(ur, 4));
end architecture;