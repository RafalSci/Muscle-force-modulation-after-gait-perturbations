clear
clc
% Ścieżka do pliku wejściowego (zmieniać dla każdej osoby)
excelFile = '....txt';
time_a = readcell(excelFile, Range = 'A:A');
time_a(1,:) = [];
time = cell2mat(time_a);
data_a = readcell(excelFile, Range = 'ET:FK');
% ===== UWAGA ===== teraz pierwsze 9 kolumn jest dla kończyny LEWEJ
data_a(1,:) = []; % Usunięcie pierwszego wiersza, bo są w nim nazwy składwych
data_b = cell2mat(data_a);

% Kolejność danych w pliku .mot
% R GRF 
columns_13to15 = data_b(:,13:15);
% R COP
columns_10to12 = data_b(:,10:12);
% L GRF
columns_4to6 = data_b(:,4:6);
% L COP
columns_1to3 = data_b(:,1:3);
% R Mom
columns_16to18 = data_b(:,16:18);
% L Mom
columns_7to9 = data_b(:,7:9);

data = [columns_13to15, columns_10to12, columns_4to6, columns_1to3, columns_16to18, columns_7to9];

% Dodaj czas jako pierwszą kolumnę
data_with_time = [time, data];

% Plik wyjściowy (podać ściezkę)
outputFile = '....mot';
fileID = fopen(outputFile, 'w');

% Zapisz nagłówek
fprintf(fileID, 'Zasuwik_10006_grf_mot.mot\n');
fprintf(fileID, 'version=1\n');
fprintf(fileID, 'nRows=%d\n', size(data, 1));
fprintf(fileID, 'nColumns=%d\n', size(data, 2) + 1); % +1 dla kolumny czasu
fprintf(fileID, 'inDegrees=yes\n');
fprintf(fileID, 'endheader\n');

% Zapisz nazwy kolumn zgodnie z wymaganiami OpenSim
varNames = {'time', 'ground_force_vx', 'ground_force_vy', 'ground_force_vz', ...
            'ground_force_px', 'ground_force_py', 'ground_force_pz', ...
            '1_ground_force_vx', '1_ground_force_vy', '1_ground_force_vz', ...
            '1_ground_force_px', '1_ground_force_py', '1_ground_force_pz', ...
            'ground_torque_x', 'ground_torque_y', 'ground_torque_z', ...
            '1_ground_torque_x', '1_ground_torque_y', '1_ground_torque_z'};
fprintf(fileID, '%s\t', varNames{:});
fprintf(fileID, '\n');

% Zapisz dane
formatSpec = ['%.6f\t', repmat('%.6f\t', 1, size(data, 2)), '\n'];
for i = 1:size(data_with_time, 1)
    fprintf(fileID, formatSpec, data_with_time(i, :));
end

% Zamknij plik
fclose(fileID);
