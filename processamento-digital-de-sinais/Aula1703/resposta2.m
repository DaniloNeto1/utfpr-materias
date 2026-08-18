n = 0:35;
k_values = 0:5;
figure;

for k = k_values
    Omega_k = 2 * pi * k / 4;
    x = cos(Omega_k * n);
    
    subplot(3, 2, k+1);
    stem(n, x); % stem é melhor para tempo discreto
    title(['k = ', num2str(k), ' | \Omega_k = ', num2str(Omega_k/pi), '\pi']);
    grid on;
end