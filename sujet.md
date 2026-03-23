Manipulation et représentation des signaux sonar

Le sonar est une technique utilisée de façon intensive depuis la seconde guerre mondiale pour localiser les sous-marins.

L’objectif de ce TD est de **montrer comment l’analyse du signal émis et celle du signal renvoyé (écho) permet de déterminer, par exemple, la distance de la cible.**

L’affichage du signal ‘sonar.wav‘ à l’aide de la function plot de Matlab montre la salve d’émission et l’écho en réception comme suit :

On génère le vecteur signal à partir de la commande : `[x,Fs]=audioread(‘sonar.wav’) ;`

La fréquence Fs comme le vecteur x sont entièrement déterminés lors de la lecture du fichier sonar.wav.

**Expliciter dans un premier temps la nature des données** mise à disposition dans le fichier puis **décrire aussi précisément que possible les caractéristiques temporelles et fréquentielles du signal émis** ; recourir à la FFT … judicieusement.

**Même travail pour l’écho** ; commenter les différences entre les deux signaux.

**Déterminer ensuite aussi précisément que possible la distance en mètres qui sépare l’émetteur de la cible**. **Serait-il possible de déterminer une vitesse et un sens de déplacement ?**

Un nouvel enregistrement est disponible dans le fichier ‘sonar_2.wav‘ ; **mêmes consignes**.

Conseils

1. Quelques rappels / quelques informations

```matlab
clear; % efface toutes les variables
close all; % ferme toutes les fenêtre graphiques
[x,Fs]=audioread(‘fichier.wav’) ; % Charger un fichier son

Ts=1/Fs ; % Période d’échantillonnage en fonction de la fréquence d’échantillonnage imposée
Nbx=length(x) ; % longueur du vecteur x récupéré ou nombre d’échantillons.
Dureex=Nbx\*Ts ; % Durée en secondes du vecteur x
tex=0:Ts:Dureex-Ts ; % vecteur temps t
```

Dans notre étude, le vecteur son, x issu de chaque fichier sonar, est de type « double » ; il comporte 2 vecteurs colonne car le signal est stéréophonique avec une voie « Gauche » et une voie « Droite ».

Les instructions, ci – contre, permettent d’extraire les deux voies et de constituer un signal monophonique :

```matlab
xgauche = x(:,1);
xdroite = x(:,2);
xmono = 1/2*(xgauche + xdroite);
```

Il est possible (et même recommandé) d’extraire un sous-vecteur « y » à partir d’une selection de composantes du vecteur « x » par `y=x(debut : fin) ;` avec « debut » et « fin », entiers variants entre 1 et Nbx ; par exemple pour isoler le ping et l’écho.

2. Afficher un vecteur sous la forme d’une courbe

```matlab
subplot(a,b,c) ; % prépare l’affichage : (a) le nombre de fenêtres et (c) le choix de la fenêtre.
plot(x) ; % affiche le vecteur x dans la fenêtre choisie préalablement avec (c).
plot(t,x,’r’) ; % l’axe temporel « t » et la couleur du tracer avec « r » pour rouge.
```

3. Afficher une FFT non normalisée

```matlab
xf=fft(x,Nfft) ; % FFT du signal x sur Nfft points avec Nfft qui doit être une puissance de 2.
% L’index Nfft (exemple 4096) sur la courbe correspond à la fréquence d’échantillonnage Fs.
plot(freq, abs(xf),’b’) ; % l’axe fréquentiel « freq » et la couleur du tracer avec « b » pour bleue.
```

4. Conseils pour le TD :

- Extraire les informations : données du signal, fréquence, durée et nombre d’échantillons.
- Evaluer graphiquement la durée s’écoulant entre le début de l’émission et celui de l’écho.
- Fragmenter chaque signal en deux signaux séparés, l’émission et l’écho.
- Suggestion : adapter les plages des abscisses ; générer au besoin plusieurs figures distinctes.

Travail à rendre toujours noté sur 20

a. Remettre un rapport détaillant la méthode utilisée pour déterminer la distance séparant l’émetteur de la cible.

b. Mettre en œuvre une méthode permettant de déterminer si la cible est en mouvement, ou non, et d’évaluer sa vitesse (recherches …).

c. Recherches : l’analyse des signaux par FFT existait-elle lors des premières mises en œuvre de la détection par sonar ? Quelles étaient les méthodes d’analyse en vigueur lors de la 2nde guerre mondiale ?

Votre rédaction manuscrite tiendra sur 4 pages maximum ; elle peut être accompagnée de pièces jointes (captures d’écrans, fichiers de résultats …).

Un regard particulier sera porté sur :

- La qualité de la rédaction.
- La clarté des explications.
- La cohérence des résultats ; les sources citées.
- La conclusion.
