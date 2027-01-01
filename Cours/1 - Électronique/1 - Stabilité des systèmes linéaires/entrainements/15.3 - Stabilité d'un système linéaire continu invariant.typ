#import "@local/prepa:0.1.1": *

#show: entrainement.with(
    numéro: "15.3",
    titre: "Stabilité d'un système linéaire continu invariant",
    durée: 2,
)

Qualifier de « stable » ou d'« instable » les systèmes décrits par les équations différentielles suivantes. Les signaux $s$, $r$ et $v$ sont les signaux de sortie des systèmes étudiés tandis que le signal $e$ est un signal d'entrée. Toute autre notation renvoie à des constantes strictement positives.

#set par(justify: false)
#v(0.3em)
#grid(
    columns: (1fr, 1fr, 1.5fr),
    column-gutter: 1em,
    question(réponse: [Instable])[$display(dv(s, t, 2) = omega_0^2 s)$][
        Instable. L'équation s'écrit $dv(s, t, 2) - omega_0^2 s = 0$ : les coefficients $1$ et $-omega_0^2$ sont de signes contraires.
    ],
    question(réponse: [Stable])[$display(tau dv(s, t) + s = -e)$][
        Stable. Les coefficients $tau$ et $1$ sont de même signe. Le second membre n'intervient pas.
    ],
    question(réponse: [Instable])[$display(dv(r, t, 2) - omega_0^2 r = -g cos theta)$ si $theta > pi slash 2$][
        Instable. Les coefficients $1$ et $-omega_0^2$ sont de signes contraires. Le second membre, donc la valeur de $theta$, n'intervient pas.
    ],
)
// Cahier : « si H₀A ⩽ 1 ». Si H₀A = 1, le terme d'amortissement disparait :
// l'oscillateur harmonique n'est pas stable (une entrée à la pulsation ω₀ le
// fait diverger), alors que la réponse attendue est « stable ».
#v(0.4em)
#question(réponse: [Stable])[$display(dv(s, t, 2) + omega_0/Q (1 - H_0 A) dv(s, t) + omega_0^2 s = omega_0^2 e)$ si $H_0 A < 1$][
    Stable. $1 - H_0 A > 0$, donc les trois coefficients sont de même signe.
]

#v(0.4em)
#question(réponse: [Instable])[$display(dv(v, t, 2) + 1/(L C) (R C - L/r) dv(v, t) + 1/(L C) (1 - R/r) v = 0)$ si $R > r$ et $display(R < L/(r C))$][
    Instable. $R < L/(r C)$ donne $R C - L/r < 0$, et $R > r$ donne $1 - R/r < 0$. Ces deux coefficients sont de signe contraire à celui de $dv(v, t, 2)$.
]
