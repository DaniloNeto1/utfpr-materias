% a) 
% n =   0    1    2    3    4    5    6    7
xn  = [ 1,   2,   2,  -1,   1,   1,   0,   0 ];
n   = 0 : length(xn) - 1;

% b)
N  = length(xn);
yn = zeros(1, N);

for i = 1 : N
    x0 = xn(i);
    x1 = 0; x2 = 0; x3 = 0;
    if i >= 2, x1 = xn(i-1); end
    if i >= 3, x2 = xn(i-2); end
    if i >= 4, x3 = xn(i-3); end
    yn(i) = x0 + 0.6*x1 + 0.36*x2 + 0.216*x3;
end

% exibir tabela no Command Window
fprintf('\nn  |  x[n]   |  y[n]\n');
fprintf('---|---------|--------\n');
for i = 1 : N
    fprintf('n=%d |  %6.3f  |  %7.3f\n', n(i), xn(i), yn(i));
end

% c) 


figure;

% Stem de x[n]
stem(n, xn, 'b-o', 'LineWidth', 1.8, 'MarkerSize', 8, ...
    'MarkerFaceColor', 'b', 'DisplayName', 'x[n]');

hold on;

% stem de y[n]
stem(n + 0.15, yn, 'r--s', 'LineWidth', 1.8, 'MarkerSize', 8, ...
    'MarkerFaceColor', 'r', 'DisplayName', 'y[n]');

hold off;

xlabel('n',         'FontSize', 13);
ylabel('Amplitude', 'FontSize', 13);
title('Sinais x[n] e y[n]', 'FontSize', 15);
legend('show', 'FontSize', 12);
grid on;
xlim([-0.5, N - 0.5]);
xticks(n);