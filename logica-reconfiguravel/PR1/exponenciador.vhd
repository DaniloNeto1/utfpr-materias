library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity exponenciador is
  generic ( N : integer := 3 );
  port (
    a    : in  std_logic_vector(N-1 downto 0);
    b    : in  std_logic_vector(N-1 downto 0);
    dig2 : out std_logic_vector(3 downto 0);
    dig1 : out std_logic_vector(3 downto 0);
    dig0 : out std_logic_vector(3 downto 0)
  );
end entity;

architecture rtl of exponenciador is
  --sinais convertidos para inteiro para facilitar
  signal int_a : integer;
  signal int_b : integer;
  signal exp   : integer;
  signal res   : integer;
  
  --sinais para a separacao dos digitos
  signal c_int, d_int, u_int : integer;
begin
  int_a <= to_integer(unsigned(a));
  int_b <= to_integer(unsigned(b));
  
  --operacao que foi dada pelo meu RA a ^ (b mod 3)
  exp <= int_b mod 3;
  
  --nao da pra usar process entao vai desse jeito
  res <= 1 when exp = 0 else
         int_a when exp = 1 else
         int_a * int_a;

  c_int <= res / 100;
  d_int <= (res / 10) mod 10;
  u_int <= res mod 10;
  
  --conversao dos inteiros de volta para std_logic_vector(3 downto 0) 
  dig2 <= std_logic_vector(to_unsigned(c_int, 4));
  dig1 <= std_logic_vector(to_unsigned(d_int, 4));
  dig0 <= std_logic_vector(to_unsigned(u_int, 4));

end architecture;