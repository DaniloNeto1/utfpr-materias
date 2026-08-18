clear;
xn = [1 2 2 -1 1 1 0 0];
n  = 0:length(xn)-1;
N  = length(xn);

yn = zeros(1,N);
for i = 1:N
    if i-1 > 0, yn(i) = yn(i) + 0.6*xn(i-1); end
    if i-2 > 0, yn(i) = yn(i) + 0.36*xn(i-2); end
    if i-3 > 0, yn(i) = yn(i) + 0.216*xn(i-3); end
    yn(i) = yn(i) + xn(i);
end

% a) resposta impulsiva h[n] 
delta = [1 0 0 0 0 0 0 0];   % impulso unitário δ[n]

hn = zeros(1,N);
for i = 1:N
    if i-1 > 0, hn(i) = hn(i) + 0.6*delta(i-1); end
    if i-2 > 0, hn(i) = hn(i) + 0.36*delta(i-2); end
    if i-3 > 0, hn(i) = hn(i) + 0.216*delta(i-3); end
    hn(i) = hn(i) + delta(i);
end

disp('Resposta impulsiva h[n]:')
disp(hn)
% resultado esperado: [1.000, 0.600, 0.360, 0.216, 0, 0, 0, 0]

% b) convolução manual por superposição 
Lx  = length(xn);
Lh  = length(hn);
yn2 = zeros(1, Lx + Lh - 1);   % tamanho correto conforme enunciado

for i = 1:Lx
    yn2(i:i+Lh-1) = yn2(i:i+Lh-1) + xn(i)*hn;
end

disp(' n    y[n] eq.dif    y[n] conv')
for i = 1:N
    fprintf('n=%d     %7.3f        %7.3f\n', i-1, yn(i), yn2(i));
end

% c) plot comparativo 
n2 = 0:length(yn2)-1;

figure;
stem(n,  xn,  'b',   'LineWidth', 1.5, 'DisplayName', 'x[n]')
hold on
stem(n,  yn,  'r',   'LineWidth', 1.5, 'DisplayName', 'y[n] - eq. diferencas')
stem(n2, yn2, 'g--', 'LineWidth', 1.5, 'DisplayName', 'y[n] - convolucao')
hold off
grid on
legend show
xlabel('n')
ylabel('Amplitude')
title('Atividade 2 - Sinais x[n], y[n] eq.dif e y[n] convolucao')