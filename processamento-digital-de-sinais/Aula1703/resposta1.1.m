clear all; close all;
n = 0:2047;
fs = 8000;
t = n/fs;

% 1. Onda Quadrada (100Hz)
x_quad = square(2*pi*100*t);

% 2. Dente de Serra (100Hz)
x_serra = sawtooth(2*pi*100*t);

% 3. Chirp (0 a 3kHz em 0.26s)
x_chirp = chirp(t, 0, 0.26, 3000);

% Cálculo da FFT (exemplo para a Quadrada)
y = fft(x_quad);
f = (0:length(n)-1)*fs/length(n); % Eixo de frequência em Hz

% Plotagem
subplot(2,1,1); plot(t, x_quad); title('Onda Quadrada - Tempo'); xlim([0 0.05]);
subplot(2,1,2); plot(f, abs(y)); title('Espectro de Magnitude'); xlabel('Hz');
xlim([0 fs/2]); % Foco na banda de Nyquist