clear;
% ler audio
[x, Fs] = audioread('grito.mp3');

% converter para mono se stereo
if size(x,2) == 2
    x = mean(x,2);
end

% b) resposta impulsiva com 5 ecos
alpha = 0.6;
D = round(0.4*Fs);

h = zeros(5*D+1,1);
for k = 0:5
    h(k*D+1) = alpha^k;
end

% c) convolucao manual (atividade 2)
Ny = length(x) + length(h) - 1;
y = zeros(Ny,1);

for i = 1:length(x)
    y(i:i+length(h)-1) = y(i:i+length(h)-1) + x(i)*h;
end

% normalizar
y = y/max(abs(y));

% plots
figure
subplot(3,1,1)
stem(h)
title('h[n]')
grid on

subplot(3,1,2)
plot(x)
title('x[n]')
grid on

subplot(3,1,3)
plot(y)
title('y[n]')
grid on

% ouvir
sound(x,Fs)
pause(6)
sound(y,Fs)