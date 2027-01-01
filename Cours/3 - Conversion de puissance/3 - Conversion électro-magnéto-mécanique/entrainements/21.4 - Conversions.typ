#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "21.4",
    titre: "Conversions",
    durée: 1,
    sans-calculatrice: true,
)

Pour une machine synchrone, la condition de synchronisme s'écrit $Omega = omega$, où $Omega$ est la vitesse angulaire du rotor et où $omega$ est la pulsation de la tension d'alimentation du stator. On rappelle que $#quan[1 tr/s] = #quan[60 tr/min] = 2 pi #unit("rad/s")$. Sans calculatrice, déterminer les grandeurs suivantes.

#set par(justify: false)
#grid(
    columns: (1fr, 1fr),
    column-gutter: 1em,
    row-gutter: 0.75em,
    question(réponse: [$Omega approx #quan[4e2 rad/s]$])[La vitesse angulaire en #unit("rad/s") pour une fréquence $f = #quan[60 Hz]$.][
        $Omega = omega = 2 pi f approx #quan[4e2 rad/s]$
    ],
    question(réponse: [#quan[3000 tr/min]])[La vitesse de rotation en tours par minute pour une fréquence $f = #quan[50 Hz]$.][
        Le rotor fait un tour par période : #quan[50 tr/s], soit #quan[3000 tr/min].
    ],

    question(réponse: [$f approx #quan[100 Hz]$])[La fréquence nécessaire pour avoir une vitesse angulaire de #quan[630 rad/s].][
        $f = omega/(2 pi) = Omega/(2 pi) approx #quan[100 Hz]$
    ],
    question(réponse: [$f = #quan[150 Hz]$])[La fréquence nécessaire pour avoir une vitesse de rotation de #quan[9000 tr/min].][
        $Omega = 2 pi times 9000/60 = 2 pi times 150 #unit("rad/s")$, donc $f = Omega/(2 pi) = #quan[150 Hz]$.
    ],
)
