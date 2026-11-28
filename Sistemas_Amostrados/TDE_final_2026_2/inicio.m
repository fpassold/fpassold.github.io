% Atividade Integrativa
% testes

fs = 20000; % vamos "amostrar" os sinas à taxa de 20 KHz.
Ts = 1/fs;
t = 0:Ts:0.2-Ts;    % simulando até 0,2 segundos

% Compondo o sinal
x_60 = 0.30*sin(2*pi*60*t);
x_1K = 0.55*sin(2*pi*1000*t);
x_2K5 = 0.35*sin(2*pi*2500*t);

% Sinal composto
x = x_60 + x_1K + x_2K5;

% Diagrama Temporal
figure;
plot(t,x,'b-', t,x_60,'m--')
xlim([0.1 0.11])

% Espectro do Sinal
[f, X_mag, X_fase]=espectro(x, fs);


%% Funções transferência dos filtros

pkg load signal

% 1) Filtro Passa-Alta
disp('Filtro Passa-Alta:')
[num1,den1] = butter(3,2*pi*300,'high','s');

H1 = tf(num1,den1)

disp('Pólos em:')
pole(H1)

% Calculando ganhos e defasagens em certas frequencias
freqs = [60 1E3 2.5E3]; % em Hz
% transformando para rad/s
w = 2*pi*freqs;

s=1*j*w; % montando vetor complexo s na frequencia w
% calculando numerador de H(s) substituindo valores
num_aux = polyval(num1, s);
% calculando denominador de H(s) subtituindo valores
den_aux = polyval(den1, s);
% calculando magnitude
H1_aux = num_aux./den_aux;
ganho = abs(H1_aux);
fase = angle(H1_aux);
fase = rad2deg(fase);
ganho_dB = 20*log10(ganho);

disp('Ganhos do Filtro:')
[freqs' ganho' ganho_dB' fase']

