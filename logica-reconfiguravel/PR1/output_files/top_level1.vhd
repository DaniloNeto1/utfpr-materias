library ieee;
use ieee.std_logic_1164.all;

entity top_level1 is
    port(
        SW   : in  std_logic_vector(9 downto 0);
        HEX0 : out std_logic_vector(6 downto 0);
        HEX1 : out std_logic_vector(6 downto 0)
    );
end entity;

architecture arc of top_level is

begin

    U1 : entity work.pratica1
    generic map(
        N => 3
    )
    port map(
        a    => SW(8 downto 6),
        b    => SW(2 downto 0),
        op   => SW(9),
        seg1 => HEX1,
        seg0 => HEX0
    );

end architecture;