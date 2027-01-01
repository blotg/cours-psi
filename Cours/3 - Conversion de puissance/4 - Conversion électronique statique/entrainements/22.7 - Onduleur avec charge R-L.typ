#import "@local/prepa:0.1.1": *
#import "schémas.typ": onduleur-RL

#show: entrainement.with(
    numéro: "22.7",
    titre: "Onduleur avec charge R-L",
    durée: 3,
)

#grid(
    columns: (1fr, auto),
    column-gutter: 1em,
    [
        On s'intéresse au circuit ci-contre. Les interrupteurs $K_1$ et $K_3$ (respectivement $K_2$ et $K_4$) sont fermés (respectivement ouverts) entre $0$ et $T/2$ et ouverts (respectivement fermés) entre $T/2$ et $T$. La tension $E$ est continue et positive.

        #question(réponse: [$u = -E$])[
            Exprimer $u$ en fonction de $E$ entre $0$ et $T/2$.
        ][
            $K_1$ et $K_3$ sont fermés : la loi des mailles s'écrit $E + u = 0$, donc $u = -E$.
        ]

        #question(réponse: [$u = E$])[
            Exprimer $u$ en fonction de $E$ entre $T/2$ et $T$.
        ][
            $K_2$ et $K_4$ sont fermés : la loi des mailles s'écrit $E - u = 0$, donc $u = E$.
        ]

        #question(réponse: [$mean(u) = 0$])[
            En déduire la valeur de $mean(u)$.
        ][
            $mean(u) = 1/T (-E T/2 + E T/2) = 0$
        ]
    ],
    onduleur-RL,
)

#set par(justify: false)
#grid(
    columns: (0.8fr, 1.4fr, 0.8fr),
    column-gutter: 1em,
    question(réponse: [$mean(u_L) = 0$])[Que vaut $mean(u_L)$ ?][
        $u_L$ est la tension aux bornes d'une bobine, donc sa valeur moyenne est nulle.
    ],
    question(réponse: [$mean(u_R) = 0$])[Relier $mean(u_R)$, $mean(u_L)$ et $mean(u)$. En déduire $mean(u_R)$.][
        $u = u_R + u_L$, donc $mean(u_R) = mean(u) - mean(u_L) = 0$.
    ],
    question(réponse: [$mean(i) = 0$])[En déduire $mean(i)$.][
        $mean(i) = mean(u_R)/R = 0$
    ],
)
