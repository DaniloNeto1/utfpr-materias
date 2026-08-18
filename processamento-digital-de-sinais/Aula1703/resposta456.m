clear all; close all;

n = 0:2047;
fs = 8000;
t = n/fs;

%% 4) Geração das Senóides Individuais
x1 = sin(2*pi*1000*t);
x2 = sin(2*pi*3000*t);
x3 = sin(2*pi*5000*t); % Atenção: Esta frequência supera fs/2

%% 5) Soma das Senóides com Amplitudes Distintas
% Amplitudes: A1=1, A2=0.5, A3=0.25
sinal_soma = 1*x1 + 0.5*x2 + 0.25*x3;

figure;
subplot(3,1,1);
plot(t(1:200), sinal_soma(1:200)); % Plot de um trecho curto para ver a forma
title('Soma de 3 Senóides (1kHz, 3kHz, 5kHz)');
xlabel('Tempo (s)'); grid on;

%% 6) Soma com Onda Quadrada de 800Hz
x_quad = square(2*pi*800*t);
sinal_final = sinal_soma + x_quad;

subplot(3,1,2);
plot(t(1:200), sinal_final(1:200));
title('Sinal Anterior + Onda Quadrada (800Hz)');
xlabel('Tempo (s)'); grid on;

%% Visualização no Domínio da Frequência (Análise)
y = fft(sinal_final);
f = (0:length(n)-1)*fs/length(n);

subplot(3,1,3);
plot(f(1:length(n)/2), abs(y(1:length(n)/2)));
title('Espectro de Frequência do Sinal Final');
xlabel('Frequência (Hz)'); ylabel('Magnitude');
grid on;