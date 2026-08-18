%% Laboratorio 3 - Representacoes de Fourier por FFT
% PD46CP - Processamento Digital de Sinais
% Prof. Lucas Bernardo Zilch

clear all;

%% Definicoes

NA = 51;        % Define quantas amostras o sinal digital tera
FA = 500;       % Define a Frequencia de Amostragem
FSenoide = 20;  % Define a Frequencia da senoide da Atividade 1

%% Vetores Para Sinal Digital
n = 0:1:NA-1;       % Vetor que define os indices das amostras
t = n./FA;          % Vetor que indica o instante de tempo de cada amostra

% ------------------------------------------------------------------
% Atividade 1a) - Vetor f de frequencias para o eixo das abscissas da FFT
% Cada bin k da FFT corresponde a frequencia k * (FA/NA)
% Logo: f vai de 0 ate FA*(NA-1)/NA com passo FA/NA
f = (0:NA-1) * (FA/NA);   % Vetor de frequencias [Hz]
% ------------------------------------------------------------------

%% Atividade 1: Senoide de 20 Hz

t1 = 0:0.0001:NA/FA;           % Vetor de tempo continuo (resolucao alta)
Sinal1 = sin(2*pi*FSenoide*t1);        % Senoide "continua" no tempo
Sinal1Amostrado = sin(2*pi*FSenoide*t); % Sinal digital amostrado

figure(1)
subplot(2,1,1)
plot(t1, Sinal1, 'b')
hold on
stem(t, Sinal1Amostrado, 'r', 'filled')
hold off
title(sprintf('Senoide Amostrada - FSenoide = %d Hz | FA = %d Hz', FSenoide, FA));
xlabel('Tempo [s]');
ylabel('Tensao [v]');
xlim([0 NA/FA])
ylim([-1.3 1.3])
legend('Senoide continua', 'Amostras coletadas')
grid

subplot(2,1,2)
stem(f, abs(fft(Sinal1Amostrado)), 'filled')
title(sprintf('FFT da Senoide de %d Hz', FSenoide));
xlabel('Frequencia [Hz]');
ylabel('Modulo');
xlim([0 FA])
grid

% ------------------------------------------------------------------
% Atividade 1b) - Variacao para 100 Hz e 200 Hz
% Abaixo do limite de Nyquist (FA/2 = 250 Hz): representacao coerente,
% porem com menos amostras por ciclo.
% ------------------------------------------------------------------
figure(2)
freqs_b = [100, 200];
for i = 1:2
    Fs_b = freqs_b(i);
    Samostrado_b = sin(2*pi*Fs_b*t);
    subplot(2,2,i)
    t1b = 0:0.0001:NA/FA;
    plot(t1b, sin(2*pi*Fs_b*t1b), 'b'); hold on
    stem(t, Samostrado_b, 'r', 'filled'); hold off
    title(sprintf('Senoide %d Hz amostrada', Fs_b));
    xlabel('Tempo [s]'); ylabel('Tensao [v]');
    xlim([0 NA/FA]); ylim([-1.3 1.3]); grid

    subplot(2,2,i+2)
    stem(f, abs(fft(Samostrado_b)), 'filled')
    title(sprintf('FFT - %d Hz', Fs_b));
    xlabel('Frequencia [Hz]'); ylabel('Modulo');
    xlim([0 FA]); grid
end
sgtitle('Atividade 1b: 100 Hz e 200 Hz (abaixo de Nyquist)')

% ------------------------------------------------------------------
% Atividade 1c) - Variacao para 250 Hz (= FA/2, limite de Nyquist)
% A senoide e amostrada exatamente na frequencia de Nyquist.
% O FFT mostra componente em 250 Hz, mas pode haver ambiguidade pois
% cada ciclo tem apenas 2 amostras - o sinal fica no limite critico.
% ------------------------------------------------------------------
figure(3)
Fs_c = 250;
Samostrado_c = sin(2*pi*Fs_c*t);
t1c = 0:0.0001:NA/FA;
subplot(2,1,1)
plot(t1c, sin(2*pi*Fs_c*t1c), 'b'); hold on
stem(t, Samostrado_c, 'r', 'filled'); hold off
title(sprintf('Atividade 1c: Senoide %d Hz (= Nyquist = FA/2)', Fs_c));
xlabel('Tempo [s]'); ylabel('Tensao [v]');
xlim([0 NA/FA]); ylim([-1.3 1.3]); grid

subplot(2,1,2)
stem(f, abs(fft(Samostrado_c)), 'filled')
title(sprintf('FFT - %d Hz (limite de Nyquist)', Fs_c));
xlabel('Frequencia [Hz]'); ylabel('Modulo');
xlim([0 FA]); grid

% ------------------------------------------------------------------
% Atividade 1d) - Variacao para 300 Hz e 400 Hz (acima de Nyquist)
% Aliasing ocorre: a FFT mostra frequencias aliases
%   300 Hz -> alias = FA - 300 = 200 Hz
%   400 Hz -> alias = FA - 400 = 100 Hz
% ------------------------------------------------------------------
figure(4)
freqs_d = [300, 400];
for i = 1:2
    Fs_d = freqs_d(i);
    Samostrado_d = sin(2*pi*Fs_d*t);
    subplot(2,2,i)
    t1d = 0:0.0001:NA/FA;
    plot(t1d, sin(2*pi*Fs_d*t1d), 'b'); hold on
    stem(t, Samostrado_d, 'r', 'filled'); hold off
    title(sprintf('Senoide %d Hz (acima de Nyquist!)', Fs_d));
    xlabel('Tempo [s]'); ylabel('Tensao [v]');
    xlim([0 NA/FA]); ylim([-1.3 1.3]); grid

    subplot(2,2,i+2)
    stem(f, abs(fft(Samostrado_d)), 'filled')
    title(sprintf('FFT - %d Hz -> alias em %d Hz', Fs_d, FA-Fs_d));
    xlabel('Frequencia [Hz]'); ylabel('Modulo');
    xlim([0 FA]); grid
end
sgtitle('Atividade 1d: 300 Hz e 400 Hz (Aliasing!)')

% ==================================================================
%% Atividade 2: Espectro em Frequencia de uma Onda Quadrada
% ==================================================================

FA2  = 1000;  % Frequencia de amostragem
NA2  = 1000;  % Numero de amostras
FOQ  = 20;    % Frequencia da onda quadrada [Hz]

n2 = 0:1:NA2-1;
t2 = n2./FA2;
f2 = (0:NA2-1) * (FA2/NA2);   % Vetor de frequencias [Hz]

% ------------------------------------------------------------------
% Atividade 2a) - Onda quadrada entre -1 e 1, 20 Hz, FA=1000Hz, 1000 amostras
% ------------------------------------------------------------------
OndaQuadrada = square(2*pi*FOQ*t2);  % Funcao square() gera onda entre -1 e 1

% ------------------------------------------------------------------
% Atividade 2b) - FFT com modulo
% ------------------------------------------------------------------
FFT_OQ = abs(fft(OndaQuadrada));

% ------------------------------------------------------------------
% Atividade 2c) - Mesma figura: onda quadrada e espectro
% ------------------------------------------------------------------
figure(5)
subplot(2,1,1)
stem(t2, OndaQuadrada, 'filled')
title('Atividade 2: Onda Quadrada Amostrada (1000 amostras, FA=1000Hz)');
xlabel('Tempo [s]');
ylabel('Amplitude');
xlim([0 0.2])   % Mostrar apenas 4 ciclos para melhor visualizacao
ylim([-1.3 1.3])
grid

subplot(2,1,2)
stem(f2, FFT_OQ, 'filled')
title('FFT da Onda Quadrada (1000 amostras)');
xlabel('Frequencia [Hz]');
ylabel('Modulo');
xlim([0 FA2/2])  % Mostrar apenas ate Nyquist
grid

% ------------------------------------------------------------------
% Atividade 2e) - Mudar para 51 amostras
% ------------------------------------------------------------------
NA2_51 = 51;
n2_51  = 0:1:NA2_51-1;
t2_51  = n2_51./FA2;
f2_51  = (0:NA2_51-1) * (FA2/NA2_51);

OndaQuadrada51 = square(2*pi*FOQ*t2_51);
FFT_OQ51 = abs(fft(OndaQuadrada51));

figure(6)
subplot(2,1,1)
stem(t2_51, OndaQuadrada51, 'filled')
title('Atividade 2e: Onda Quadrada (51 amostras, FA=1000Hz)');
xlabel('Tempo [s]');
ylabel('Amplitude');
ylim([-1.3 1.3])
grid

subplot(2,1,2)
stem(f2_51, FFT_OQ51, 'filled')
title('FFT da Onda Quadrada (51 amostras)');
xlabel('Frequencia [Hz]');
ylabel('Modulo');
xlim([0 FA2/2])
grid
