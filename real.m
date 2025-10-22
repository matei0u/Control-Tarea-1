% === GRAFICAR DATOS DE TANQUES DESDE ARCHIVO .TXT ===
% Asegúrate de tener el archivo en la misma carpeta que este script.

clc; clear; close all;

% --- Nombre del archivo ---
filename = '1.txt';   % Cambia el nombre según tu archivo

% --- Cargar datos ---
data = readmatrix(filename);      % Lee todas las columnas numéricas

% --- Extraer columnas ---
t = data(:,1) / 10;             % Tiempo (ms → s)
h1_real = data(:,2);              % Altura real tanque 1
h1_ref  = data(:,3);              % Setpoint tanque 1
h2_real = data(:,4);              % Altura real tanque 2
h2_ref  = data(:,5);              % Setpoint tanque 2

% --- Graficar Tanque 1 ---
figure;
plot(t, h1_real, 'b', 'LineWidth', 1.5); hold on;
plot(t, h1_ref, 'r--', 'LineWidth', 1.5);
grid on;
xlabel('Tiempo [s]');
ylabel('Altura [m]');
title('Comportamiento del Tanque 1');
legend('Altura Real', 'Referencia', 'Location', 'best');

% --- Graficar Tanque 2 ---
figure;
plot(t, h2_real, 'g', 'LineWidth', 1.5); hold on;
plot(t, h2_ref, 'm--', 'LineWidth', 1.5);
grid on;
xlabel('Tiempo [s]');
ylabel('Altura [m]');
title('Comportamiento del Tanque 2');
legend('Altura Real', 'Referencia', 'Location', 'best');

% --- (Opcional) Graficar ambos tanques juntos ---
figure;
subplot(2,1,1);
plot(t, h1_real, 'b', t, h1_ref, 'r--', 'LineWidth', 1.3);
ylabel('Altura [m]');
title('Tanque 1');
legend('Real', 'Referencia'); grid on;

subplot(2,1,2);
plot(t, h2_real, 'g', t, h2_ref, 'm--', 'LineWidth', 1.3);
xlabel('Tiempo [s]');
ylabel('Altura [m]');
title('Tanque 2');
legend('Real', 'Referencia'); grid on;
