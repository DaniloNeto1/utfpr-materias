No código VHDL abaixo, quais serão os valores de 'y' e 'z'?
VARIABLE x : BIT_VECTOR(3 DOWNTO 0) := 1010;
VARIABLE y : BIT_VECTOR(3 DOWNTO 0) := 0000;
VARIABLE z : BIT_VECTOR(3 DOWNTO 0) := 0000;

..

y := x SRL 2;
z := y SRL 2;

Escolha uma opção:
y = "0010" e z = "0100"
y = "0010" e z = "1000"
y = "0100" e z = "1000"
y = "0100" e z = "0100"


O seguinte código representa qual das portas lógicas?
WITH ab SELECT 
y <= 1 WHEN "11"; 0    WHEN OTHERS;

Escolha uma opção:
Porta AND
Porta NAND
Porta OR
Porta NOT


Como declarar uma porta OR de 2 entradas na modelagem estrutural?
Questão 8 Escolha uma opção:


COMPONENT or_gate IS 
PORT (a, b : IN BIT;
              x, y : OUT BIT);
END COMPONENT;

COMPONENT or IS 
PORT (a, b : IN BIT;
              y : OUT BIT);
END COMPONENT;

COMPONENT or IS 
PORT (a, b : IN BIT;
              x, y : OUT BIT);
END COMPONENT;

COMPONENT or_gate IS 
PORT (a, b : IN BIT;
              y : OUT BIT);
END COMPONENT;