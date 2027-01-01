#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "18.4",
    titre: "Stabilité",
    durée: 1,
)

On considère des systèmes décrits par les équations différentielles suivantes. Les constantes $omega_0$, $tau$ et $Q$ sont réelles positives. Indiquer dans chaque cas si l'équation décrit un système stable ou instable.

#set par(justify: false)
#v(0.3em)
#grid(
    columns: (0.8fr, 0.8fr, 1.2fr, 1.2fr),
    column-gutter: 1em,
    question(réponse: [Stable])[$display(dv(u, t) + u/tau = 0)$][
        Stable. Les solutions sont en $exp(-t slash tau)$.
    ],
    question(réponse: [Instable])[$display(-dv(u, t) + u/tau = 0)$][
        Instable. Les solutions sont en $exp(+t slash tau)$.
    ],
    question(réponse: [Stable])[$display(dv(u, t, 2) + omega_0/Q dv(u, t) + omega_0^2 u = 0)$][
        Stable. Les trois coefficients sont de même signe.
    ],
    question(réponse: [Instable])[$display(dv(u, t, 2) - omega_0/Q dv(u, t) + omega_0^2 u = 0)$][
        Instable. Les trois coefficients ne sont pas tous de même signe.
    ],
)
