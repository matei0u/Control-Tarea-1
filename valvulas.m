% === GRAFICAR APERTURAS DE VÁLVULAS DESDE ARCHIVO .TXT ===
clc; clear; close all;

% --- Nombre del archivo ---
filename = 'pid_valvulas.txt';   % Cambia el nombre según tu archivo

% --- Cargar datos ---
data = readmatrix(filename);

% --- Extraer columnas ---
t = data(:,1) / 10;     % Tiempo en segundos
u1 = data(:,2);           % Apertura válvula 1 (0 a 1)
u2 = data(:,3);           % Apertura válvula 2 (0 a 1)
u3 = data(:,4);           % Apertura válvula 3 (0 a 1)

% --- Graficar aperturas ---
figure;
plot(t, u1, 'r', 'LineWidth', 1.5); hold on;
plot(t, u2, 'b', 'LineWidth', 1.5);
plot(t, u3, 'g', 'LineWidth', 1.5);
grid on;

xlabel('Tiempo [s]');
ylabel('Apertura de válvula [0–1]');
title('Evolución de la apertura de las válvulas de control');
legend('Válvula 1', 'Válvula 2', 'Válvula 3', 'Location', 'best');

% --- Límites del eje Y ---
ylim([0 1.1]);
