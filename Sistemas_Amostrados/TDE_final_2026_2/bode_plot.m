function bode_plot(filtro)
% function bode_plot(filtro)
%
% Imita função bodeplot() do Matlab

[mag, pha, w] = bode(filtro);
% retorna dados em mag (magnitude), pha (fase em rad), w (freq em rad/s)

% Convertendo frequência para Hz
f_hz = w / (2 * pi);

% Convertendo magnitude para dB (opcional, mas recomendado para Bode)
mag_db = 20 * log10(squeeze(mag));
% a função squeeze remove as dimensões singulares (dimensões com tamanho 1)
% de um array, retornando o resultado compactado. ⁠ Para compatibilidade com
% o MATLAB, a função garante que o objeto resultante tenha mínimo de duas
% dimensões, o que significa que vetores linha não são comprimidos em
% vetores coluna.
% Por exemplo:
% A = ones(3, 3, 1);  % Matriz 3x3x1
% B = squeeze(A);     % Resultado: Matriz 3x3
% size(B)             % Retorna: 3   3

% Convertendo fase de radianos para graus
% pha_deg = rad2deg(squeeze(pha));
pha_deg = squeeze(pha);

% Plotando
figure;
navy = [0.00, 0.50, 0.60];
navy = [0.25, 0.35, 0.60];

subplot(2,1,1);
semilogx(f_hz, mag_db, 'b-'); % 'Color', navy);
grid on;
ylabel('Magnitude [dB]');
title('Diagrama de Bode');

subplot(2,1,2);
semilogx(f_hz, pha_deg, 'b-'); % 'Color', navy);
grid on;
xlabel('Frequência [Hz]');
ylabel('Fase [graus]');

