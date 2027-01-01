#import "@local/prepa:0.1.1": *

// Cahier : le terme de couplage est √2 K K' I I_e cos(ωt − kx), non homogène aux
// deux autres (K I_e² et K' I² sont des énergies). Une troisième constante le
// remplace ; un calcul comme en 21.8 donne K'' = 2 √(K K').
#show: entrainement.with(
    numéro: "21.9",
    titre: "Moteur linéaire",
    durée: 1,
)

// Cahier : « la dérivée […] par rapport à la largeur de l'entrefer », recopié du
// contacteur ; ici, x repère l'inducteur le long de son déplacement.
L'énergie magnétique stockée dans l'entrefer d'un moteur linéaire synchrone est :
$ cal(E)_"mag" = K I_e^2 + K' I^2 + K'' I I_e cos(omega t - k x) $
où $K$, $K'$ et $K''$ sont des constantes positives.

_Pour un mouvement de translation, la force est la dérivée de l'énergie stockée dans l'entrefer par rapport à la position $x$ de l'inducteur :_ $F = lr(pdv(cal(E)_"mag", x) \))_i$.

L'inducteur avance à la vitesse $V$ : on a $x = V t - alpha$, où $alpha$ est une distance constante. Déterminer la force $F$ puis la force moyenne exercée sur l'inducteur en distinguant les cas.

#set par(justify: false)
#grid(
    columns: (0.7fr, 1fr),
    column-gutter: 1em,
    question(réponse: [$F = K'' I I_e k sin(omega t - k x)$])[$F$][
        $ F = lr(pdv(cal(E)_"mag", x) \))_i = K'' I I_e k sin(omega t - k x) $
    ],
    question(réponse: [$mean(F) = 0$ si $omega != k V$ ; $mean(F) = K'' I I_e k sin(k alpha)$ si $omega = k V$])[$mean(F)$][
        // Cahier : sin((ω − kV)t − α), et donc sin(α) dans le résultat ; or
        // kx = kVt − kα, et α est une distance.
        On remplace $x$ : $F = K'' I I_e k sin((omega - k V) t + k alpha)$.
        - Si $omega != k V$, $F$ est un sinus non constant, donc $mean(F) = 0$.
        - Si $omega = k V$, $F$ est constant, donc $mean(F) = F = K'' I I_e k sin(k alpha)$.
    ],
)
