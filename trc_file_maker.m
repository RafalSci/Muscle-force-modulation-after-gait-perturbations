clear
clc
% Ścieżka do pliku wejściowego z pozycjami markerów (zmieniać dla każdej osoby)
excel_File1 = '....txt';
% Plik wejściowy z nazwami markerów (nie trzeba zmieniać)
excel_File2 = 'H:\OpenSim_Dodatkowe\MATLAB\Nazwy_markerow.xlsx';
data_a = readcell(excel_File1, Range = 'C:BY');
data_a(1,:) = []; % Usunięcie pierwszego wiersza, bo są w nim nazwy markerów
data = cell2mat(data_a);
markerNames = readcell(excel_File2);

% ====== Zapis w formacie .trc =====
% Plik wyjściowy (podać ścieżkę)
filename = '....trc';
frameRate = 100;
timeStep_a = readcell(excel_File1, Range = 'A:A');
timeStep_a(1,:) = [];
timeSteps = cell2mat(timeStep_a);

% Parametry
[nFrames, nCols] = size(data);
nMarkers = nCols / 3;

% Sprawdzenie poprawności danych
if mod(nCols, 3) ~= 0
    error('Liczba kolumn musi być wielokrotnością 3 (x, y, z dla każdego markera).');
end

% Otwieranie pliku do zapisu
fileID = fopen(filename, 'w');

% Zapis nagłówka
fprintf(fileID, 'PathFileType\t4\t(X/Y/Z)\t%s\n', filename);
fprintf(fileID, 'DataRate\tCameraRate\tNumFrames\tNumMarkers\tUnits\tOrigDataRate\tOrigDataStartFrame\tOrigNumFrames\n');
fprintf(fileID, '%d\t%d\t%d\t%d\t%s\t%d\t%d\t%d\n', frameRate, frameRate, nFrames, nMarkers, 'm', frameRate, 1, nFrames);

% Zapis nazw markerów
fprintf(fileID, 'Frame#\tTime\t');
for i = 1:nMarkers
    fprintf(fileID, '%s\t\t\t', markerNames{i});
end
fprintf(fileID, '\n');

fprintf(fileID, '\t\t');
for i = 1:nMarkers
    fprintf(fileID, 'X%d\tY%d\tZ%d\t', i, i, i);
end
fprintf(fileID, '\n');
    % Zapis danych
for frame = 1:nFrames
    fprintf(fileID, '%d\t%.5f\t', frame, timeSteps(frame));
    for marker = 1:nMarkers
        fprintf(fileID, '%.5f\t%.5f\t%.5f\t', data(frame, (marker-1)*3+1), data(frame, (marker-1)*3+2), data(frame, (marker-1)*3+3));
    end
    fprintf(fileID, '\n');
end

% Zamknięcie pliku
fclose(fileID);