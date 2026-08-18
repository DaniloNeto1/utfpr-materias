-- Aluno: DANILO PIETROBON NETO | RA: 2417014
-- Projeto: Maquina de Lavar (Edital PR3)


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.pacote_pr3.all;

entity top_level is
    port (
        MAX10_CLK1_50 : in  std_logic;
        KEY           : in  std_logic_vector(1 downto 0); -- key0 = reset, key1 = avanca
        LEDR          : out std_logic_vector(9 downto 0);
        HEX5, HEX4, HEX3, HEX2, HEX1, HEX0 : out std_logic_vector(6 downto 0)
    );
end entity top_level;

architecture estrutural of top_level is
    --estados
    type state_type is (STAND_BY, ENXAGUE, MOLHO, CENTRIFUGA);
    signal estado_atual : state_type;

    --clocks
    signal clk_2Hz, clk_0_5Hz, clk_10Hz : std_logic;
    
    --sinais para debouncing/borda do botao KEY1
    signal key1_reg1, key1_reg2 : std_logic := '1';
    signal key1_falling_edge : std_logic;

    --registradores auxiliares para os efeitos dos LED
    signal shift_reg_centrifuga : std_logic_vector(9 downto 0) := "0000000001";
begin

    --instanciacao dos divisores de clock (Base 50 MHz)
    div_2Hz: divisor_clock generic map(max_count => 12500000) port map(MAX10_CLK1_50, KEY(0), clk_2Hz);
    div_0_5Hz: divisor_clock generic map(max_count => 50000000) port map(MAX10_CLK1_50, KEY(0), clk_0_5Hz);
    div_10Hz: divisor_clock generic map(max_count => 2500000) port map(MAX10_CLK1_50, KEY(0), clk_10Hz);

    --detector de borda de descida para KEY1
    process(MAX10_CLK1_50)
    begin
        if rising_edge(MAX10_CLK1_50) then
            key1_reg1 <= KEY(1);
            key1_reg2 <= key1_reg1;
        end if;
    end process;
    key1_falling_edge <= '1' when (key1_reg2 = '1' and key1_reg1 = '0') else '0';

    --(FSM)
    process(MAX10_CLK1_50, KEY(0))
    begin
        if KEY(0) = '0' then 
            estado_atual <= STAND_BY;
        elsif rising_edge(MAX10_CLK1_50) then
            if key1_falling_edge = '1' then
                case estado_atual is
                    when STAND_BY => estado_atual <= ENXAGUE;
                    when ENXAGUE  => estado_atual <= MOLHO;
                    when MOLHO    => estado_atual <= CENTRIFUGA;
                    when CENTRIFUGA => estado_atual <= STAND_BY;
                end case;
            end if;
        end if;
    end process;

    --registrador de deslocamento para a centrifuga (10 Hz)
    process(clk_10Hz, KEY(0))
    begin
        if KEY(0) = '0' then
            shift_reg_centrifuga <= "0000000001";
        elsif rising_edge(clk_10Hz) then
            if estado_atual = CENTRIFUGA then
                shift_reg_centrifuga <= shift_reg_centrifuga(8 downto 0) & shift_reg_centrifuga(9);
            else
                shift_reg_centrifuga <= "0000000001";
            end if;
        end if;
    end process;

    --(LEDs e Displays)
    process(estado_atual, clk_2Hz, clk_0_5Hz, shift_reg_centrifuga)
    begin
        HEX5 <= "1111111"; HEX4 <= "1111111"; HEX3 <= "1111111";
        
        LEDR <= (others => '0');
        HEX2 <= "1111111"; HEX1 <= "1111111"; HEX0 <= "1111111";

        case estado_atual is
            when STAND_BY =>
                LEDR(0) <= '1';
                --mensagem S b b
                HEX2 <= "0010010"; --S 
                HEX1 <= "0000011"; --b 
                HEX0 <= "0000011"; --b

            when ENXAGUE =>
                if clk_2Hz = '1' then
                    LEDR <= "1111100000";
                else
                    LEDR <= "0000011111";
                end if;
                --mensagem E N H
                HEX2 <= "0000110"; --E
                HEX1 <= "1001000"; --N 
                HEX0 <= "0001001"; --H 

            when MOLHO =>
                LEDR(9) <= clk_0_5Hz;
                --mensagem N O L
                HEX2 <= "1001000"; --N 
                HEX1 <= "1000000"; --O 
                HEX0 <= "1000111"; --L 

            when CENTRIFUGA =>
                LEDR <= shift_reg_centrifuga;
                --mensagem C E N
                HEX2 <= "1000110"; --C 
                HEX1 <= "0000110"; --E 
                HEX0 <= "1001000"; --N 
        end case;
    end process;

end architecture estrutural;