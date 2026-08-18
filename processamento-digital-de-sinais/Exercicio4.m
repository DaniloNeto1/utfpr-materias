clear;
% sim, é possível gerar o mesmo efeito de eco

% leitura do audio
[x, Fs] = audioread('grito.mp3');

% converter para mono
if size(x,2) == 2
    x = mean(x,2);
end

% parametros do eco
A = 0.6;
D = round(0.4*Fs);

% aplicar equacao de diferencas
y = zeros(length(x),1);

for n = 1:length(x)
    y(n) = x(n);
    
    if n > D
        y(n) = y(n) + A*y(n-D);
    end
end

% normalizar
y = y/max(abs(y));

% ouvir
sound(x,Fs)
pause(6)
sound(y,Fs)

% plot
figure
subplot(2,1,1)
plot(x)
title('x[n] - original')
grid on

subplot(2,1,2)
plot(y)
title('y[n] - com eco')
grid on