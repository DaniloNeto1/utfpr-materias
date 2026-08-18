close all; clc;

NA = 32;
n  = 0:NA-1;
x  = cos(0.2*pi*n) + 0.5*sin(0.4*pi*n);

% DTFT (igual à atividade 1)
omega = -pi:0.001:pi;
X = zeros(size(omega));
for i = 1:length(omega)
    X(i) = sum(x .* exp(-1j*omega(i)*n));
end

% --- 2b: DTFT + FFT sobrepostos ---
X_fft    = fft(x);
omega_fft = 2*pi*(0:length(x)-1)/length(x);

figure(2);
plot(omega, abs(X), 'b-', 'LineWidth', 1.5, 'DisplayName', 'DTFT');
hold on;
stem(omega_fft, abs(X_fft), 'r--', 'DisplayName', 'FFT (NA=32)');
xlabel('Frequência \Omega (rad/amostra)'); ylabel('Módulo');
title('Atividade 2b – Comparação DTFT vs FFT (NA=32)');
legend; grid on;
xticks([0 pi/2 pi 3*pi/2 2*pi]);
xticklabels({'0','\pi/2','\pi','3\pi/2','2\pi'});

% --- 2c: NA=128 ---
NA2   = 128;
n2    = 0:NA2-1;
x2    = zeros(1, NA2);
x2(1:32) = cos(0.2*pi*n2(1:32)) + 0.5*sin(0.4*pi*n2(1:32));

X2_fft    = fft(x2);
omega_fft2 = 2*pi*(0:NA2-1)/NA2;

figure(3);
plot(omega, abs(X), 'b-', 'LineWidth', 1.5, 'DisplayName', 'DTFT (inalterada)');
hold on;
stem(omega_fft2, abs(X2_fft), 'g--', 'DisplayName', 'FFT (NA=128)');
xlabel('Frequência \Omega (rad/amostra)'); ylabel('Módulo');
title('Atividade 2c – DTFT vs FFT (NA=128)');
legend; grid on;
xticks([0 pi/2 pi 3*pi/2 2*pi]);
xticklabels({'0','\pi/2','\pi','3\pi/2','2\pi'});