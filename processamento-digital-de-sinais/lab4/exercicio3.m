close all; clc;

% a) Carrega o MP3
[y, fs] = audioread('grito.mp3');

% b) Converte para mono (garante vetor linha para evitar erro de dimensão)
y_mono = mean(y, 2)';          % transpõe para linha: 1×N
N = length(y_mono);
t = (0:N-1)/fs;                % vetor linha

% c) Ruído senoidal em 1kHz
noise = 0.3 * max(abs(y_mono)) * sin(2*pi*1000*t);

% d) Soma
y_noisy = y_mono + noise;

% e) FFT
Y_noisy = fft(y_noisy);
freqs   = (0:N-1)*(fs/N);      % vetor linha

figure(4);
subplot(2,1,1);
plot(freqs(1:floor(N/2)), abs(Y_noisy(1:floor(N/2))));
xline(1000, 'r--', '1 kHz', 'LineWidth', 1.5);
xlabel('Frequência (Hz)'); ylabel('Magnitude');
title('FFT – Sinal com Ruído em 1kHz');
xlim([0 8000]); grid on;

% f) Zera 1kHz e reconstrói com IFFT
Y_filtered = Y_noisy;
idx     = abs(freqs - 1000)        < 5;
idx_sim = abs(freqs - (fs - 1000)) < 5;
Y_filtered(idx | idx_sim) = 0;
y_filtered = real(ifft(Y_filtered));

subplot(2,1,2);
Y_filt_mag = abs(fft(y_filtered));
plot(freqs(1:floor(N/2)), Y_filt_mag(1:floor(N/2)));
xlabel('Frequência (Hz)'); ylabel('Magnitude');
title('FFT – Após Zerar 1kHz e Reconstruir com IFFT');
xlim([0 8000]); grid on;

% g) Reproduz
disp('Reproduzindo áudio filtrado...');
sound(y_filtered, fs);