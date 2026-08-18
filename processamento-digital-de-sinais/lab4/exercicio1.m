clear all; close all; clc;

NA = 32;
n = 0:NA-1;
x = cos(0.2*pi*n) + 0.5*sin(0.4*pi*n);

omega = -pi:0.001:pi;
X = zeros(size(omega));
for i = 1:length(omega)
    X(i) = sum(x .* exp(-1j*omega(i)*n));
end

figure(1);
subplot(2,1,1);
stem(n, x);
xlabel('n [amostras]'); ylabel('Amplitude');
title('Sinal x[n]'); grid on;

subplot(2,1,2);
plot(omega, abs(X));
xlabel('Frequência \Omega (rad/amostra)'); ylabel('|X(e^{j\Omega})|');
title('DTFT de x[n] – Módulo'); grid on;
xticks([-pi -pi/2 0 pi/2 pi]);
xticklabels({'-\pi','-\pi/2','0','\pi/2','\pi'});