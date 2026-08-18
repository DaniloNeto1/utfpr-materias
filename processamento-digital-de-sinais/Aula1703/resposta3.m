n = 0:63;
N = 8;
k_values = 0:9;

figure;
for k = k_values
    % Equação: y = exp(-j * 2 * pi * k * n / N)
    y = exp(-1i * 2 * pi * k * n / N);
    
    subplot(5, 2, k+1);
    stem(n, real(y)); % Plotando a parte real (cosseno)
    title(['k = ', num2str(k)]);
    grid on;
end