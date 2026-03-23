%% TP3 - ANALYSE DE SIGNAUX SONAR
% Objectif: Analyser les signaux sonar pour déterminer:
% - Les caractéristiques temporelles et fréquentielles
% - La distance émetteur-cible
% - La vitesse et le sens de déplacement de la cible

clear; close all; clc;

% Constantes physiques
c_eau = 1500; % Vitesse du son dans l'eau (m/s)

%% PARTIE 1 : ANALYSE DU FICHIER 'sonar_1.wav'

fprintf('\n========================================\n');
fprintf('ANALYSE DU FICHIER: sonar_1.wav\n');
fprintf('========================================\n');

% 1.1 - CHARGEMENT ET PREPARATION DES DONNEES
[x, Fs] = audioread('sonar_1.wav');

% Informations sur le signal
Ts = 1/Fs;                  % Période d'échantillonnage (s)
Nbx = length(x);            % Nombre d'échantillons
Dureex = Nbx * Ts;          % Durée totale (s)
tex = 0:Ts:Dureex-Ts;       % Vecteur temps (s)

fprintf('\n--- Caractéristiques du signal ---\n');
fprintf('Fréquence d''échantillonnage: %.0f Hz\n', Fs);
fprintf('Nombre d''échantillons: %d\n', Nbx);
fprintf('Durée totale: %.4f s\n', Dureex);
fprintf('Type de signal: Stéréophonique (%d voies)\n', size(x,2));

% Extraction des voies et création du signal mono
xgauche = x(:,1);
xdroite = x(:,2);
xmono = 0.5 * (xgauche + xdroite);

% 1.2 - IDENTIFICATION ET EXTRACTION DE L'EMISSION ET DE L'ECHO
% Définition manuelle des indices après analyse visuelle des graphiques
% Ces valeurs sont identifiées en observant le graphique "1. Signal Complet"
% et en repérant les transitions entre émission et écho

fprintf('\n--- Extraction de l''émission et de l''écho ---\n');
fprintf('Mode: Indices définis manuellement (analyse visuelle)\n');

% INDICES DEFINIS MANUELLEMENT
% Comment déterminer ces valeurs:
% 1. Consulter l'onglet "1. Signal Complet" (graphique en indices)
% 2. Repérer visuellement où l'émission se termine
% 3. Repérer visuellement où l'écho commence
% 4. Noter les numéros d'échantillons correspondants
%
% Valeurs pour sonar_1.wav:
debut_signal = 1;           % Le signal émis commence au premier échantillon
fin_emission = 86190;       % L'émission se termine à l'échantillon 86190 (observé sur le graphique)
debut_echo = 86191;         % L'écho commence à l'échantillon 86191 (juste après l'émission)
fin_echo = Nbx;          % L'écho se termine à l'échantillon 172380 (observé sur le graphique)

% Extraction des sous-signaux
emission = xmono(debut_signal:fin_emission);
echo = xmono(debut_echo:fin_echo);
t_emission = tex(debut_signal:fin_emission);
t_echo = tex(debut_echo:fin_echo);
idx_emission = debut_signal:fin_emission;
idx_echo = debut_echo:fin_echo;

duree_emission = length(emission) * Ts;
duree_echo = length(echo) * Ts;
delai = (debut_echo - debut_signal) * Ts; % Temps entre début émission et début écho

fprintf('\n*** INDICES D''ECHANTILLONS DEFINIS MANUELLEMENT ***\n');
fprintf('Début émission: échantillon %d\n', debut_signal);
fprintf('Fin émission: échantillon %d\n', fin_emission);
fprintf('Début écho: échantillon %d\n', debut_echo);
fprintf('Fin écho: échantillon %d\n', fin_echo);
fprintf('\n*** CORRESPONDANCE EN TEMPS ***\n');
fprintf('Début émission: t = %.4f s\n', tex(debut_signal));
fprintf('Fin émission: t = %.4f s\n', tex(fin_emission));
fprintf('Durée émission: %.4f s (%d échantillons)\n', duree_emission, length(emission));
fprintf('Début écho: t = %.4f s\n', tex(debut_echo));
fprintf('Fin écho: t = %.4f s\n', tex(fin_echo));
fprintf('Durée écho: %.4f s (%d échantillons)\n', duree_echo, length(echo));
fprintf('Délai émission-écho: %.4f s (%d échantillons)\n', delai, debut_echo - debut_signal);

% 1.3 - CREATION DE LA FENETRE PRINCIPALE AVEC ONGLETS
fig_sonar1 = figure('Name', 'Analyse Sonar - sonar_1.wav', 'Position', [50 50 1400 900]);
tabgroup_sonar1 = uitabgroup(fig_sonar1);

% Onglet 1: Détection Zones
tab1 = uitab(tabgroup_sonar1, 'Title', '1. Détection Zones');
ax1 = axes('Parent', tab1);
plot(ax1, xmono, 'b', 'LineWidth', 1);
hold(ax1, 'on');
% Marqueurs pour l'émission (rouge)
plot(ax1, [debut_signal debut_signal], [min(xmono) max(xmono)], 'r--', 'LineWidth', 2);
plot(ax1, [fin_emission fin_emission], [min(xmono) max(xmono)], 'r--', 'LineWidth', 2);
% Marqueurs pour l'écho (vert)
plot(ax1, [debut_echo debut_echo], [min(xmono) max(xmono)], 'g--', 'LineWidth', 2);
plot(ax1, [fin_echo fin_echo], [min(xmono) max(xmono)], 'g--', 'LineWidth', 2);
hold(ax1, 'off');
xlabel(ax1, 'Numéro d''échantillon');
ylabel(ax1, 'Amplitude');
title(ax1, 'Signal complet avec marqueurs de détection (Rouge = Émission, Vert = Écho)');
grid(ax1, 'on');
legend(ax1, 'Signal', sprintf('Début émission (%d)', debut_signal), ...
       sprintf('Fin émission (%d)', fin_emission), ...
       sprintf('Début écho (%d)', debut_echo), ...
       sprintf('Fin écho (%d)', fin_echo), 'Location', 'best');
xlim(ax1, [1 Nbx]);

% Onglet 2: Signaux Temporels
tab2 = uitab(tabgroup_sonar1, 'Title', '2. Signaux Temporels');

ax2_1 = subplot(2,1,1, 'Parent', tab2);
plot(ax2_1, t_emission, emission, 'r', 'LineWidth', 1.5);
xlabel(ax2_1, 'Temps (s)');
ylabel(ax2_1, 'Amplitude');
title(ax2_1, 'Signal Émetteur - En secondes');
grid(ax2_1, 'on');

ax2_2 = subplot(2,1,2, 'Parent', tab2);
plot(ax2_2, t_echo, echo, 'g', 'LineWidth', 1.5);
xlabel(ax2_2, 'Temps (s)');
ylabel(ax2_2, 'Amplitude');
title(ax2_2, 'Signal Écho - En secondes');
grid(ax2_2, 'on');

% Onglet 3: Analyse fréquentielle (FFT)
fprintf('\n--- Analyse fréquentielle (FFT) ---\n');

% FFT de l'émission (sans partie symétrique)
Nfft = 2^nextpow2(length(emission)); % Puissance de 2 pour efficacité
emission_fft = fft(emission, Nfft);
freq_emission = (0:Nfft-1) * (Fs/Nfft);
emission_fft_abs = abs(emission_fft);

% FFT de l'écho
Nfft_echo = 2^nextpow2(length(echo));
echo_fft = fft(echo, Nfft_echo);
freq_echo = (0:Nfft_echo-1) * (Fs/Nfft_echo);
echo_fft_abs = abs(echo_fft);

% Détection de la fréquence dominante (émission)
[~, idx_max_emission] = max(emission_fft_abs(1:floor(Nfft/2)));
freq_dominante_emission = freq_emission(idx_max_emission);

[~, idx_max_echo] = max(echo_fft_abs(1:floor(Nfft_echo/2)));
freq_dominante_echo = freq_echo(idx_max_echo);

fprintf('Fréquence dominante de l''émission: %.2f Hz\n', freq_dominante_emission);
fprintf('Fréquence dominante de l''écho: %.2f Hz\n', freq_dominante_echo);

% Onglet 3: Analyse fréquentielle (FFT) - Uniquement partie positive du spectre
tab3 = uitab(tabgroup_sonar1, 'Title', '3. Analyse FFT');

ax3_1 = subplot(2,1,1, 'Parent', tab3);
plot(ax3_1, freq_emission(1:floor(Nfft/2)), emission_fft_abs(1:floor(Nfft/2)), 'r', 'LineWidth', 1.5);
xlabel(ax3_1, 'Fréquence (Hz)');
ylabel(ax3_1, 'Magnitude');
title(ax3_1, 'Spectre de Fréquence - Signal Émetteur (Hz)');
grid(ax3_1, 'on');
xlim(ax3_1, [0 5000]); % Limiter à 5 kHz pour visibilité

ax3_2 = subplot(2,1,2, 'Parent', tab3);
plot(ax3_2, freq_echo(1:floor(Nfft_echo/2)), echo_fft_abs(1:floor(Nfft_echo/2)), 'g', 'LineWidth', 1.5);
xlabel(ax3_2, 'Fréquence (Hz)');
ylabel(ax3_2, 'Magnitude');
title(ax3_2, 'Spectre de Fréquence - Signal Écho (Hz)');
grid(ax3_2, 'on');
xlim(ax3_2, [0 5000]);

% 1.6 - CALCUL DE LA DISTANCE
fprintf('\n--- Calcul de la distance ---\n');
% Le signal fait un aller-retour: distance = (c * delai) / 2
distance = (c_eau * delai) / 2;
fprintf('Délai aller-retour: %.6f s\n', delai);
fprintf('Distance émetteur-cible: %.2f m\n', distance);

% 1.7 - DETECTION DE LA VITESSE (EFFET DOPPLER)
fprintf('\n--- Détection de mouvement (Effet Doppler) ---\n');
delta_freq = freq_dominante_echo - freq_dominante_emission;
fprintf('Différence de fréquence (Δf): %.2f Hz\n', delta_freq);

if abs(delta_freq) > 1 % Seuil de détection (1 Hz)
    % Formule Doppler: Δf/f = 2v/c (pour un objet en mouvement)
    % v = (Δf * c) / (2 * f)
    vitesse = (delta_freq * c_eau) / (2 * freq_dominante_emission);
    fprintf('Vitesse estimée de la cible: %.2f m/s\n', abs(vitesse));
    
    if vitesse > 0
        fprintf('Direction: La cible s''approche de l''émetteur\n');
    else
        fprintf('Direction: La cible s''éloigne de l''émetteur\n');
    end
else
    fprintf('Aucun mouvement significatif détecté (cible stationnaire)\n');
    vitesse = 0;
end

%% PARTIE 2 : ANALYSE DU FICHIER 'sonar_2.wav'

fprintf('\n\n========================================\n');
fprintf('ANALYSE DU FICHIER: sonar_2.wav\n');
fprintf('========================================\n');

% Vérifier si le fichier existe
if exist('sonar_2.wav', 'file')
    % 2.1 - CHARGEMENT ET PREPARATION DES DONNEES
    [x2, Fs2] = audioread('sonar_2.wav');
    
    % Informations sur le signal
    Ts2 = 1/Fs2;
    Nbx2 = length(x2);
    Dureex2 = Nbx2 * Ts2;
    tex2 = 0:Ts2:Dureex2-Ts2;
    
    fprintf('\n--- Caractéristiques du signal ---\n');
    fprintf('Fréquence d''échantillonnage: %.0f Hz\n', Fs2);
    fprintf('Nombre d''échantillons: %d\n', Nbx2);
    fprintf('Durée totale: %.4f s\n', Dureex2);
    
    % Création du signal mono
    if size(x2,2) == 2
        xgauche2 = x2(:,1);
        xdroite2 = x2(:,2);
        xmono2 = 0.5 * (xgauche2 + xdroite2);
    else
        xmono2 = x2;
    end
    
    % 2.2 - IDENTIFICATION ET EXTRACTION DE L'EMISSION ET DE L'ECHO
    % Définition manuelle des indices après analyse visuelle des graphiques
    % Ces valeurs sont identifiées en observant le graphique "1. Signal Complet"
    % et en repérant les transitions entre émission et écho
    
    fprintf('\n--- Extraction de l''émission et de l''écho ---\n');
    fprintf('Mode: Indices définis manuellement (analyse visuelle)\n');
    
    % INDICES DEFINIS MANUELLEMENT
    % Comment déterminer ces valeurs:
    % 1. Consulter l'onglet "1. Signal Complet" (graphique en indices)
    % 2. Repérer visuellement où l'émission se termine
    % 3. Repérer visuellement où l'écho commence
    % 4. Noter les numéros d'échantillons correspondants
    %
    % Valeurs pour sonar_2.wav (À AJUSTER après analyse du graphique):
    debut_signal2 = 1;           % Le signal émis commence au premier échantillon
    fin_emission2 = 86190;       % Fin de l'émission (À AJUSTER selon le graphique)
    debut_echo2 = 86191;         % Début de l'écho (À AJUSTER selon le graphique)
    fin_echo2 = Nbx2;           % Fin de l'écho (À AJUSTER selon le graphique)
    
    % Extraction des sous-signaux
    emission2 = xmono2(debut_signal2:fin_emission2);
    echo2 = xmono2(debut_echo2:fin_echo2);
    t_emission2 = tex2(debut_signal2:fin_emission2);
    t_echo2 = tex2(debut_echo2:fin_echo2);
    idx_emission2 = debut_signal2:fin_emission2;
    idx_echo2 = debut_echo2:fin_echo2;
    
    duree_emission2 = length(emission2) * Ts2;
    duree_echo2 = length(echo2) * Ts2;
    delai2 = (debut_echo2 - debut_signal2) * Ts2;
    
    fprintf('\n*** INDICES D''ECHANTILLONS DEFINIS MANUELLEMENT ***\n');
    fprintf('Début émission: échantillon %d\n', debut_signal2);
    fprintf('Fin émission: échantillon %d\n', fin_emission2);
    fprintf('Début écho: échantillon %d\n', debut_echo2);
    fprintf('Fin écho: échantillon %d\n', fin_echo2);
    fprintf('\n*** CORRESPONDANCE EN TEMPS ***\n');
    fprintf('Début émission: t = %.4f s\n', tex2(debut_signal2));
    fprintf('Fin émission: t = %.4f s\n', tex2(fin_emission2));
    fprintf('Durée émission: %.4f s (%d échantillons)\n', duree_emission2, length(emission2));
    fprintf('Début écho: t = %.4f s\n', tex2(debut_echo2));
    fprintf('Fin écho: t = %.4f s\n', tex2(fin_echo2));
    fprintf('Durée écho: %.4f s (%d échantillons)\n', duree_echo2, length(echo2));
    fprintf('Délai émission-écho: %.4f s (%d échantillons)\n', delai2, debut_echo2 - debut_signal2);
    
    % 2.3 - CREATION DE LA FENETRE PRINCIPALE AVEC ONGLETS
    fig_sonar2 = figure('Name', 'Analyse Sonar - sonar_2.wav', 'Position', [100 50 1400 900]);
    tabgroup_sonar2 = uitabgroup(fig_sonar2);
    
    % Onglet 1: Détection Zones
    tab2_1 = uitab(tabgroup_sonar2, 'Title', '1. Détection Zones');
    ax2_1 = axes('Parent', tab2_1);
    plot(ax2_1, xmono2, 'b', 'LineWidth', 1);
    hold(ax2_1, 'on');
    plot(ax2_1, [debut_signal2 debut_signal2], [min(xmono2) max(xmono2)], 'r--', 'LineWidth', 2);
    plot(ax2_1, [fin_emission2 fin_emission2], [min(xmono2) max(xmono2)], 'r--', 'LineWidth', 2);
    plot(ax2_1, [debut_echo2 debut_echo2], [min(xmono2) max(xmono2)], 'g--', 'LineWidth', 2);
    plot(ax2_1, [fin_echo2 fin_echo2], [min(xmono2) max(xmono2)], 'g--', 'LineWidth', 2);
    hold(ax2_1, 'off');
    xlabel(ax2_1, 'Numéro d''échantillon');
    ylabel(ax2_1, 'Amplitude');
    title(ax2_1, 'Signal complet avec marqueurs de détection (Rouge = Émission, Vert = Écho)');
    grid(ax2_1, 'on');
    legend(ax2_1, 'Signal', sprintf('Début émission (%d)', debut_signal2), ...
           sprintf('Fin émission (%d)', fin_emission2), ...
           sprintf('Début écho (%d)', debut_echo2), ...
           sprintf('Fin écho (%d)', fin_echo2), 'Location', 'best');
    xlim(ax2_1, [1 Nbx2]);
    
    % Onglet 2: Signaux Temporels
    tab2_2 = uitab(tabgroup_sonar2, 'Title', '2. Signaux Temporels');
    
    ax2_2_1 = subplot(2,1,1, 'Parent', tab2_2);
    plot(ax2_2_1, t_emission2, emission2, 'r', 'LineWidth', 1.5);
    xlabel(ax2_2_1, 'Temps (s)');
    ylabel(ax2_2_1, 'Amplitude');
    title(ax2_2_1, 'Signal Émetteur - En secondes');
    grid(ax2_2_1, 'on');
    
    ax2_2_2 = subplot(2,1,2, 'Parent', tab2_2);
    plot(ax2_2_2, t_echo2, echo2, 'g', 'LineWidth', 1.5);
    xlabel(ax2_2_2, 'Temps (s)');
    ylabel(ax2_2_2, 'Amplitude');
    title(ax2_2_2, 'Signal Écho - En secondes');
    grid(ax2_2_2, 'on');
    
    % Onglet 3: Analyse fréquentielle (FFT)
    fprintf('\n--- Analyse fréquentielle (FFT) ---\n');
    
    Nfft2 = 2^nextpow2(length(emission2));
    emission2_fft = fft(emission2, Nfft2);
    freq_emission2 = (0:Nfft2-1) * (Fs2/Nfft2);
    emission2_fft_abs = abs(emission2_fft);
    
    Nfft2_echo = 2^nextpow2(length(echo2));
    echo2_fft = fft(echo2, Nfft2_echo);
    freq_echo2 = (0:Nfft2_echo-1) * (Fs2/Nfft2_echo);
    echo2_fft_abs = abs(echo2_fft);
    
    [~, idx_max_emission2] = max(emission2_fft_abs(1:floor(Nfft2/2)));
    freq_dominante_emission2 = freq_emission2(idx_max_emission2);
    
    [~, idx_max_echo2] = max(echo2_fft_abs(1:floor(Nfft2_echo/2)));
    freq_dominante_echo2 = freq_echo2(idx_max_echo2);
    
    fprintf('Fréquence dominante de l''émission: %.2f Hz\n', freq_dominante_emission2);
    fprintf('Fréquence dominante de l''écho: %.2f Hz\n', freq_dominante_echo2);
    
    % Onglet 3: Analyse fréquentielle (FFT) - Uniquement partie positive du spectre
    tab2_3 = uitab(tabgroup_sonar2, 'Title', '3. Analyse FFT');
    
    ax2_3_1 = subplot(2,1,1, 'Parent', tab2_3);
    plot(ax2_3_1, freq_emission2(1:floor(Nfft2/2)), emission2_fft_abs(1:floor(Nfft2/2)), 'r', 'LineWidth', 1.5);
    xlabel(ax2_3_1, 'Fréquence (Hz)');
    ylabel(ax2_3_1, 'Magnitude');
    title(ax2_3_1, 'Spectre de Fréquence - Signal Émetteur (Hz)');
    grid(ax2_3_1, 'on');
    xlim(ax2_3_1, [0 5000]);
    
    ax2_3_2 = subplot(2,1,2, 'Parent', tab2_3);
    plot(ax2_3_2, freq_echo2(1:floor(Nfft2_echo/2)), echo2_fft_abs(1:floor(Nfft2_echo/2)), 'g', 'LineWidth', 1.5);
    xlabel(ax2_3_2, 'Fréquence (Hz)');
    ylabel(ax2_3_2, 'Magnitude');
    title(ax2_3_2, 'Spectre de Fréquence - Signal Écho (Hz)');
    grid(ax2_3_2, 'on');
    xlim(ax2_3_2, [0 5000]);
    
    % 2.4 - CALCUL DE LA DISTANCE
    fprintf('\n--- Calcul de la distance ---\n');
    distance2 = (c_eau * delai2) / 2;
    fprintf('Délai aller-retour: %.6f s\n', delai2);
    fprintf('Distance émetteur-cible: %.2f m\n', distance2);
    
    % 2.7 - DETECTION DE LA VITESSE
    fprintf('\n--- Détection de mouvement (Effet Doppler) ---\n');
    delta_freq2 = freq_dominante_echo2 - freq_dominante_emission2;
    fprintf('Différence de fréquence (Δf): %.2f Hz\n', delta_freq2);
    
    if abs(delta_freq2) > 1
        vitesse2 = (delta_freq2 * c_eau) / (2 * freq_dominante_emission2);
        fprintf('Vitesse estimée de la cible: %.2f m/s\n', abs(vitesse2));
        
        if vitesse2 > 0
            fprintf('Direction: La cible s''approche de l''émetteur\n');
        else
            fprintf('Direction: La cible s''éloigne de l''émetteur\n');
        end
    else
        fprintf('Aucun mouvement significatif détecté (cible stationnaire)\n');
        vitesse2 = 0;
    end
    
else
    fprintf('Le fichier sonar_2.wav n''existe pas dans le répertoire.\n');
end

%% RESUME DES RESULTATS

fprintf('\n\n========================================\n');
fprintf('RÉSUMÉ DES RÉSULTATS\n');
fprintf('========================================\n');

fprintf('\nFichier: sonar_1.wav\n');
fprintf('  - Distance: %.2f m\n', distance);
if abs(delta_freq) > 1
    fprintf('  - Vitesse: %.2f m/s\n', abs(vitesse));
    if vitesse > 0
        fprintf('  - Direction: Approche\n');
    else
        fprintf('  - Direction: Éloignement\n');
    end
else
    fprintf('  - Cible stationnaire\n');
end

if exist('sonar_2.wav', 'file')
    fprintf('\nFichier: sonar_2.wav\n');
    fprintf('  - Distance: %.2f m\n', distance2);
    if abs(delta_freq2) > 1
        fprintf('  - Vitesse: %.2f m/s\n', abs(vitesse2));
        if vitesse2 > 0
            fprintf('  - Direction: Approche\n');
        else
            fprintf('  - Direction: Éloignement\n');
        end
    else
        fprintf('  - Cible stationnaire\n');
    end
end

fprintf('\n========================================\n');
fprintf('FIN DE L''ANALYSE\n');
fprintf('========================================\n\n');
