#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "24.6",
    titre: "Dispersion ou absorption ?",
    durée: 1,
)

On donne la relation de dispersion $underline(k)(omega)$ reliant le nombre d'onde complexe $underline(k)$ à la pulsation $omega$ dans différentes situations. Elle est issue de l'équation d'onde régissant la propagation d'une onde mécanique transverse le long d'une corde vibrante. Indiquer dans chaque cas s'il y a absorption et/ou dispersion au cours de la propagation.

#set par(justify: false)
#grid(
    columns: (0.8fr, 1fr, 1fr, 1.2fr),
    column-gutter: 1em,
    question(réponse: [Ni dispersion ni absorption])[$underline(k) = k = omega/c$][
        Ni dispersion ni absorption. C'est la relation de dispersion de l'équation de d'Alembert : la propagation est idéale.
    ],
    question(réponse: [Absorption sans dispersion])[$underline(k) tilde.eq omega/c - 1/2 j h/(mu c)$][
        Absorption sans dispersion. La partie imaginaire de $underline(k)$ n'est pas nulle et sa partie réelle est proportionnelle à $omega$.
    ],
    question(réponse: [Dispersion sans absorption])[$underline(k) = k tilde.eq omega/c - 1/2 (gamma omega^3)/(T_0 c^3)$][
        Dispersion sans absorption. $underline(k)$ est réel et n'est pas proportionnel à $omega$.
    ],
    question(réponse: [Absorption et dispersion])[$underline(k) tilde.eq omega/c - 1/2 (gamma omega^3)/(T_0 c^3) - 1/2 j h/(mu c)$][
        Absorption et dispersion. La partie imaginaire de $underline(k)$ n'est pas nulle et sa partie réelle n'est pas proportionnelle à $omega$.
    ],
)
