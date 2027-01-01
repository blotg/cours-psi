#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "21.5",
    titre: "Calcul de dérivées",
    durée: 1,
)

Déterminer les dérivées des fonctions suivantes.

#set par(justify: false)
#grid(
    columns: (1.1fr, 0.8fr, 1.1fr),
    column-gutter: 1em,
    question(réponse: [$pdv(cal(E)_1, theta_r) = B sin(omega t - theta_r)$])[$cal(E)_1 (theta_r) = A + B cos(omega t - theta_r)$][
        $ pdv(cal(E)_1, theta_r) & = 0 - (-B sin(omega t - theta_r)) \ & = B sin(omega t - theta_r) $
    ],
    question(réponse: auto)[$cal(E)_2 (x) = A/(B + C x)$][
        $ pdv(cal(E)_2, x) = (-A C)/(B + C x)^2 $
    ],
    question(réponse: [$pdv(cal(E)_3, x) = B k sin(omega t - k x)$])[$cal(E)_3 (x) = A + B cos(omega t - k x)$][
        $ pdv(cal(E)_3, x) & = 0 - (-k) B sin(omega t - k x) \ & = B k sin(omega t - k x) $
    ],
)
